module "main" {
    source = "../12-ec2-instance-using-modules"
    #source = "git::https://github.com/MadireddyManojKumar/terraform_concepts.git//12-ec2-instance-using-modules"
    project_name = "expense"
    environment = "DEV1"
    component = "mongodb"
    security_group_ids = ["sg-09e15bb61bb7bbcf1"]
    ec2_tags = {
        Owner = "Madireddy Manoj Kumar"
    }
    
}