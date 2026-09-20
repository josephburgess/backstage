variable "do_token" {
  description = "DigitalOcean Token"
  sensitive   = true
}

variable "ssh_public_key_path" {
  description = "ssh key path"
  default     = "~/.ssh/do_key.pub"
}

variable "ssh_private_key_path" {
  description = "Path to the SSH private key"
  type        = string
  default     = "~/.ssh/do_key"
}

variable "region" {
  description = "DO region"
  default     = "nyc1"
}

variable "domain_name" {
  description = "domain"
  default     = "joeburgess.dev"
}
