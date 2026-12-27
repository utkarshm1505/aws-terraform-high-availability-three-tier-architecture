# Highly Available Three-Tier AWS Infrastructure using Terraform

A two-AZ AWS portfolio deployment: public Application Load Balancer, private EC2 Auto Scaling
Group, private Multi-AZ MySQL RDS, optional Route 53 DNS, and CloudWatch monitoring.

## Architecture
Internet -> optional Route 53 -> ALB -> EC2 Auto Scaling (private app subnets) -> RDS MySQL
(private DB subnets). Each AZ has public, private-app, and private-db subnets plus its own
NAT Gateway. EC2 has no SSH ingress; the instance profile enables Systems Manager.

## Cost and security warnings
- This is a learning/demo project, not a production banking or e-commerce design.
- Two NAT Gateways, ALB, EC2, and Multi-AZ RDS incur charges. Create a budget alert, deploy
  only while testing, and destroy resources afterward. A budget alert does not stop resources.
- `enable_multi_az_database = true` is the HA setting; false is cheaper but not Multi-AZ HA.
- Route 53 is optional. `domain_name` must be an existing public hosted zone you control.
- Demo database credentials are passed through user data and Terraform state. Production
  systems should use Secrets Manager and encrypted remote state with locking.
- Never commit Terraform state, real `.tfvars`, credentials, or private keys.

## Layout
- `terraform/`: Terraform configuration
- `application/`: Flask demo app
- `scripts/`: EC2 user-data bootstrap
- `architecture/`: add your architecture image
- `screenshots/`: add genuine AWS deployment screenshots

## Prerequisites
Terraform 1.6+, AWS CLI v2, Git, and an AWS identity authorized to create these resources.
Default region: `us-east-1`.

Check:
```powershell
aws sts get-caller-identity
aws configure get region
terraform -version
```

## Configure
From the repository root:
```powershell
Copy-Item .\terraform\terraform.tfvars.example .\terraform\terraform.tfvars
```
Edit `terraform/terraform.tfvars`. Keep `domain_name = ""` unless you own an existing public
Route 53 hosted zone in this AWS account.

## Validate and deploy
```powershell
cd .\terraform
terraform init
terraform fmt -recursive
terraform validate
terraform plan -out=tfplan
terraform apply tfplan
terraform output
```
Open `application_url`. `/health` is the ALB health-check endpoint; `/` performs a DB query.

## Test
1. Open the application URL.
2. Refresh several times and observe the EC2 hostname shown by the app.
3. Verify both AZs in the Auto Scaling Group.
4. Verify healthy targets in EC2 > Target Groups.
5. Verify RDS is private and Multi-AZ when enabled.
6. Open the CloudWatch dashboard.
7. Optionally terminate one EC2 instance and observe replacement; do this only during testing.

## Route 53 (optional)
For an existing public hosted zone, set:
```hcl
domain_name = "yourdomain.com"
record_name = "www"
```
The record aliases to the ALB. Leave `domain_name = ""` otherwise.

## Destroy
From `terraform/`:
```powershell
terraform destroy
```
Confirm with `yes`, then check AWS for remaining resources. The existing hosted zone is not
created or deleted by this project.

## GitHub
From the repository root:
```powershell
git status
git add .
git commit -m "Add Terraform three-tier AWS infrastructure"
git push origin main
```
Before pushing, confirm `terraform.tfvars`, state files, credentials, and keys are not staged.

## Production improvements not included
HTTPS with ACM, AWS WAF, Secrets Manager, remote state and locking, CI policy checks,
centralized logs, patch management, backup/restore testing, and disaster-recovery design.
