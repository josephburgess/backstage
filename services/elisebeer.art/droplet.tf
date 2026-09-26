data "digitalocean_ssh_key" "default" {
  name = var.ssh_key_name
}

resource "digitalocean_droplet" "gesso" {
  name       = "gesso"
  image      = "ubuntu-24-04-x64"
  region     = "lon1"
  size       = "s-1vcpu-2gb"
  ipv6       = true
  monitoring = true
  ssh_keys   = [data.digitalocean_ssh_key.default.id]
  user_data  = file("${path.module}/cloud-init.yaml")

  lifecycle {
    prevent_destroy = true
    ignore_changes  = [user_data, image]
  }
}

resource "digitalocean_reserved_ip" "gesso" {
  region     = digitalocean_droplet.gesso.region
  droplet_id = digitalocean_droplet.gesso.id
}

resource "digitalocean_firewall" "gesso" {
  name        = "gesso"
  droplet_ids = [digitalocean_droplet.gesso.id]

  dynamic "inbound_rule" {
    for_each = ["22", "80", "443"]
    content {
      protocol         = "tcp"
      port_range       = inbound_rule.value
      source_addresses = ["0.0.0.0/0", "::/0"]
    }
  }

  inbound_rule {
    protocol         = "udp"
    port_range       = "443"
    source_addresses = ["0.0.0.0/0", "::/0"]
  }

  dynamic "outbound_rule" {
    for_each = ["tcp", "udp"]
    content {
      protocol              = outbound_rule.value
      port_range            = "1-65535"
      destination_addresses = ["0.0.0.0/0", "::/0"]
    }
  }

  outbound_rule {
    protocol              = "icmp"
    destination_addresses = ["0.0.0.0/0", "::/0"]
  }
}
