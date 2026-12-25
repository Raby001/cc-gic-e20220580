import boto3

s3 = boto3.client("s3")

BUCKET_NAME = "my-bucket-e20220580"

def lambda_handler(event, context):
    response = s3.get_object(
        Bucket=BUCKET_NAME,
        Key="index.html"
    )

    html = response["Body"].read().decode("utf-8")

    return {
        "statusCode": 200,
        "headers": {
            "Content-Type": "text/html"
        },
        "body": html
    }
