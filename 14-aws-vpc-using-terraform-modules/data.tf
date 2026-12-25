/* data "aws_ami" "ec2_ami" {
  most_recent = true
  owners      = ["973714476881"]

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }

    filter {
        name   = "virtualization-type"
        values = ["hvm"]
    }

    filter {
        name   = "ami-name"
        values = ["Redhat-9-DevOps-Practice"]
    }
  
} */


data "aws_availability_zones" "available" {
  state = "available"
}