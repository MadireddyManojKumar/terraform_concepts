locals {
  final_sg_name = "${var.project_name}-${var.environment}-${var.sg_name}"

    common_tags = {
        Project     = var.project_name
        Environment = var.environment
        terraform   = "true"
    }



}