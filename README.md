# AWS Cloud Engineering Portfolio

A responsive, cloud-hosted engineering portfolio featuring a serverless backend, persistent visitor tracking, secure content delivery, and Infrastructure as Code using Terraform.

## Live Demonstration

[View Live Portfolio](https://dz2xvsnr4p3pt.cloudfront.net)

## Project Overview

This project demonstrates the design, deployment, security, and management of a serverless application using Amazon Web Services.

The frontend is hosted in a private Amazon S3 bucket and distributed globally through Amazon CloudFront. A serverless backend processes visitor requests through Amazon API Gateway, AWS Lambda, and Amazon DynamoDB.

Eleven existing backend infrastructure resources were successfully imported into Terraform management, achieving a zero-change infrastructure plan without recreating the resources.

## Architecture

```mermaid
flowchart TD
    U[Website Visitor] --> CF[Amazon CloudFront]
    CF -->|Origin Access Control| S3[Private Amazon S3 Bucket]
    U -->|JavaScript HTTPS Request| API[Amazon API Gateway]
    API --> L[AWS Lambda]
    L -->|Atomic Counter Update| DB[Amazon DynamoDB]
    L -.-> IAM[IAM Execution Role]
    L --> CW[Amazon CloudWatch]
    TF[Terraform] -.-> API
    TF -.-> L
    TF -.-> DB
    TF -.-> IAM
```

## Technologies Used

| Technology | Purpose |
|---|---|
| Amazon S3 | Static frontend hosting |
| Amazon CloudFront | HTTPS content delivery |
| Origin Access Control | Secure access to private S3 content |
| AWS Lambda | Serverless backend processing |
| Amazon API Gateway | HTTP API and request routing |
| Amazon DynamoDB | Persistent visitor count storage |
| AWS IAM | Resource access and execution permissions |
| Amazon CloudWatch | Application logging |
| Terraform | Infrastructure as Code |
| AWS CLI | Resource inspection and administration |
| Python | Backend application logic |
| HTML, CSS, JavaScript | Responsive frontend development |
| Git and GitHub | Version control |

## Key Features

- Responsive, cloud-themed portfolio interface.
- Secure HTTPS content delivery.
- Private S3 bucket protected by CloudFront Origin Access Control.
- Serverless visitor counter with persistent storage.
- Atomic DynamoDB updates.
- HTTP API with configured Cross-Origin Resource Sharing (CORS).
- Scoped IAM permissions for database operations and logging.
- Terraform-managed backend infrastructure.
- AWS IAM Identity Center authentication for administrative CLI access.
- Accessible reduced-motion support.

## Infrastructure as Code

Terraform was introduced after the initial AWS deployment to bring existing infrastructure under declarative management.

### Managed Resources

| Resource | Quantity |
|---|---:|
| DynamoDB table | 1 |
| Lambda function | 1 |
| IAM execution role | 1 |
| IAM inline policy | 1 |
| IAM managed policy | 1 |
| IAM policy attachment | 1 |
| API Gateway HTTP API | 1 |
| API Gateway integration | 1 |
| API Gateway route | 1 |
| API Gateway stage | 1 |
| Lambda invocation permission | 1 |
| **Total** | **11** |

### Infrastructure Validation

Following the resource imports, Terraform successfully verified that the existing infrastructure matched its configuration.

```text
No changes. Your infrastructure matches the configuration.
```

This demonstrates successful infrastructure adoption without unnecessary resource replacement or modification.

## Security Considerations

- S3 public access is blocked.
- CloudFront accesses the S3 origin through Origin Access Control.
- HTTPS is used for public application access.
- Lambda assumes a dedicated IAM execution role.
- DynamoDB permissions are restricted to the required update operation on the visitor counter table.
- API Gateway invocation permissions are scoped to the visitor counter API and route path.
- CORS is configured for the deployed frontend and local development origin.
- Terraform state files and credentials are excluded from version control.

## Repository Structure

```text
aws-portfolio-site/
├── frontend/
│   ├── index.html
│   ├── style.css
│   ├── script.js
│   └── KR_portrait.png
├── backend/
│   ├── lambda_function.py
│   └── README.md
├── infrastructure/
│   └── terraform/
│       ├── main.tf
│       ├── iam.tf
│       ├── api_gateway.tf
│       └── .terraform.lock.hcl
├── .gitignore
└── README.md
```

## Local Development

Clone the repository:

```bash
git clone https://github.com/KxxRose13/aws-portfolio-site.git
cd aws-portfolio-site/frontend
```

Start a local development server:

```bash
python3 -m http.server 8000
```

Navigate to:

```text
http://localhost:8000
```

The frontend communicates with the deployed AWS backend. Requests to the visitor counter endpoint update the live visitor count.

## Engineering Challenges and Solutions

### Secure Static Website Hosting

Configured CloudFront Origin Access Control and S3 bucket permissions to deliver website content without exposing the S3 bucket publicly.

### Serverless Backend Integration

Connected API Gateway, Lambda, and DynamoDB to implement persistent visitor tracking. Resolved cross-origin communication issues between the frontend and API.

### Existing Infrastructure Adoption

Imported manually provisioned AWS resources into Terraform state, reconciled configuration differences, and established resource dependencies while preserving the deployed application.

### Cloud Authentication

Configured AWS CLI authentication using IAM Identity Center and temporary credentials instead of relying on long-lived access keys.

## Current Limitations and Future Enhancements

- Automated Lambda deployment packaging and source code updates.
- Remote Terraform state storage and locking.
- GitHub Actions CI/CD pipeline.
- Terraform management of S3 and CloudFront.
- CloudWatch monitoring dashboards and alarms.
- API throttling and abuse prevention.
- Separate development and production environments.

The current Terraform configuration is intended to manage the existing backend infrastructure. It is not yet a fully portable, automated deployment solution for new AWS accounts.

## Author

**Kennon Rose**

Computer Science student pursuing a career in cloud engineering, with an emphasis on AWS, infrastructure automation, serverless architecture, and software development.

[GitHub Profile](https://github.com/KxxRose13) 