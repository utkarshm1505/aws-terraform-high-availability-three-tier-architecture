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

The following diagram illustrates the three-tier AWS infrastructure deployed across two Availability Zones.

![Highly Available Three-Tier AWS Architecture](architecture/aws-three-tier-architecture.png)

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
├── app/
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

**Default AWS region:** `us-east-1` (N. Virginia).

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

The following screenshots document the deployment and testing of the AWS infrastructure.

### 1. Terraform Deployment

![Terraform Deployment](screenshots/01-terraform-deployment.png)

### 2. VPC Networking

![VPC Networking](screenshots/02-vpc-networking.png)

### 3. Subnets

![Subnets](screenshots/03a-subnets.png)

### 4. NAT Gateways

![NAT Gateways](screenshots/03b-nat-gateways.png)

### 5. Security Groups

![Security Groups](screenshots/04-security-groups.png)

### 6. RDS MySQL

![RDS MySQL](screenshots/05-rds-mysql.png)

### 7. Application Load Balancer

![Application Load Balancer](screenshots/06-application-load-balancer.png)

### 8. Target Group Health

![Target Group Health](screenshots/07-target-group-healthy.png)

### 9. EC2 Instances

![EC2 Instances](screenshots/08-ec2-instances.png)

### 10. Auto Scaling Group

![Auto Scaling Group](screenshots/09-auto-scaling-group.png)

### 11. Application Running

**Instance 1**

![Application Instance 1](screenshots/10a-application-instance-1.png)

**Instance 2 (After Refresh)**

![Application Instance 2](screenshots/10b-application-instance-2.png)

### 12. CloudWatch Dashboard

![CloudWatch Dashboard](screenshots/11-cloudwatch-dashboard.png)

## Cost and Security Considerations

### Cost Management

- AWS resources such as NAT Gateways, Application Load Balancer, EC2 and RDS may incur charges while deployed.
- Deploy the infrastructure only when required for testing and destroy it after completing the practical work.
- Configure AWS Budgets and billing alerts to monitor infrastructure expenses. Budget alerts do not automatically stop running resources.
- RDS Multi-AZ can be enabled using the `enable_multi_az_database` variable. Disabling it reduces costs but removes database Multi-AZ deployment.
- Route 53 integration is optional and requires an existing public hosted zone.

### Security Considerations

- Application EC2 instances are deployed in private subnets, while the Application Load Balancer is publicly accessible.
- Security Groups restrict communication between the load balancer, application instances and database.
- IAM roles provide AWS permissions to EC2 instances without requiring hardcoded AWS access keys.
- Database credentials used in this demonstration are passed through EC2 user data and stored in Terraform state. This approach is intended only for a learning environment.
- Terraform state, actual `.tfvars` files, credentials, private keys and other sensitive files must never be committed to GitHub.

### Production Recommendations

- Use AWS Secrets Manager for secure database credential management.
- Store Terraform state in an encrypted remote backend with state locking and restricted access.
- Enable HTTPS using AWS Certificate Manager.
- Configure database backups, Multi-AZ deployment and disaster recovery procedures.
- Implement centralized logging, monitoring, alerting and automated CI/CD pipelines.

## Cleanup

After testing, remove the provisioned infrastructure from the `terraform/` directory:

```powershell
terraform destroy
```

Confirm with `yes` when prompted.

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