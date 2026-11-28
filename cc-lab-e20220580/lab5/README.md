# Cloud Lab 5 Submission — AWS Database Lab

- **Student name: Han Raby**
- **Student ID: e20220580**
- **Learner Lab user name: Han Raby**
- **Date completed: 28 November 2026**

---

## 1. Security Group Rules

`aws-database-options-security-group` with its inbound rules (SSH port 22, Custom TCP ports 8000 and 5173) and its outbound rule.

![Security group rules](images/01-security-group.png)

## 2. EC2 Instance Running

`aws-database-options-lab-instance` in the **Running** state with `aws-database-options-security-group` attached.

![EC2 instance running](images/02-ec2-running.png)

## 3. S3 Bucket

Your `clab-imagestore-lab5-storage` bucket with its public access settings and bucket policy visible.

![S3 bucket permissions](images/03-s3-bucket.png)

## 4. RDS DB Instance

`aws-dbo-sql` with the status **Available** and its endpoint visible.

![RDS DB instance](images/04-rds-sql.png)

## 5. Aurora DB Status

The `aws-dbo-aurora` cluster with the status **Available** and its writer and reader endpoints visible.

![Aurora DB status](images/05-aurora-cluster.png)

## 6. DynamoDB Table

The `posts` table with the status **Active** and its partition key `post_id` visible.

![DynamoDB table](images/06-dynamodb-table.png)

## 7. Application Configuration and Testing

The EC2 instance terminal after `npm start`, showing that the application started.

![Application started in the terminal](images/07-app-start.png)

The application running in your browser at `http://34.230.80.54:5173`, with the address bar visible.

![Application in the browser](images/08-app-browser.png)

## 8. Final Infrastructure

One collage of the resources you created: EC2 instance, security group, RDS and Aurora databases, DynamoDB table and S3 bucket.

![Final infrastructure](images/09-final-infrastructure.png)

## 9. Signup and Sample Post

The signup or login page and a sample post you created.

![Signup and sample post](images/10-signup-post.png)

---

## Questions

1. Signup writes to the Aurora **writer** endpoint and login reads from the **reader** endpoint. Your cluster has no Aurora Replica. Which instance answers the reader endpoint, and why does the application still work?

    => The Aurora writer instance also answers requests sent to the reader endpoint because the cluster has no Aurora Replica. The reader endpoint can direct read requests to the available writer instance when no reader instance exists. Therefore, signup and login still work because both endpoints ultimately connect to the same database instance.

2. A post is split between the `user_post` table in RDS and the `posts` table in DynamoDB. What does each one store, and how does `/get_posts` join them?

    => The user_post table in RDS stores the post ID and username, which are the metadata used to identify the post and its owner. The posts table in DynamoDB stores the actual post details, including the title, content, and optional media URL.

    When /get_posts runs, it first retrieves the post IDs and usernames from RDS. Then, it uses each post ID to retrieve the corresponding post content from DynamoDB. Finally, it combines the content with the username and returns the complete posts to the frontend.

3. The post ID is the username followed by the time (`%H:%M:%S`). What happens if the same user publishes two posts in the same second, or on two different days at the same time?

    => Both situations can generate the same post ID because the ID only contains the username and time, without milliseconds or the date. If the same user publishes two posts within the same second, or publishes posts at the same time on different days, the generated IDs will collide. This can cause a duplicate primary key error in RDS and a conflict when storing the item in DynamoDB, because post_id is the partition key.

4. Why does the post content go into DynamoDB instead of a SQL table, according to the lab's database design?

    => According to the lab's database design, post details go into DynamoDB because the data can vary between posts. For example, some posts may contain media while others may not. DynamoDB is suitable for this type of flexible data because different items do not need to contain exactly the same fields.

5. The `users` table stores the password exactly as the user typed it, and the S3 bucket allows anyone to read its objects. Name one risk of each choice.

- Plain-text passwords: If an attacker gains access to the database, they can read users' actual passwords and potentially use them to access other accounts where users reused those passwords.

- Public S3 bucket: Anyone on the internet who obtains or guesses an object's URL can access the uploaded files, which could expose private images or sensitive information.