output "Vpc_id" {
  value       = aws_vpc.main.id
  sensitive = false
}
output "Az_info" {
 value = data.aws_availability_zones.available
 sensitive = false

}

output "defult_vpc_info" {
  value = data.aws_vpc.default
}

output "public_subnet_ids"{
  value = aws_subnet.public[*].id
}

output "private_subnet_ids"{
  value = aws_subnet.private[*].id
}

output "database_subnet_ids"{
  value = aws_subnet.database[*].id
}

# output "database_subnet_group_name"{
#   value = aws_db_subnet_group.default.name
# }