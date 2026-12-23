resource "aws_instance" "datasource_example" {
  ami           = data.aws_ami.datasource_example.id
  instance_type = "t3.micro"
    tags = {
        Name = "datasource_example"
    }
  
}