output "application_url" {
  description = "HTTP URL for the Application Load Balancer."
  value       = "http://${aws_lb.app.dns_name}"
}
output "alb_dns_name" {
  description = "Application Load Balancer DNS name."
  value       = aws_lb.app.dns_name
}
output "vpc_id" {
  description = "Project VPC ID."
  value       = aws_vpc.main.id
}
output "autoscaling_group_name" {
  description = "Application Auto Scaling Group name."
  value       = aws_autoscaling_group.app.name
}
output "rds_endpoint" {
  description = "Private RDS endpoint."
  value       = aws_db_instance.mysql.address
}
output "cloudwatch_dashboard_name" {
  description = "CloudWatch dashboard name."
  value       = aws_cloudwatch_dashboard.main.dashboard_name
}
output "route53_fqdn" {
  description = "Optional Route 53 record FQDN."
  value       = var.domain_name == "" ? null : aws_route53_record.app[0].fqdn
}
