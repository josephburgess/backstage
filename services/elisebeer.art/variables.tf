variable "do_token" {
  description = "DigitalOcean API token"
  sensitive   = true
}

variable "mailgun_api_key" {
  description = "Mailgun account API key"
  sensitive   = true
}

variable "aws_profile" {
  description = "Local AWS CLI profile for the personal account"
  default     = "personal"
}

variable "ssh_key_name" {
  description = "Name of the SSH key already registered in DigitalOcean"
  default     = "Breeze SSH Key"
}

variable "domain" {
  description = "Site domain"
  default     = "elisebeer.art"
}
