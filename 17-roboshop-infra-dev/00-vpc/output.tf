output "vpc_id" {
    value = module.vpc.vpc_id
}

output "vpc_arn" {
    value = module.vpc.vpc_arn
}

output "vpc_cidr_block" {
    value = module.vpc.vpc_cidr_block
}

output "internet_gateway_id" {
    value = module.vpc.internet_gateway_id
}

/* output "azs_names" {
    value = slice(module.vpc.azs_names, 0, 2)
} */

output "subnet_ids_public" {
    value = module.vpc.subnet_ids_public
}

output "subnet_ids_private" {
    value = module.vpc.subnet_ids_private
}

output "subnet_ids_database" {
    value = module.vpc.subnet_ids_database
}