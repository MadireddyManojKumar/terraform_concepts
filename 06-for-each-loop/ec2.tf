resource "aws_instance" "roboshop" {
    for_each = var.instances
    ami           = var.ami_id
    instance_type = each.value.instance_type

    tags = {
        Name = "${var.project_name}_${each.key}"
    }

    vpc_security_group_ids = [aws_security_group.roboshop_common.id, aws_security_group.roboshop[each.key].id]
}


resource "aws_security_group" "roboshop_common" {
    name        = "${var.project_name}_common"
    description = "Security group for roboshop common instance"
    
    ingress {
        from_port       = 0
        to_port         = 0 
        protocol        = "-1"
        cidr_blocks      = ["0.0.0.0/0"]
    }

    egress {
        from_port       = 0
        to_port         = 0
        protocol        = "-1"
        cidr_blocks      = ["0.0.0.0/0"]        
    }   
}   



resource "aws_security_group" "roboshop" {
    for_each = var.instances
    name        = "${var.project_name}_${each.key}"
    description = "Security group for roboshop ${each.key} instance"

    ingress {
        from_port       = 0
        to_port         = 0 
        protocol        = "-1"
        cidr_blocks      = ["0.0.0.0/0"]
    }

    egress {
        from_port       = 0
        to_port         = 0
        protocol        = "-1"
        cidr_blocks      = ["0.0.0.0/0"]        
    }   
}   