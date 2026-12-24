resource "aws_instance" "provisioners" {
  instance_type = var.instance_type
  ami = var.ami_id
  vpc_security_group_ids = [aws_security_group.provisioners.id]

  tags = var.ec2_tags

  provisioner "local-exec" { # this provisioner will run a command on the local machine after the resource is created
    when    = create
    command = "echo 'Provisioning EC2 instance with ID: ${self.id}'"
  }

# this provisioner will run a command on the local machine after the resource is destroyed
  provisioner "local-exec" { 
    when    = destroy
    command = "echo 'Destroying EC2 instance with ID: ${self.id}'"
  }

# this provisioner will run commands on the remote EC2 instance after it is created. remote exec uses connection block to connect to the remote instance. It can be used to install software, configure the instance, etc.
  provisioner "remote-exec" { 
    inline = [
      "sudo dnf install -y nginx",
      "sudo systemctl start nginx",
      "sudo systemctl enable nginx"
    ]

    connection {
      type        = "ssh"
      user        = "ec2-user"
      password    = "DevOps321"
      host        = self.public_ip
    }
  }



}

resource "aws_security_group" "provisioners" {
  name        = "provisioners"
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
    Name = "roboshop-provisioners"
  }
}