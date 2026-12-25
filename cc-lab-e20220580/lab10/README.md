# Cloud Lab 10 Submission — Infrastructure as Code

- **Student name:** HAN Raby
- **Student ID:** e20220580
- **Learner Lab user name:** HAN Raby
- **Where I ran Terraform** Linux (Ubuntu)
- **Date completed:** 25/12/2026

---

## Part 10.1 — AWS CloudFormation

### Stack created

![Stack resources](images/01-cf-resources.png)

![Stack outputs](images/02-cf-outputs.png)

![First instance in the browser](images/03-cf-browser.png)

### Stack updated

![Resources after the update](images/04-cf-updated-resources.png)

![Outputs after the update](images/05-cf-updated-outputs.png)

![Second instance in the browser](images/06-cf-second-browser.png)

Templates: [original](cloudformation/CloudFormation_Lab_Template.yaml) · [updated](cloudformation/CloudFormation_Lab_Updated_Template.yaml)

---

## Part 10.2 — Terraform

### S3 bucket, object and policy

![terraform apply: bucket](images/07-tf-s3-apply.png)

![terraform apply: index.html](images/08-tf-object-apply.png)

![index.html in the bucket](images/09-tf-s3-ls.png)

![Bucket policy](images/10-tf-bucket-policy.png)

### Lambda function and function URL

![terraform apply: Lambda](images/11-tf-lambda-apply.png)

![function_url output](images/12-tf-function-url.png)

![Function URL in the browser](images/13-tf-function-url-browser.png)

### EC2 instance

![Security group port 3000](images/14-tf-security-group.png)

![public_ip output](images/15-tf-public-ip.png)

![React app](images/16-tf-react-app.png)

My Terraform code: [main.tf](terraform/main.tf) · [lambda.py](terraform/lambda.py) · [index.html](terraform/index.html)

---

## Questions

1. In the CloudFormation **Changeset preview** of the update, which resources were added, and was the first instance changed or replaced? How can you tell?

    The update added the second EC2 instance and its related resources defined in the updated template. The first instance was not changed or replaced because the Changeset preview showed it as having no replacement.

2. To remove everything in Part 10.1 you deleted one stack. What is the advantage compared with deleting each resource in the console?

    Deleting the CloudFormation stack removes all resources managed by that stack together. It is faster, easier, and reduces the risk of forgetting individual resources.

3. Why did you run `terraform init` again before creating the Lambda function?

    I ran terraform init again because the Lambda configuration introduced the archive provider, which Terraform needed to download and initialize to package the Python Lambda code into a ZIP file.

4. What is stored in `terraform.tfstate`, and why must it **not** be committed to Git?

    terraform.tfstate stores information about the infrastructure managed by Terraform, including resource IDs, attributes, and configuration-related metadata. It should not be committed to Git because it may contain sensitive information such as resource details and secrets. It can also cause conflicts when multiple people manage the same infrastructure.

5. The `aws_s3_bucket_acl` block has a `depends_on`. What would go wrong without it?

    Without depends_on, Terraform might create the bucket ACL before configuring the bucket ownership controls and public access block. This could cause an ACL error because the bucket might not yet allow ACL-based permissions.


6. Compare CloudFormation and Terraform: name one thing they have in common and one difference you noticed in this lab.

    Both CloudFormation and Terraform use Infrastructure as Code (IaC) to create, update, and manage AWS resources automatically.

    One difference is that CloudFormation uses AWS-specific YAML or JSON templates, while Terraform uses HCL and can manage infrastructure across multiple cloud providers.