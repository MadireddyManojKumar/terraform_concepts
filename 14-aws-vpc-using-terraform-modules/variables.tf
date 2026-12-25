variable "project_name" {
    description = "Name of the project"
    type        = string
  
}

variable "environment" {
    description = "Environment name"
    type        = string
}


variable "vpc_tags" {
    description = "Tags for the VPC"
    default     = {
    }
}

variable "igw_tags" {
    description = "Tags for the Internet Gateway"
    default     = {
    }
}

variable "subnet_cidr_public" {
    description = "CIDR block for the public subnet"
    type        = list(string)
    default     = ["10.0.1.0/24","10.0.2.0/24"]
}

variable "subnet_cidr_private" {
    description = "CIDR block for the private subnet"
    type        = list(string)
    default     = ["10.0.11.0/24","10.0.12.0/24"]
}


variable "subnet_cidr_database" {
    description = "CIDR block for the database subnet"
    type        = list(string)
    default     = ["10.0.21.0/24","10.0.22.0/24"]
}

variable "subnet_tags_public" {
    description = "Tags for the public subnet"
    default     = {
    }
}

variable "subnet_tags_private" {
    description = "Tags for the private subnet"
    default     = {
    }
}

variable "subnet_tags_database" {
    description = "Tags for the database subnet"
    default     = {
    }
}


variable "route_table_tags_public" {
    description = "Tags for the public route table"
    default     = {
    }
}


variable "route_table_tags_private" {
    description = "Tags for the private route table"
    default     = {
    }
}

variable "route_table_tags_database" {
    description = "Tags for the database route table"
    default     = {
    }
}


variable "eip_tags" {
    description = "Tags for the Elastic IP"
    default     = {
    }
}


variable "nat_gateway_tags" {
    description = "Tags for the NAT Gateway"
    default     = {
    }
}

