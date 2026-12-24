output "instance_ids" {
  description = "IDs of created EC2 instances"
  value       = aws_instance.main[*].id
}

output "public_ips" {
  description = "Public IP addresses of EC2 instances"
  value       = aws_instance.main[*].public_ip
}

output "private_ips" {
  description = "Private IP addresses of EC2 instances"
  value       = aws_instance.main[*].private_ip
}

output "instance_arns" {
  description = "ARNs of created EC2 instances"
  value       = aws_instance.main[*].arn
}

output "availability_zones" {
  description = "Availability zones of EC2 instances"
  value       = aws_instance.main[*].availability_zone
}
