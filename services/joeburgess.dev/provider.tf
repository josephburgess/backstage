terraform {
  required_providers {
    digitalocean = {
      source  = "digitalocean/digitalocean"
      version = "~> 2.0"
    }
  }
  backend "s3" {
    bucket       = "backstage-tfstate-746760141262"
    key          = "joeburgess.dev/terraform.tfstate"
    region       = "eu-west-2"
    profile      = "personal"
    use_lockfile = true
  }
}

provider "digitalocean" {
  token = var.do_token
}
