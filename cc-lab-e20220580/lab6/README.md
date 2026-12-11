# Cloud Lab 6 Submission — S3 Events with AWS Lambda

- **Student name: HAN Raby**
- **Student ID: e20220580**
- **Learner Lab user name: HAN Raby**
- **Bucket name: my-bucket-646805101381**
- **Date completed: 11 December 2026**

---

## Files sorted by type

![Uploaded file moved into its type folder](images/01-s3-organized.png)

Which files did you upload, and which folders did the function create?

## CloudWatch logs

![CloudWatch log events](images/02-cloudwatch-logs.png)

## Function code

My function code is in [lambda_function.py](lambda_function.py).

---

## Questions

1. Describe, step by step, what happens from the moment you click **Upload** until the log line appears in CloudWatch. Name each AWS service involved.

   - Amazon S3: User uploads a file into the S3 bucket.
   - Amazon S3 Event Notification: Detects the PUT event and triggers AWS Lambda.
   - AWS Lambda: Executes the Python function using the event information.
   - Amazon S3: Lambda copies the uploaded file into its file-type folder and deletes the original.
   - Amazon S3: Lambda lists objects and counts files by type.
   - Amazon CloudWatch Logs: Lambda prints the file counts, and CloudWatch stores the output with timestamps.

2. Why was the trigger limited to **PUT** events? What would happen with **All object create events**?

    => The trigger uses PUT events to avoid recursive invocation. If All object create events were selected, Lambda's own CopyObject operation would trigger the function again. It could attempt to copy the object onto itself, causing errors and retries.

3. The function uses `LabRole`. Which two permissions does this role need for the function to work?

    - Amazon S3 permissions: To list, copy, and delete bucket objects.
    - CloudWatch Logs permissions: To create log streams and write log events.

4. You never started or stopped a server in this lab. Who runs your code, and what do you pay for?

    => AWS Lambda runs and manages the underlying servers automatically. You pay based on:
    - Number of function invocations.
    - Compute duration and allocated memory.