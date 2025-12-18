# aws-serverless-app
Serverless Application on AWS using Terraform, Lambda, API Gateway and DynamoDB

Serverless AWS App with Terraform

This project demonstrates a **serverless application** built on AWS using **Lambda, API Gateway, and DynamoDB**, with all infrastructure defined via **Terraform**.

## Features
- REST API `/users` with **POST** and **GET**
- **Lambda (Python 3.9)** functions
- **DynamoDB** as a NoSQL database
- **Terraform** for Infrastructure as Code (IaC)
- Remote Terraform state using **S3 + DynamoDB locks**
- IAM roles with least-privilege permissions
