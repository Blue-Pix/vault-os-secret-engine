output "vault_lb_dns_name" {
  description = "DNS name of the Vault load balancer"
  value       = module.vault.vault_load_balancer_name
}

output "vault_url" {
  description = "URL to access Vault"
  value       = "http://${module.vault.vault_load_balancer_name}:8200"
}

output "vault_kms_key_id" {
  description = "KMS key ID used for auto-unseal"
  value       = aws_kms_key.vault.id
}

output "rhel_instance_id" {
  description = "EC2 instance ID"
  value       = aws_instance.rhel.id
}

output "rhel_instance_public_ip" {
  description = "Public IP address of RHEL instance"
  value       = aws_instance.rhel.public_ip
}

output "rhel_instance_private_ip" {
  description = "Private IP address of RHEL instance"
  value       = aws_instance.rhel.private_ip
}

output "vpc_id" {
  description = "VPC ID"
  value       = aws_vpc.main.id
}

output "public_subnet_id" {
  description = "Public subnet ID"
  value       = aws_subnet.public.id
}

output "private_subnet_id" {
  description = "Private subnet ID"
  value       = aws_subnet.private.id
}
