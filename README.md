# Deploy WordPress on AWS Using Terraform

## Project Overview
This project deploys a WordPress website on AWS using Terraform.

## Technologies Used
- Terraform
- AWS EC2
- Ubuntu 24.04
- Apache
- PHP
- MariaDB
- WordPress
- Bash

## AWS Configuration
- Region: eu-west-2 (London)
- Instance type: t3.micro
- Security Group: HTTP traffic allowed on port 80

## Deployment
1. Initialise Terraform:
   terraform init

2. Validate configuration:
   terraform validate

3. Review deployment:
   terraform plan

4. Deploy infrastructure:
   terraform apply

5. Retrieve server details:
   terraform output

## WordPress Installation
A Bash user-data script automatically installs Apache, MariaDB, PHP and WordPress, then configures the WordPress database connection.

## Verification
The deployment was verified by accessing the WordPress installation page and successfully logging into the administration dashboard.

## Screenshots
See the screenshots folder for deployment evidence.

## Clean Up
Remove AWS resources when finished:

    terraform destroy
