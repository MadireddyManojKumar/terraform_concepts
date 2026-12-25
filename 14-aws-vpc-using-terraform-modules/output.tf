########################################################
## Outputs for the VPC module
########################################################


output "vpc_id" {
    value = aws_vpc.main.id
}

output "vpc_arn" {
    value = aws_vpc.main.arn
}

output "vpc_cidr_block" {
    value = aws_vpc.main.cidr_block
}

output "internet_gateway_id" {
    value = aws_internet_gateway.igw.id
}



/* output "azs_names" {
    value = data.aws_availability_zones.available.names
} */

output "azs_names_public" {
    value= aws_subnet.public[*].availability_zone
}

output "azs_names_private" {
    value= aws_subnet.private[*].availability_zone
}

output "azs_names_database" {
    value= aws_subnet.database[*].availability_zone
}