output "instance_id" {
  description = "ID dari EC2 instance"
  value       = aws_instance.this.id
}

output "public_ip" {
  description = "Public IP dari EC2 instance"
  value       = aws_instance.this.public_ip
}

output "generated_private_key_pem" {
  description = "Generated private key (PEM) when key_name not provided"
  value       = length(tls_private_key.this) > 0 ? tls_private_key.this[0].private_key_pem : null
  sensitive   = true
}

output "effective_key_name" {
  description = "The key name actually used by the instance"
  value       = var.key_name != "" ? var.key_name : (length(aws_key_pair.this) > 0 ? aws_key_pair.this[0].key_name : null)
}
