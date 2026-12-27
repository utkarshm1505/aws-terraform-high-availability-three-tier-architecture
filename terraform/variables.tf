variable "aws_region" {
  description = "AWS region."
  type        = string
  default     = "us-east-1"
}
variable "project_name" {
  description = "Short resource-name prefix."
  type        = string
  default     = "three-tier-ha"
}
variable "environment" {
  description = "Environment tag."
  type        = string
  default     = "portfolio"
}
variable "vpc_cidr" {
  description = "VPC CIDR."
  type        = string
  default     = "10.0.0.0/16"
}
variable "app_instance_type" {
  description = "EC2 instance type."
  type        = string
  default     = "t3.micro"
}
variable "asg_min_size" {
  description = "Minimum EC2 capacity."
  type        = number
  default     = 2
}
variable "asg_desired_capacity" {
  description = "Desired EC2 capacity."
  type        = number
  default     = 2
}
variable "asg_max_size" {
  description = "Maximum EC2 capacity."
  type        = number
  default     = 4
}
variable "db_instance_class" {
  description = "RDS instance class."
  type        = string
  default     = "db.t3.micro"
}
variable "db_name" {
  description = "Initial database name."
  type        = string
  default     = "ecommerce"
}
variable "db_username" {
  description = "Demo DB username."
  type        = string
  default     = "appadmin"
}
variable "enable_multi_az_database" {
  description = "Multi-AZ RDS; higher cost but required for intended HA design."
  type        = bool
  default     = true
}
variable "domain_name" {
  description = "Existing public Route 53 hosted zone. Empty disables DNS record creation."
  type        = string
  default     = ""
}
variable "record_name" {
  description = "DNS record label, e.g. www. Empty means zone apex."
  type        = string
  default     = "www"
}
