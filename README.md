# Highly Available Three-Tier AWS Infrastructure using Terraform

A Terraform-based AWS project demonstrating a highly available three-tier web application architecture across two Availability Zones.

The infrastructure includes an internet-facing Application Load Balancer, private EC2 instances managed by an Auto Scaling Group, a private Amazon RDS MySQL database, and CloudWatch monitoring.

## Architecture

**Traffic flow:**

Internet → Application Load Balancer → EC2 Auto Scaling Group → Amazon RDS MySQL

**AWS components:**

- **Networking:** Amazon VPC, public and private subnets, Internet Gateway, NAT Gateways and route tables.
- **Application layer:** Application Load Balancer distributing incoming traffic.
- **Compute layer:** Amazon EC2 instances in private application subnets.
- **High availability:** Auto Scaling Group configured across two Availability Zones.
- **Database layer:** Private Amazon RDS MySQL.
- **Security:** IAM roles, instance profiles and Security Groups.
- **Monitoring:** Amazon CloudWatch dashboard and ALB 5XX alarm.
- **Remote management:** AWS Systems Manager Session Manager without SSH ingress.
- **Infrastructure as Code:** Terraform.

## Architecture Diagram

See the `architecture/` directory for the architecture documentation.

## Project Results

Successfully deployed and tested the three-tier infrastructure on AWS.

- Application accessible through the Application Load Balancer DNS.
- Verified traffic routing between two healthy EC2 instances.
- Successfully connected the Flask application to private RDS MySQL.
- Verified Auto Scaling Group health and configuration.
- Created a CloudWatch dashboard for infrastructure monitoring.
- Used AWS Systems Manager to access EC2 instances without SSH.
- Destroyed the deployed infrastructure after testing to avoid ongoing resource charges.

## Technology Stack

| Category | Technologies |
|---|---|
| Cloud | AWS |
| Infrastructure as Code | Terraform |
| Compute | EC2, Auto Scaling |
| Networking | VPC, Subnets, NAT Gateway, Internet Gateway |
| Load Balancing | Application Load Balancer |
| Database | Amazon RDS MySQL |
| Monitoring | Amazon CloudWatch |
| Application | Python, Flask |
| Operating System | Amazon Linux |
| Management | AWS CLI, Systems Manager |
| Version Control | Git, GitHub |

## Project Structure

```text
terraform-aws-high-availability-three-tier-architecture/
│
├── terraform/
│   ├── versions.tf
│   ├── providers.tf
│   ├── variables.tf
│   ├── data.tf
│   ├── locals.tf
│   ├── networking.tf
│   ├── security.tf
│   ├── iam.tf
│   ├── database.tf
│   ├── load_balancer.tf
│   ├── compute.tf
│   ├── monitoring.tf
│   └── outputs.tf
│
├── application/
│   ├── app.py
│   └── requirements.txt
│
├── scripts/
│   └── user_data.sh
│
├── architecture/
├── screenshots/
├── README.md
└── .gitignore
```

## Prerequisites

- Terraform 1.6+
- AWS CLI v2
- Git
- AWS account with appropriate permissions

Default AWS region: `us-east-1` (N. Virginia).

## Configuration

Create your local Terraform variables file:

```powershell
cd terraform
notepad .\terraform.tfvars
```

Configure the required values according to the variables defined in `variables.tf`.

Keep this file private. It is excluded from GitHub through `.gitignore`.

For optional Route 53 integration, configure an existing public hosted zone that you own. Otherwise, leave the domain configuration empty.

## Deployment

Run these commands from the `terraform/` directory:

```powershell
terraform init
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
terraform output
```

Open the `application_url` Terraform output to access the application.

- `/` displays the application and database connection status.
- `/health` provides the application health-check endpoint.

## Testing and Verification

1. Access the application through the ALB DNS name.
2. Refresh the application to observe requests served by different EC2 instances.
3. Verify EC2 instances in the Auto Scaling Group.
4. Check healthy targets in the Target Group.
5. Verify RDS availability and database connectivity.
6. Review infrastructure metrics in the CloudWatch dashboard.
7. Test Systems Manager Session Manager access.

## Screenshots

Deployment screenshots and AWS console evidence are available in the [`screenshots/`](screenshots/) directory.

They document the infrastructure, networking, database, load balancing, Auto Scaling, application output and CloudWatch monitoring.

## Cost and Security Considerations

- This is a learning and portfolio project, not a production-ready banking or e-commerce architecture.
- NAT Gateways, ALB, EC2 and RDS can incur significant AWS charges.
- Deploy only when required and destroy the infrastructure after testing.
- A budget alert does not automatically stop AWS resources.
- Multi-AZ RDS can be enabled through the `enable_multi_az_database` variable; disabling it reduces cost but removes database Multi-AZ availability.
- Route 53 integration is optional and requires an existing public hosted zone.
- Demo database credentials are passed through EC2 user data and Terraform state.
- Production deployments should use AWS Secrets Manager and encrypted remote Terraform state with locking.
- Never commit Terraform state, real `.tfvars` files, credentials or private keys.

## Cleanup

After testing, remove the provisioned infrastructure from the `terraform/` directory:

```powershell
terraform destroy
```

Confirm with `yes` when prompted.

Verify that no project resources remain in AWS. An existing Route 53 hosted zone is not created or deleted by this project.

## Future Improvements

- HTTPS using AWS Certificate Manager.
- AWS WAF integration.
- AWS Secrets Manager for database credentials.
- Remote Terraform state with locking.
- CI/CD pipeline for infrastructure deployment.
- Centralized application logging.
- Automated backup and disaster recovery.

## Author

**Utkarsh Mahajan**

Aspiring Cloud & DevOps Engineer

[GitHub](https://github.com/utkarshm1505) | [LinkedIn](https://linkedin.com/in/utkarshm1505)