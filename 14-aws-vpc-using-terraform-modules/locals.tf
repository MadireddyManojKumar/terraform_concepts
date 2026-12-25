locals {
  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    terraform   = "true"
  }

  azs_names = slice(data.aws_availability_zones.available.names, 0, 2)
}