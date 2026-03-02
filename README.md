DevOps Assignment 1 -Level 1 
Manual API Gateway Setup
Overview

This level demonstrates the manual creation of a REST API using AWS API Gateway. The objective of Level 1 was to configure the entire API directly from the AWS Console without using Terraform or any automation tools.

The API contains three different routes, all deployed under a single REST API and a single stage named v1. Each route integrates with a public external HTTP API and forwards requests accordingly.

Invoke URL

The base invoke URL of the deployed API is

https://ypqmfs6u4k.execute-api.ap-southeast-2.amazonaws.com/v1

All routes are accessed by appending their respective paths to this base URL.

Available Routes
1. Country Information by Name

This route retrieves country data using the Rest Countries API. It accepts a path parameter called {name}, which is mapped to the backend API.

Route:

GET /countries/{name}

Example curl request:

curl https://ypqmfs6u4k.execute-api.ap-southeast-2.amazonaws.com/v1/countries/Japan

When executed successfully, this request returns detailed country information for the specified country name.

2. JSON Placeholder API

This route integrates with the JSONPlaceholder public API and returns sample JSON data.

Route:

GET /json

Example curl request:

curl https://ypqmfs6u4k.execute-api.ap-southeast-2.amazonaws.com/v1/json/posts

This returns sample JSON content from the backend service.

3. Weather API

This route integrates with the Open-Meteo API to fetch weather-related information.

Route:

GET /weather

Example curl request:

curl https://ypqmfs6u4k.execute-api.ap-southeast-2.amazonaws.com/v1/weather?latitude=35&longitude=139

The response contains weather data returned by the backend API.

## API Overview Screenshot

![Resources Tab](screenshots/resources1.png)

## Method Tab Screenshot

![Countries](screenshots/countries-method1.png)
![json](screenshots/json-method1.png)
![weather](sscreenshots/weather-method1.png)

## Integration Request Screenshot

![Countries](screenshots/countries-integration1.png)
![json](screenshots/json-integration1.png)
![weather](screenshots/weather-integration1.png)

## Stage Screenshot

![Stage Tab](screenshots/stage-v1-1.png)


Manual Setup Process

To complete this level, the following steps were performed directly in the AWS Console:

First, a new REST API was created in AWS API Gateway. After creating the API, the required resources were added, including the /countries, /countries/{name}, /json, and /weather routes.

Each route was then configured with an HTTP integration pointing to its respective backend public API. Path parameters and query parameters were mapped appropriately where required.

Once all routes were configured, the API was deployed to a stage named v1. After deployment, the invoke URL was generated and tested using curl to confirm successful responses from all routes.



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
All three routes are accessible under a single base invoke URL and a single stage named v1.

Deployed Invoke URL

After running terraform apply, Terraform outputs the invoke URL of the deployed API Gateway. For this deployment, the base URL is:
https://hgkd8l57v1.execute-api.ap-southeast-2.amazonaws.com/v1
All routes are accessible under this base path.

## API Overview Screenshot

![Resources Tab](screenshots/resources2.png)


## Integration Request Screenshot

![Countries](screenshots/countries-integration2.png)
![json](screenshots/json-integration2.png)
![weather](screenshots/weather-integration2.png)

## Stage Screenshot

![Stage Tab](screenshots/stage-v1-2.png)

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

curl https://hgkd8l57v1.execute-api.ap-southeast-2.amazonaws.com/v1/countries/Japan

The JSON placeholder route can be tested using:

curl https://hgkd8l57v1.execute-api.ap-southeast-2.amazonaws.com/v1/json/todos

The weather route requires latitude and longitude:

curl https://hgkd8l57v1.execute-api.ap-southeast-2.amazonaws.com/v1/weather?latitude=12.97&longitude=77.59&hourly=temperature_2m

Each request returns the correct JSON response from its respective backend API.

Tear Down Process

All resources created by this project can be removed using terraform destroy. This command deletes the REST API Gateway, all associated routes and integrations, the deployment, and the stage.
No manual cleanup in the AWS Console is required.