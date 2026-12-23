
resource "aws_security_group" "Dynamic_block_example" {
    name        = "Dynamic_block_example"
    description = "Security group for roboshop Dynamic_block_example instance"

    dynamic "ingress" { #here we are using dynamic block to create multiple ingress rules based on the variable "ingress". terraform provides block name as "ingress" and we are using for_each to iterate over the variable "ingress" which is a map of ingress rules. The content block defines the properties of each ingress rule based on the values from the variable.
        for_each = var.ingress
        content {
            from_port       = ingress.value.from_port
            to_port         = ingress.value.from_port
            protocol        = "tcp"
            cidr_blocks      = ingress.value.cidr_blocks
        }
    }

    egress {
        from_port       = 0
        to_port         = 0
        protocol        = "-1"
        cidr_blocks      = ["0.0.0.0/0"]        
    }   
}   