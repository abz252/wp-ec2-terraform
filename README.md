# WordPress App Deployment on EC2 using Terraform

This project automates the deployment of a WordPress application on an AWS EC2 instance using Terraform. It provisions the necessary resources, including an EC2 instance and a security group, to run a WordPress site.

## Prerequisites

Before you begin, make sure you have the following:

- An active [AWS account](https://aws.amazon.com/)
- [Terraform](https://www.terraform.io/) installed
- [AWS CLI](https://docs.aws.amazon.com/cli/latest/userguide/install-cliv2.html) installed

## How to deploy


### 1. Log in to AWS CLI

Run the following command and follow the prompts to enter your AWS credentials
```bash
aws configure
```
### 2. Clone the Repository

Clone this repository to your local machine:

```bash
git clone  https://github.com/abz252/wp-ec2-terraform.git
cd wordpress_app
```
### 3. Set Your AMI and Instance Type

Open the main.tf file and input your desired AMI ID and instance type. For example:

```bash
 ami = "ami-099400d52583dd8c4"
 instance_type = "t3.micro"
```
### 4.Initialize Terraform

Initialize your Terraform working directory by downloading the required provider plugins:

```bash
terraform init
```
### 5. Preview the Deployment

Run this command to see what resources Terraform will create or modify:

```bash
terraform plan
```
### 6. Apply the Configuration

Apply the Terraform configuration to create the EC2 instance and associated resources:
```bash
terraform apply
```
### 7.Access Your WordPress App

Once the deployment is complete, Terraform will output the public IP of your EC2 instance. Access your WordPress app by visiting:
```bash
http://<EC2_PUBLIC_IP>
```
### 9. Destroy the Infrastructure

If you want to remove all resources created by Terraform (EC2, security groups, etc.), you can use the following command:
```bash
terraform destroy
```


