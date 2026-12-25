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

output "azs_names_public" {
    value = module.vpc.azs_names_public
}

output "azs_names_private" {
    value = module.vpc.azs_names_private
}

output "azs_names_database" {
    value = module.vpc.azs_names_database
}