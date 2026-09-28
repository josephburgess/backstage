resource "mailgun_domain" "mail" {
  name                          = "mail.${var.domain}"
  region                        = "eu"
  use_automatic_sender_security = true
}

resource "mailgun_api_key" "app" {
  role        = "sending"
  kind        = "domain"
  region      = "eu"
  domain_name = mailgun_domain.mail.name
  description = "gesso app"
}
