provider "vault" {
  address = "http://127.0.0.1:8200"
  token   = var.vault_token
}

resource "vault_mount" "kv" {
  path        = "kv-v2"
  type        = "kv"
  description = "KV Secrets Engine"
}

resource "vault_kv_secret_v2" "example" {
  mount = vault_mount.kv.path
  name  = "myapp/config"
  data_json = jsonencode({
    username = "admin"
    password = "password123"
  })
}
