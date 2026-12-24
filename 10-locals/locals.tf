locals {
  
  ami_id = var.ami_id
  instance_type = var.instance_type

  project_name = var.ec2_tags["Project"]
    component_name = var.ec2_tags["Component"]
    env_name = var.ec2_tags["Environment"]

    security_group_name = "${local.project_name}-${local.component_name}-${local.env_name}"

}