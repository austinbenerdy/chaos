ui = true

listener "tcp" {
  address     = "0.0.0.0:8200"
  tls_disable = true
}

storage "raft" {
  path    = "/openbao/file"
  node_id = "openbao-1"
}

api_addr     = "http://openbao:8200"
cluster_addr = "http://openbao:8201"

# Unseals itself on startup using BAO_SEAL_KEY from .env. Lose that key and the
# stored secrets are gone for good.
seal "static" {
  current_key_id = "env-1"
  current_key    = "env://BAO_SEAL_KEY"
}

# Runs once, on an empty volume. Later edits here have no effect.
initialize "setup" {
  request "kv" {
    operation = "update"
    path      = "sys/mounts/secret"
    data = {
      type    = "kv"
      options = { version = "2" }
    }
  }

  request "userpass" {
    operation = "update"
    path      = "sys/auth/userpass"
    data      = { type = "userpass" }
  }

  request "admin-policy" {
    operation = "update"
    path      = "sys/policies/acl/admin"
    data = {
      policy = "path \"*\" { capabilities = [\"create\", \"read\", \"update\", \"patch\", \"delete\", \"list\", \"sudo\"] }"
    }
  }

  # The apps can read anything under secret/apps/ and nothing else.
  request "apps-policy" {
    operation = "update"
    path      = "sys/policies/acl/apps"
    data = {
      policy = "path \"secret/data/apps/*\" { capabilities = [\"read\"] }"
    }
  }

  request "admin-user" {
    operation = "update"
    path      = "auth/userpass/users/admin"
    data = {
      password = {
        eval_type   = "string"
        eval_source = "env"
        env_var     = "BAO_ADMIN_PASSWORD"
      }
      token_policies = ["admin"]
    }
  }

  request "apps-user" {
    operation = "update"
    path      = "auth/userpass/users/apps"
    data = {
      password = {
        eval_type   = "string"
        eval_source = "env"
        env_var     = "BAO_APPS_PASSWORD"
      }
      token_policies = ["apps"]
    }
  }
}
