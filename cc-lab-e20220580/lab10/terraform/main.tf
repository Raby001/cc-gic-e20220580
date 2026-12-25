
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

resource "aws_s3_bucket_ownership_controls" "my_bucket" {
  bucket = "my-bucket-e20220580"

  rule {
    object_ownership = "BucketOwnerPreferred"
  }
}

resource "aws_s3_bucket_public_access_block" "my_bucket" {
  bucket = "my-bucket-e20220580"

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

resource "aws_s3_bucket_acl" "my_bucket" {
  depends_on = [
    aws_s3_bucket_ownership_controls.my_bucket,
    aws_s3_bucket_public_access_block.my_bucket
  ]

  bucket = "my-bucket-e20220580"
  acl    = "public-read"
}

resource "aws_s3_object" "index" {
  bucket       = "my-bucket-e20220580"
  key          = "index.html"
  source       = "index.html"
  content_type = "text/html"
}


resource "aws_s3_bucket_policy" "my_bucket" {
  bucket = "my-bucket-e20220580"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid       = "PublicReadGetObject"
        Effect    = "Allow"
        Principal = "*"
        Action    = "s3:GetObject"
        Resource  = "arn:aws:s3:::my-bucket-e20220580/*"
      }
    ]
  })
}



# Use the existing Learner Lab IAM role
data "aws_iam_role" "LambdaRole" {
  name = "LabRole"
}

# Package Lambda code
data "archive_file" "lambda" {
  type        = "zip"
  source_file = "lambda.py"
  output_path = "lambda_function_payload.zip"
}

# Create Lambda function
resource "aws_lambda_function" "LambdaFunction" {
  filename         = "lambda_function_payload.zip"
  function_name    = "LambdaFunction"
  role             = data.aws_iam_role.LambdaRole.arn
  handler          = "lambda.lambda_handler"
  source_code_hash = data.archive_file.lambda.output_base64sha256
  runtime          = "python3.11"
}



resource "aws_lambda_function_url" "LambdaFunction" {
  function_name      = aws_lambda_function.LambdaFunction.function_name
  authorization_type = "NONE"
}

resource "aws_lambda_permission" "allow_function_url" {
  statement_id           = "AllowPublicFunctionUrl"
  action                 = "lambda:InvokeFunctionUrl"
  function_name          = aws_lambda_function.LambdaFunction.function_name
  principal              = "*"
  function_url_auth_type = "NONE"
}

output "function_url" {
  value = aws_lambda_function_url.LambdaFunction.function_url
}


resource "aws_security_group" "instance_sg" {
  name        = "allow-port-3000"
  description = "Allow incoming traffic on port 3000"

  ingress {
    from_port   = 3000
    to_port     = 3000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}


data "aws_ssm_parameter" "al2023_ami" {
  name = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
}

resource "aws_instance" "react_server" {
  ami                    = data.aws_ssm_parameter.al2023_ami.value
  instance_type          = "t2.micro"
  vpc_security_group_ids = [aws_security_group.instance_sg.id]

  user_data = <<-EOF
    #!/bin/bash
    dnf update -y
    dnf install -y git nodejs
    git clone https://github.com/Educative-Content/my-reactapp.git /home/ec2-user/my-reactapp
    cd /home/ec2-user/my-reactapp
    npm install
    npm start
  EOF

  tags = {
    Name = "Terraform-React-Server"
  }
}

output "public_ip" {
  value = aws_instance.react_server.public_ip
}