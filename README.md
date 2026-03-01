DevOps Assignment 1 – Level 2
Automating AWS API Gateway with Terraform

Introduction

In Level 2, the same API Gateway has been recreated entirely using Terraform. The objective was to automate the infrastructure so that it can be provisioned from scratch on any machine without performing any manual configuration in the AWS Console.


Architecture Overview

This Terraform configuration provisions a single REST API Gateway with one stage named v1. Under this API, three routes are configured:

/countries/{name}
/json/{proxy+}
/weather

Each route integrates with a different public backend API and matches the integration style defined in Level 1.
The /countries/{name} route extracts the name path parameter and maps it directly to the backend URL at https://restcountries.com/v3.1/name/{name}.
The /json/{proxy+} route is implemented as a full path proxy. It forwards the entire path after /json/ to the backend at https://jsonplaceholder.typicode.com/, allowing requests such as /json/todos/1 to be passed through correctly.
The /weather route integrates with https://api.open-meteo.com/v1/forecast and requires mandatory query parameters latitude and longitude. It also supports an optional hourly parameter, which is forwarded to the backend if provided.
All three routes are accessible under a single base invoke URL and a single stage named v1.

Deployed Invoke URL

After running terraform apply, Terraform outputs the invoke URL of the deployed API Gateway. For this deployment, the base URL is:
https://idm0yydo7d.execute-api.ap-southeast-2.amazonaws.com/v1
All routes are accessible under this base path.

Prerequisites

To deploy this project, the following tools and configurations are required:

An AWS account (Free Tier is sufficient)
AWS CLI installed and configured
Terraform installed
Valid AWS credentials configured locally using aws configure

The AWS CLI must be configured with appropriate IAM permissions to create and manage API Gateway resources.

Deployment Process

The deployment process is fully automated using Terraform.
After cloning the repository, Terraform is initialized using terraform init, which downloads the required AWS provider and prepares the working directory.
The infrastructure can then be provisioned using terraform apply. During this process, Terraform creates the REST API Gateway, defines all resources and methods, configures the backend integrations, creates a deployment, and finally creates the stage named v1.
At the end of the apply process, Terraform prints the invoke URL as an output, allowing the API to be tested immediately.
The configuration includes a deployment trigger that automatically forces a redeployment whenever any route, method, or integration changes. This ensures that configuration updates are reflected without manual intervention.
Because the infrastructure is fully defined in code, the entire setup can be destroyed and recreated at any time using terraform destroy followed by terraform apply. Running these commands on any properly configured machine produces the same result.

Testing the API

Each route can be tested using curl.
The countries route can be tested by requesting a country by name, for example:

curl https://idm0yydo7d.execute-api.ap-southeast-2.amazonaws.com/v1/countries/India

The JSON placeholder route can be tested using:

curl https://idm0yydo7d.execute-api.ap-southeast-2.amazonaws.com/v1/json/todos/1

The weather route requires latitude and longitude:

curl "https://idm0yydo7d.execute-api.ap-southeast-2.amazonaws.com/v1/weather?latitude=12.97&longitude=77.59
"

It also supports the optional hourly parameter:
curl "https://idm0yydo7d.execute-api.ap-southeast-2.amazonaws.com/v1/weather?latitude=12.97&longitude=77.59&hourly=temperature_2m
"

Each request returns the correct JSON response from its respective backend API.

Tear Down Process

All resources created by this project can be removed using terraform destroy. This command deletes the REST API Gateway, all associated routes and integrations, the deployment, and the stage.
No manual cleanup in the AWS Console is required.