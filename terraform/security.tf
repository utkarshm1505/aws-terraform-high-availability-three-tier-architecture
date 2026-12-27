resource "aws_security_group" "alb" {
  name        = "${local.common_name}-alb-sg"
  description = "Public HTTP access to the ALB."
  vpc_id      = aws_vpc.main.id
  ingress {
    description = "HTTP from internet"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
  tags = { Name = "${local.common_name}-alb-sg" }
}
resource "aws_security_group" "app" {
  name        = "${local.common_name}-app-sg"
  description = "Application traffic only from ALB."
  vpc_id      = aws_vpc.main.id
  ingress {
    description     = "Flask from ALB"
    from_port       = 5000
    to_port         = 5000
    protocol        = "tcp"
    security_groups = [aws_security_group.alb.id]
  }
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
  tags = { Name = "${local.common_name}-app-sg" }
}
resource "aws_security_group" "database" {
  name        = "${local.common_name}-database-sg"
  description = "MySQL access only from application security group."
  vpc_id      = aws_vpc.main.id
  ingress {
    description     = "MySQL from application tier"
    from_port       = 3306
    to_port         = 3306
    protocol        = "tcp"
    security_groups = [aws_security_group.app.id]
  }
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
  tags = { Name = "${local.common_name}-database-sg" }
}
