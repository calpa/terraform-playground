resource "docker_image" "vault" {
  name = "hashicorp/vault:1.17.1"
}

resource "docker_container" "vault" {
  image = docker_image.vault.image_id
  name  = "terraform_vault"

  ports {
    internal = 8200
    external = 8200
  }

  restart = "unless-stopped"
}
