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

resource "digitalocean_record" "dmarc" {
  domain = digitalocean_domain.site.id
  type   = "TXT"
  name   = "_dmarc"
  value  = "v=DMARC1; p=none"
  ttl    = 3600
}
