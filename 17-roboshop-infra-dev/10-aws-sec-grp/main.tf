module "security_group" {
    count = length(var.sec_grp_instances)
    source = "../../16-aws-sg-using-terraform-modules"
    #source = "git::https://github.com/MadireddyManojKumar/terraform_concepts.git//16-aws-vpc-using-terraform-modules"
    project_name = var.project_name
    environment  = var.environment
    vpc_id        = local.vpc_id
    sg_name      = replace(var.sec_grp_instances[count.index], "_", "-")
    sg_tags      = var.sg_tags

}

