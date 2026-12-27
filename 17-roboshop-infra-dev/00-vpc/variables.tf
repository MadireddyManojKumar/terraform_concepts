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

variable "vpc_tags" {
    description = "Tags for the VPC"
    default     = {
        name        = "roboshop-vpc"
        terraform   = "true" 
        component   = "vpc"
    }
}

variable "igw_tags" {
    description = "Tags for the Internet Gateway"
    default     = {
        component   = "igw"
        Name        = "roboshop-igw"
    }
}


