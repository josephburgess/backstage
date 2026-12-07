resource "digitalocean_ssh_key" "breeze" {
  name       = "Breeze SSH Key"
  public_key = file(var.ssh_public_key_path)
}

# Sites run on the elisebeer.art droplet (gesso), behind its Caddy
data "terraform_remote_state" "gesso" {
  backend = "s3"
  config = {
    bucket  = "backstage-tfstate-746760141262"
    key     = "elisebeer.art/terraform.tfstate"
    region  = "eu-west-2"
    profile = "personal"
  }
}

resource "digitalocean_domain" "default" {
  name = "joeburgess.dev"
}

resource "digitalocean_record" "breeze" {
  domain     = digitalocean_domain.default.name
  type       = "A"
  name       = "breeze"
  value      = data.terraform_remote_state.gesso.outputs.ipv4
  ttl        = 60
  depends_on = [digitalocean_domain.default]
}

resource "digitalocean_record" "breeze_ipv6" {
  domain     = digitalocean_domain.default.name
  type       = "AAAA"
  name       = "breeze"
  ttl        = 60
  value      = data.terraform_remote_state.gesso.outputs.ipv6
  depends_on = [digitalocean_domain.default]
}

resource "digitalocean_record" "root" {
  domain     = digitalocean_domain.default.name
  type       = "A"
  name       = "@"
  value      = data.terraform_remote_state.gesso.outputs.ipv4
  ttl        = 60
  depends_on = [digitalocean_domain.default]
}


resource "digitalocean_record" "root_ipv6" {
  domain     = digitalocean_domain.default.name
  type       = "AAAA"
  name       = "@"
  ttl        = 60
  value      = data.terraform_remote_state.gesso.outputs.ipv6
  depends_on = [digitalocean_domain.default]
}

resource "digitalocean_record" "www" {
  domain     = digitalocean_domain.default.name
  type       = "A"
  name       = "www"
  value      = data.terraform_remote_state.gesso.outputs.ipv4
  ttl        = 60
  depends_on = [digitalocean_domain.default]
}

resource "digitalocean_record" "www_ipv6" {
  domain     = digitalocean_domain.default.name
  type       = "AAAA"
  name       = "www"
  ttl        = 60
  value      = data.terraform_remote_state.gesso.outputs.ipv6
  depends_on = [digitalocean_domain.default]
}

resource "digitalocean_record" "proton_verification" {
  domain = digitalocean_domain.default.name
  type   = "TXT"
  name   = "@"
  value  = "protonmail-verification=fa905b026720968d488cc0f4fa0be17348a118a3"
  ttl    = 3600
}

resource "digitalocean_record" "proton_dkim1" {
  domain = digitalocean_domain.default.name
  type   = "CNAME"
  name   = "protonmail._domainkey"
  value  = "protonmail.domainkey.d5lfl52ltybv3cpdmiftkg7niayuuujs4gyvdlw2lktltubplfntq.domains.proton.ch."
  ttl    = 3600
}

resource "digitalocean_record" "proton_dkim2" {
  domain = digitalocean_domain.default.name
  type   = "CNAME"
  name   = "protonmail2._domainkey"
  value  = "protonmail2.domainkey.d5lfl52ltybv3cpdmiftkg7niayuuujs4gyvdlw2lktltubplfntq.domains.proton.ch."
  ttl    = 3600
}

resource "digitalocean_record" "proton_dkim3" {
  domain = digitalocean_domain.default.name
  type   = "CNAME"
  name   = "protonmail3._domainkey"
  value  = "protonmail3.domainkey.d5lfl52ltybv3cpdmiftkg7niayuuujs4gyvdlw2lktltubplfntq.domains.proton.ch."
  ttl    = 3600
}

resource "digitalocean_record" "proton_mx1" {
  domain   = digitalocean_domain.default.name
  type     = "MX"
  name     = "@"
  value    = "mail.protonmail.ch."
  priority = 10
  ttl      = 3600
}

resource "digitalocean_record" "proton_mx2" {
  domain   = digitalocean_domain.default.name
  type     = "MX"
  name     = "@"
  value    = "mailsec.protonmail.ch."
  priority = 20
  ttl      = 3600
}

resource "digitalocean_record" "proton_spf" {
  domain = digitalocean_domain.default.name
  type   = "TXT"
  name   = "@"
  value  = "v=spf1 include:_spf.protonmail.ch ~all"
  ttl    = 3600
}

resource "digitalocean_record" "proton_dmarc" {
  domain = digitalocean_domain.default.name
  type   = "TXT"
  name   = "_dmarc"
  value  = "v=DMARC1; p=quarantine"
  ttl    = 3600
}

output "joeburgess_url" {
  value = "https://joeburgess.dev"
}

output "breeze_url" {
  value = "https://breeze.joeburgess.dev"
}

