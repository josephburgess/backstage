resource "aws_sesv2_email_identity" "site" {
  email_identity = var.domain
}
