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

data "aws_caller_identity" "current" {}
