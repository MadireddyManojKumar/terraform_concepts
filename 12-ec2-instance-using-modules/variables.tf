variable "instance_type" {
    default = "t3.micro"
}

variable "project_name" {
}

variable "environment" {
}

variable "component" {
}

variable "security_group_ids" {
    type = list(string)
}

variable "ec2_tags" {
    default = {
    }
}