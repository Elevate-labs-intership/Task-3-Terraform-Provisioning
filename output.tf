output "Task-3-PublicIP" {
  description = "Public IP of Task-3 instance"
  value       = aws_instance.Task-3[0].public_ip
}

output "Task-3PrivateIP" {
  description = "Private IP of Task-3 instance"
  value       = aws_instance.Task-3[0].private_ip
}

output "Task-3_Dns_hostname" {
  description = "DNS hostname of the Task-3 instance"
  value       = aws_instance.Task-3[0].public_dns
}