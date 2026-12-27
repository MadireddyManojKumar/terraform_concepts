variable "project_name" {
    description = "Name of the project"
    type        = string
    default     = "roboshop"
  
}

variable "environment" {
    description = "Environment name"
    type        = string
    default     = "dev"
  
}

variable "security_group_name" {
    description = "Name of the security group"
    type        = string
    default     = "roboshop-sg"
}

variable "sg_tags" {
    description = "Tags for the security group"
    type        = map(string)
    default     = {
    }
}


variable "sec_grp_instances" {
    description = "List of security group to create"
    default     = ["mongodb", "redis", "mysql", "rabbitmq",
                    "cart", "catalogue", "user", "shipping", "payment", "dispatch",
                    "backend_alb", "frontend", "frontend_alb", "bastion", "vpc"]

}