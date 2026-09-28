terraform {
  required_providers {
    digitalocean = {
      source  = "digitalocean/digitalocean"
      version = "~> 2.0"
    }
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
    mailgun = {
      source  = "wgebis/mailgun"
      version = "~> 0.10"
    }
    github = {
      source  = "integrations/github"
      version = "~> 6.0"
    }
  }
  backend "s3" {
    bucket       = "backstage-tfstate-746760141262"
    key          = "elisebeer.art/terraform.tfstate"
    region       = "eu-west-2"
    profile      = "personal"
    use_lockfile = true
  }
}

provider "digitalocean" {
  token = var.do_token
}

provider "aws" {
  profile = var.aws_profile
  region  = "eu-west-2"
}

provider "mailgun" {
  api_key = var.mailgun_api_key
}

provider "github" {
  owner = "josephburgess"
}

data "aws_caller_identity" "current" {}
