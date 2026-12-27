locals {
  azs = slice(data.aws_availability_zones.available.names, 0, 2)
  public_subnets = {
    public_a = { cidr = "10.0.1.0/24", az = local.azs[0] }
    public_b = { cidr = "10.0.2.0/24", az = local.azs[1] }
  }
  app_subnets = {
    app_a = { cidr = "10.0.11.0/24", az = local.azs[0], nat_key = "public_a" }
    app_b = { cidr = "10.0.12.0/24", az = local.azs[1], nat_key = "public_b" }
  }
  database_subnets = {
    db_a = { cidr = "10.0.21.0/24", az = local.azs[0] }
    db_b = { cidr = "10.0.22.0/24", az = local.azs[1] }
  }
  common_name = replace(var.project_name, "_", "-")
}
