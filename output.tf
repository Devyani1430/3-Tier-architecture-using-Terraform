# Print app-server IP

output "Public-IP" {
  value = aws_instance.public-server.public_ip
}

# Print db-server private IP
output "private-1" {
  value = aws_instance.private_server1.private_ip
}

# Print db-server private IP
output "private-2" {
  value = aws_instance.private_server2.private_ip
}