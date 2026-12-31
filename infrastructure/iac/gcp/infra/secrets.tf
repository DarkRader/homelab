module "ld_superuser_password" {
  source         = "../modules/secret"
  secret_id      = "LD_SUPERUSER_PASSWORD"
  manage_version = false

  labels = {
    managed-by = "terraform"
    app        = "linkding"
  }
}

module "linkding_db_password" {
  source         = "../modules/secret"
  secret_id      = "LINKDING_DB_PASSWORD"
  manage_version = false

  labels = {
    managed-by = "terraform"
    app        = "linkding"
  }
}

module "linkding_oidc_client_secret" {
  source         = "../modules/secret"
  secret_id      = "LINKDING_OIDC_CLIENT_SECRET"
  manage_version = false

  labels = {
    managed-by = "terraform"
    app        = "linkding"
  }
}

module "zitadel_admin_password" {
  source         = "../modules/secret"
  secret_id      = "ZITADEL_ADMIN_PASSWORD"
  manage_version = false

  labels = {
    managed-by = "terraform"
    app        = "zitadel"
  }
}

module "zitadel_db_password" {
  source         = "../modules/secret"
  secret_id      = "ZITADEL_DB_PASSWORD"
  manage_version = false

  labels = {
    managed-by = "terraform"
    app        = "zitadel"
  }
}

module "zitadel_masterkey" {
  source         = "../modules/secret"
  secret_id      = "ZITADEL_MASTERKEY"
  manage_version = false

  labels = {
    managed-by = "terraform"
    app        = "zitadel"
  }
}

module "n8n_db_password" {
  source         = "../modules/secret"
  secret_id      = "N8N_DB_PASSWORD"
  manage_version = true

  generate = {
    method = "base64"
    length = 32
  }

  labels = {
    managed-by = "terraform"
    app        = "n8n"
  }
}

module "n8n_encryption_key" {
  source         = "../modules/secret"
  secret_id      = "N8N_ENCRYPTION_KEY"
  manage_version = true

  generate = {
    method = "base64"
    length = 32
  }

  labels = {
    managed-by = "terraform"
    app        = "n8n"
  }
}

module "vaultwarden_db_password" {
  source         = "../modules/secret"
  secret_id      = "VAULTWARDEN_DB_PASSWORD"
  manage_version = true

  generate = {
    method = "base64"
    length = 32
  }

  labels = {
    managed-by = "terraform"
    app        = "vaultwarden"
  }
}

module "vaultwarden_admin_token" {
  source         = "../modules/secret"
  secret_id      = "VAULTWARDEN_ADMIN_TOKEN"
  manage_version = true

  generate = {
    method = "base64"
    length = 32
  }

  labels = {
    managed-by = "terraform"
    app        = "vaultwarden"
  }
}

module "vaultwarden_sso_client_secret" {
  source         = "../modules/secret"
  secret_id      = "VAULTWARDEN_SSO_CLIENT_SECRET"
  manage_version = false

  labels = {
    managed-by = "terraform"
    app        = "vaultwarden"
  }
}

module "uptime_kuma_admin_password" {
  source         = "../modules/secret"
  secret_id      = "UPTIME_KUMA_ADMIN_PASSWORD"
  manage_version = true

  generate = {
    method = "base64"
    length = 32
  }

  labels = {
    managed-by = "terraform"
    app        = "uptime-kuma"
  }
}

module "homepage_auth_secret" {
  source         = "../modules/secret"
  secret_id      = "HOMEPAGE_AUTH_SECRET"
  manage_version = true

  generate = {
    method = "base64"
    length = 32
  }

  labels = {
    managed-by = "terraform"
    app        = "homepage"
  }
}

module "homepage_oidc_client_secret" {
  source         = "../modules/secret"
  secret_id      = "HOMEPAGE_OIDC_CLIENT_SECRET"
  manage_version = false

  labels = {
    managed-by = "terraform"
    app        = "homepage"
  }
}

module "telegram_bot_token" {
  source         = "../modules/secret"
  secret_id      = "TELEGRAM_BOT_TOKEN"
  manage_version = false

  labels = {
    managed-by = "terraform"
    app        = "grafana"
  }
}

module "telegram_chat_id" {
  source         = "../modules/secret"
  secret_id      = "TELEGRAM_CHAT_ID"
  manage_version = false

  labels = {
    managed-by = "terraform"
    app        = "grafana"
  }
}
