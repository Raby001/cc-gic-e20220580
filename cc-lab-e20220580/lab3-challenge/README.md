# Cloud Lab 3 Challenge Submission — Secure S3 Bucket

- **Student name:** HAN Raby
- **Student ID:** e20220580
- **Learner Lab user name:** HAN Raby
- **Bucket name:** clab-data-store-e20220580
- **Date completed:** 24/12/2026

---

## 1. Bucket

![Bucket list](images/01-bucket.png)

## 2. Object ownership

![Object Ownership](images/02-object-ownership.png)

## 3. Public access policy

![Bucket policy](images/03a-bucket-policy.png)

![Public object loaded in the browser](images/03b-public-object.png)

![Private object denied](images/03c-private-object.png)

My policy is in [bucket-policy.json](bucket-policy.json). Explain which line limits public access to the `public/` folder:

## 4. Versioning

![Versioning enabled](images/04-versioning.png)

## 5. Lifecycle rule

![Lifecycle rule](images/05-lifecycle.png)

---

## Questions

1. You turned off parts of **Block Public Access** for this bucket. Why was that needed, and why is it still safe for the objects outside `public/`?

        Block Public Access needed to be disabled to allow the bucket policy to grant public read access. It is still safe because the bucket policy only allows s3:GetObject for resources inside public/*. Other objects do not receive public read permission and remain private.

2. What is a **noncurrent version**? Give an example from your own test.

        A noncurrent version is an older version of an object that becomes noncurrent when a newer version is uploaded with the same object key.

        For example, if I upload a new index.html to replace the existing public/index.html, the previous file becomes a noncurrent version, while the newly uploaded file becomes the current version.

3. Why move noncurrent versions to S3 Standard-IA instead of deleting them?
   
        Moving noncurrent versions to S3 Standard-IA reduces storage costs while keeping older versions available. This allows the content team to recover previous files when needed instead of permanently deleting them.