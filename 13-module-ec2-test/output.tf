output "private_ip" {
    value = module.main.ec2_private_ip
}
output "public_ip" {
    value = module.main.ec2_public_ip
}
output "id" {
    value = module.main.ec2_id
}