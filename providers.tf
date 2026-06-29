provider "aws" {
  region = var.aws_region
}

provider "vault" {
  address          = "https://${module.vault.vault_load_balancer_name}:8200"
  skip_child_token = true
  skip_tls_verify  = true
}