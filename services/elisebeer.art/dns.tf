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

resource "digitalocean_record" "ses_dkim" {
  count  = 3
  domain = digitalocean_domain.site.id
  type   = "CNAME"
  name   = "${aws_sesv2_email_identity.site.dkim_signing_attributes[0].tokens[count.index]}._domainkey"
  value  = "${aws_sesv2_email_identity.site.dkim_signing_attributes[0].tokens[count.index]}.dkim.amazonses.com."
  ttl    = 3600
}

resource "digitalocean_record" "dmarc" {
  domain = digitalocean_domain.site.id
  type   = "TXT"
  name   = "_dmarc"
  value  = "v=DMARC1; p=none"
  ttl    = 3600
}
