resource "digitalocean_domain" "site" {
  name = var.domain
}

resource "digitalocean_record" "apex_ipv4" {
  domain = digitalocean_domain.site.id
  type   = "A"
  name   = "@"
  value  = digitalocean_reserved_ip.gesso.ip_address
  ttl    = 3600
}

resource "digitalocean_record" "apex_ipv6" {
  domain = digitalocean_domain.site.id
  type   = "AAAA"
  name   = "@"
  value  = digitalocean_droplet.gesso.ipv6_address
  ttl    = 3600
}

resource "digitalocean_record" "www" {
  domain = digitalocean_domain.site.id
  type   = "CNAME"
  name   = "www"
  value  = "@"
  ttl    = 3600
}

resource "digitalocean_record" "mailgun_sending" {
  for_each = { for r in mailgun_domain.mail.sending_records_set : r.id => r }
  domain   = digitalocean_domain.site.id
  type     = each.value.record_type
  name     = trimsuffix(each.value.name, ".${var.domain}")
  value    = each.value.record_type == "CNAME" ? "${each.value.value}." : each.value.value
  ttl      = 3600
}

resource "digitalocean_record" "mailgun_receiving" {
  for_each = { for r in mailgun_domain.mail.receiving_records_set : r.id => r }
  domain   = digitalocean_domain.site.id
  type     = each.value.record_type
  name     = trimsuffix(mailgun_domain.mail.name, ".${var.domain}")
  value    = "${each.value.value}."
  priority = each.value.priority
  ttl      = 3600
}

resource "digitalocean_record" "proton_verification" {
  domain = digitalocean_domain.site.id
  type   = "TXT"
  name   = "@"
  value  = "protonmail-verification=7cfd5ffd10567d1e08e59669345f24413f1e2094"
  ttl    = 3600
}

resource "digitalocean_record" "proton_dkim" {
  for_each = toset(["protonmail", "protonmail2", "protonmail3"])
  domain   = digitalocean_domain.site.id
  type     = "CNAME"
  name     = "${each.key}._domainkey"
  value    = "${each.key}.domainkey.dtixgtkakfw6r7uppo2ef3hv732gno3y7i3qhodc2yxiyt3al3r3a.domains.proton.ch."
  ttl      = 3600
}

resource "digitalocean_record" "proton_mx1" {
  domain   = digitalocean_domain.site.id
  type     = "MX"
  name     = "@"
  value    = "mail.protonmail.ch."
  priority = 10
  ttl      = 3600
}

resource "digitalocean_record" "proton_mx2" {
  domain   = digitalocean_domain.site.id
  type     = "MX"
  name     = "@"
  value    = "mailsec.protonmail.ch."
  priority = 20
  ttl      = 3600
}

resource "digitalocean_record" "proton_spf" {
  domain = digitalocean_domain.site.id
  type   = "TXT"
  name   = "@"
  value  = "v=spf1 include:_spf.protonmail.ch ~all"
  ttl    = 3600
}

resource "digitalocean_record" "dmarc" {
  domain = digitalocean_domain.site.id
  type   = "TXT"
  name   = "_dmarc"
  value  = "v=DMARC1; p=none"
  ttl    = 3600
}
