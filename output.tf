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