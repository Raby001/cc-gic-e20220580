# Cloud Lab 8 Submission — Cost Estimation

- **Student name: HAN Raby**
- **Student ID: e20220580**
- **Date completed: 24/12/2026**
- **Public estimate link:** <paste the link from the Share dialog here>
- **CSV export:** [estimate.csv](estimate.csv)

---

## 1. Services added

![My Estimate with three services](images/01-services-added.png)

## 2. Load balancer configuration

![Elastic Load Balancing configuration](images/02-load-balancer.png)

## 3. EC2 configuration

![EC2 configuration](images/03-ec2.png)

## 4. Cost summary

![Estimate summary](images/04-summary.png)

| Service | Monthly cost (USD) | 12-month cost (USD) |
|---|---:|---:|
| Elastic Load Balancing |$51.47 | $617.64|
| Amazon EC2 |$30.23|$362.76|
| Amazon RDS for MySQL |$285.07 | $3,420.84|
| **Total** |$366.77 | $4,401.24|

## 5. CSV export

![CSV export](images/05-csv-export.png)

## 6. Shared link

![Share dialog](images/06-share-link.png)

---

## Questions

1. Which service costs the most in your estimate? Give one reason from its configuration.

        Amazon RDS for MySQL costs the most at $285.07 per month. Its
        configuration uses a db.m6g.large database instance with
        Multi-AZ deployment and 100 GB of General Purpose SSD (gp2)
        storage.

2. Change the RDS deployment from **Multi-AZ** to **Single-AZ** (do not save it in your shared estimate). How does the RDS cost change, and what do you lose by choosing Single-AZ?

        The exact Single-AZ price still needs to be checked in the
        calculator. Temporarily edit the RDS configuration, select
        Single-AZ, and compare its monthly cost with the Multi-AZ
        estimate of $285.07. Single-AZ removes the standby database
        deployment in another Availability Zone, so it provides less
        availability and does not provide the same automatic failover
        protection as Multi-AZ. Do not save this temporary change to the
        shared estimate.

3. The EC2 workload uses **Daily spike traffic** (1 instance, 2 at peak). Why is this cheaper than running 2 instances all the time?

        Daily spike traffic uses only 1 instance during normal periods and
        scales to 2 instances during peak periods. This avoids paying for a
        second instance during periods when it is not needed. Running 2
        instances all the time would incur the cost of both instances
        continuously.


4. Why is it useful to estimate the cost of an architecture **before** deploying it?

        Estimating costs before deployment helps predict the expected cloud
        spending, compare architecture choices, plan a budget, and identify
        expensive services early. It also helps reduce the risk of
        unexpected AWS bills.