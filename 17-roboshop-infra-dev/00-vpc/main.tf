module "vpc" {
    source = "../../14-aws-vpc-using-terraform-modules"
    #source = "git::https://github.com/MadireddyManojKumar/terraform_concepts.git//14-aws-vpc-using-terraform-modules"
    project_name = var.project_name
    environment  = var.environment
    vpc_tags     = var.vpc_tags
    igw_tags     = var.igw_tags


}

