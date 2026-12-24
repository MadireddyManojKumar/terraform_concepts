locals {
  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    Component   = var.component
    terraform   = "true"
  }
}