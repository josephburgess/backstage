output "ipv4" {
  value = digitalocean_reserved_ip.gesso.ip_address
}

output "ipv6" {
  value = digitalocean_droplet.gesso.ipv6_address
}

output "media_bucket" {
  value = aws_s3_bucket.media.bucket
}

output "media_url" {
  value = "https://${aws_s3_bucket.media.bucket_regional_domain_name}/"
}

output "backups_bucket" {
  value = aws_s3_bucket.backups.bucket
}

output "app_access_key_id" {
  value = aws_iam_access_key.app.id
}

output "app_secret_access_key" {
  value     = aws_iam_access_key.app.secret
  sensitive = true
}

output "mailgun_sending_key" {
  value     = mailgun_api_key.app.secret
  sensitive = true
}
