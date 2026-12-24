resource "aws_instance" "mongodb" {
  instance_type = local.instance_type
  ami = local.ami_id
  vpc_security_group_ids = [aws_security_group.mongodb.id]

  tags = var.ec2_tags
}

resource "aws_security_group" "mongodb" {
  name        = "mongodb"
  description = "Allow TLS inbound traffic and all outbound traffic"

  ingress {
    from_port       = var.from_port
    to_port         = 0
    protocol        = "-1"
    cidr_blocks      = var.cidr
  }
  
  egress {
    from_port       = 0
    to_port         = 0
    protocol        = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
  }

  tags = {
    Name = local.security_group_name
  }
}