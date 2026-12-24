resource "aws_instance" "main" {
  instance_type = var.instance_type
  ami = data.aws_ami.main.id
  vpc_security_group_ids = var.security_group_ids

  tags = merge(var.ec2_tags, 
  local.common_tags, {
    Name = "${var.project_name}-${var.environment}-${var.component}-instance"
  })
  
}