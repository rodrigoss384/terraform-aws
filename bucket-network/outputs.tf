output "aws_s3_bucket_name" {
  description = "Nome do bucket criado"
  value       = aws_s3_bucket.bucket_terraform-remote-state.bucket
}

output "subnet_id" {
  description = "ID da Subnet criada"
  value       = aws_subnet.subnet.id
}

output "aws_security_group" {
  value = aws_security_group.security_group.id
}
