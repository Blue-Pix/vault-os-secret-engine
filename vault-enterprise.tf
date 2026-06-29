module "vault" {
  source  = "hashicorp/vault-enterprise-hvd/aws"
  version = "~> 0.4.0"

  friendly_name_prefix = "vault-os-demo"

  net_vpc_id                 = aws_vpc.main.id
  net_lb_subnet_ids          = [aws_subnet.public.id]
  net_vault_subnet_ids       = [aws_subnet.private.id]
  net_ingress_lb_cidr_blocks = ["0.0.0.0/0"]

  sm_vault_license_arn      = var.vault_license_secret_arn
  sm_vault_tls_ca_bundle    = var.vault_tls_ca_bundle
  sm_vault_tls_cert_arn     = var.vault_tls_cert_arn
  sm_vault_tls_cert_key_arn = var.vault_tls_cert_key_arn

  vault_fqdn                      = var.vault_fqdn
  create_route53_vault_dns_record = true
  route53_vault_hosted_zone_name  = var.vault_domain

  vault_seal_awskms_key_arn = aws_kms_key.vault.arn

  vault_version = "2.0.2+ent"
  vault_plugin_urls = [
    "https://releases.hashicorp.com/vault-plugin-secrets-os/0.1.1+ent/vault-plugin-secrets-os_0.1.1+ent_linux_amd64.zip"
  ]

  vm_instance_type = var.vault_instance_type
  vm_key_pair_name = var.ssh_key_name

  load_balancing_scheme = "EXTERNAL"

  asg_node_count = 3

  ec2_allow_ssm = true

  depends_on = [
    aws_subnet.private,
    aws_subnet.public,
    aws_kms_key.vault
  ]
}

resource "aws_kms_key" "vault" {
  description             = "Vault auto-unseal key"
  deletion_window_in_days = 10
  enable_key_rotation     = true

  tags = {
    Name = "vault-auto-unseal-key"
  }
}

resource "aws_kms_alias" "vault" {
  name          = "alias/vault-os-demo-auto-unseal"
  target_key_id = aws_kms_key.vault.key_id
}
