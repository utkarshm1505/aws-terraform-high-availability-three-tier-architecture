resource "random_password" "db" {
  length  = 24
  special = false
}
resource "aws_db_subnet_group" "main" {
  name       = "${local.common_name}-db-subnet-group"
  subnet_ids = [for subnet in aws_subnet.database : subnet.id]
  tags       = { Name = "${local.common_name}-db-subnet-group" }
}
resource "aws_db_instance" "mysql" {
  identifier                 = "${local.common_name}-mysql"
  engine                     = "mysql"
  instance_class             = var.db_instance_class
  allocated_storage          = 20
  max_allocated_storage      = 30
  storage_type               = "gp3"
  storage_encrypted          = true
  db_name                    = var.db_name
  username                   = var.db_username
  password                   = random_password.db.result
  port                       = 3306
  db_subnet_group_name       = aws_db_subnet_group.main.name
  vpc_security_group_ids     = [aws_security_group.database.id]
  multi_az                   = var.enable_multi_az_database
  publicly_accessible        = false
  backup_retention_period    = 1
  auto_minor_version_upgrade = true
  apply_immediately          = true
  deletion_protection        = false
  skip_final_snapshot        = true
  tags                       = { Name = "${local.common_name}-mysql" }
}
