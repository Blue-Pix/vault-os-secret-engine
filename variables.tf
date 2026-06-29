variable "aws_region" {
  description = "AWS region where resources will be created"
  type        = string
  default     = "ap-northeast-1"
}

variable "vault_license_secret_arn" {
  description = "ARN of AWS Secrets Manager secret containing Vault Enterprise license"
  type        = string
}

variable "vault_tls_ca_bundle" {
  description = "ARN of AWS Secrets Manager secret containing Vault TLS CA bundle"
  type        = string
}

variable "vault_tls_cert_arn" {
  description = "ARN of AWS Secrets Manager secret containing Vault TLS certificate"
  type        = string
}

variable "vault_tls_cert_key_arn" {
  description = "ARN of AWS Secrets Manager secret containing Vault TLS certificate private key"
  type        = string
}

variable "vault_fqdn" {
  description = "Fully qualified domain name for Vault"
  type        = string
}

variable "vault_instance_type" {
  description = "EC2 instance type for Vault server"
  type        = string
  default     = "t3.small"
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "CIDR block for the public subnet"
  type        = string
  default     = "10.0.1.0/24"
}

variable "private_subnet_cidr" {
  description = "CIDR block for the private subnet"
  type        = string
  default     = "10.0.2.0/24"
}

variable "allowed_ssh_cidr" {
  description = "CIDR block allowed to SSH to the RHEL instance"
  type        = string
  validation {
    condition     = can(cidrhost(var.allowed_ssh_cidr, 0))
    error_message = "Must be a valid CIDR block (e.g., 203.0.113.0/32)"
  }
}

variable "instance_type" {
  description = "EC2 instance type for RHEL server"
  type        = string
  default     = "t3.micro"
}

variable "ssh_key_name" {
  description = "Name of the EC2 key pair for SSH access"
  type        = string
}

variable "root_volume_size" {
  description = "Size of root volume in GB"
  type        = number
  default     = 20
}

variable "vault_domain" {
  description = "vault domain"
  type        = string
}