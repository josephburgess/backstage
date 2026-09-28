locals {
  github_secrets = {
    AWS_ACCESS_KEY_ID     = aws_iam_access_key.app.id
    AWS_SECRET_ACCESS_KEY = aws_iam_access_key.app.secret
    MAILGUN_API_KEY       = mailgun_api_key.app.secret
  }
}

resource "github_actions_environment_secret" "app" {
  for_each        = local.github_secrets
  repository      = "gesso"
  environment     = "production"
  secret_name     = each.key
  plaintext_value = each.value
}

resource "github_actions_environment_variable" "bucket" {
  repository    = "gesso"
  environment   = "production"
  variable_name = "AWS_STORAGE_BUCKET_NAME"
  value         = aws_s3_bucket.media.bucket
}
