resource "vault_mount" "os" {
  path        = "os"
  type        = "vault-plugin-secrets-os"
  description = "OS Secrets Engine for managing user passwords"
}

resource "vault_os_secret_backend" "os" {
  mount                           = vault_mount.os.path
  max_versions                    = 10
  ssh_host_key_trust_on_first_use = true
}

resource "vault_os_secret_backend_host" "rhel" {
  mount   = vault_os_secret_backend.os.mount
  name    = "RHEL"
  address = aws_instance.rhel.public_ip
  port    = 22
}

resource "vault_os_secret_backend_account" "nagano" {
  mount       = vault_os_secret_backend.os.mount
  host        = vault_os_secret_backend_host.rhel.name
  name        = "nagano"
  username    = "nagano"
  password_wo = "xxxxx"
}

resource "vault_os_secret_backend_account" "chiikawa" {
  mount             = vault_os_secret_backend.os.mount
  host              = vault_os_secret_backend_host.rhel.name
  name              = "chiikawa"
  username          = "chiikawa"
  password_wo       = "Passw0rd!"
  rotation_schedule = "*/10 * * * *"
}

resource "vault_os_secret_backend_account" "hachiware" {
  mount              = vault_os_secret_backend.os.mount
  host               = vault_os_secret_backend_host.rhel.name
  name               = "hachiware"
  username           = "hachiware"
  password_wo        = "Passw0rd!"
  parent_account_ref = vault_os_secret_backend_account.nagano.name
}
