resource "aws_iam_user" "app" {
  name = "gesso-app"
}

resource "aws_iam_access_key" "app" {
  user = aws_iam_user.app.name
}

data "aws_iam_policy_document" "app" {
  statement {
    actions   = ["s3:GetObject", "s3:PutObject", "s3:DeleteObject"]
    resources = ["${aws_s3_bucket.media.arn}/*"]
  }

  statement {
    actions   = ["s3:ListBucket"]
    resources = [aws_s3_bucket.media.arn]
  }

  statement {
    actions   = ["s3:PutObject"]
    resources = ["${aws_s3_bucket.backups.arn}/*"]
  }

  statement {
    actions   = ["ses:SendEmail", "ses:SendRawEmail"]
    resources = ["arn:aws:ses:eu-west-2:${data.aws_caller_identity.current.account_id}:identity/*"]
  }
}

resource "aws_iam_user_policy" "app" {
  name   = "gesso-app"
  user   = aws_iam_user.app.name
  policy = data.aws_iam_policy_document.app.json
}
