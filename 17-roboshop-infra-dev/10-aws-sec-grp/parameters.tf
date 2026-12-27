

resource "aws_ssm_parameter" "sg_id" {
count = length(var.sec_grp_instances)
  name  = "/${var.project_name}/${var.environment}/${var.sec_grp_instances[count.index]}_sg_id"
  type  = "String"
  value = module.security_group[count.index].created_sg_id
  overwrite = true
} 