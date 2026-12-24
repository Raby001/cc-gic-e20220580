# Cloud Lab 9 Submission — Amazon ECS

- **Student name:** HAN Raby
- **Student ID:** e20220580
- **Learner Lab user name:** HAN Raby
- **Build environment used:** Cloud9 / EC2 instance
- **Date completed:** 24/12/2026

---

## 1. Image in ECR

![ECR repository with the latest image](images/01-ecr-image.png)

## 2. Target group health

![Two healthy targets](images/02-target-health.png)

## 3. ECS service

![ecs-demo-service with 2 running tasks](images/03-ecs-service.png)

## 4. Load balancer

![ecs-demo-alb details](images/04-load-balancer.png)

## 5–6. Application in two Availability Zones

![Zone us-east-1a](images/05-app-zone-a.png)

![Zone us-east-1b](images/06-app-zone-b.png)

## Application files

- [app/app.py](app/app.py)
- [app/Dockerfile](app/Dockerfile)

---

## Questions

1. Put these in the order they happen and say what each does: docker push, docker build, docker login, docker tag.

        Correct order:

        docker build – Builds a Docker image from the Dockerfile.

        docker login – Authenticates Docker with Amazon ECR.

        docker tag – Tags the local image with the ECR repository URI.

        docker push – Uploads the tagged image to Amazon ECR.

2. What is the difference between the ECR repository, the ECS task definition, a task and the ECS service?

        ECR repository: Stores Docker images.

        Task definition: A blueprint that specifies the container image, CPU, memory, ports and other configurations.

        Task: A running instance of a task definition.

        ECS service: Maintains the desired number of running tasks and replaces failed tasks automatically.

3. ecs-task-sg allows port 5000 only from alb-sg. What would happen if you opened http://<task-public-IP>:5000 directly in your browser? Why is this rule safer than allowing port 5000 from anywhere?

        The connection would be blocked because the task security group only allows incoming traffic from the ALB security group. Even though the task has a public IP, direct access is not permitted.

        This is safer because only the Application Load Balancer can communicate with the application on port 5000, preventing unauthorized direct access.

4. Why must the target group use the target type IP addresses for Fargate tasks?

        Fargate tasks use their own Elastic Network Interfaces (ENIs) and private IP addresses. They do not run on EC2 instances that we manage directly. Therefore, the target group must use IP addresses to route traffic to individual Fargate tasks.

5. Stop one of the two tasks in the console (optional). What does the service do, and why?

        The ECS service automatically starts a replacement task to maintain the desired task count of two. This helps maintain application availability and recover from task failures.

        Problems and how I solved them

        I initially encountered a Python syntax error in app.py because the Flask import statement was accidentally placed on the same line as the app.run() statement.

        I fixed the issue by correcting the Python file and rebuilding the Docker image. After updating the ECS task definition and deploying the service again, both tasks successfully started.