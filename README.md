# backstage

Terraform for my sites.

- `services/joeburgess.dev`: droplet and DNS, with Proton Mail records
- `services/elisebeer.art`: droplet, DNS, S3 media and backups, Mailgun sending on `mail.elisebeer.art`, and Proton Mail on the root domain
- `tfstate`: the S3 bucket that holds the state for both sites

## Running

```sh
aws sso login --profile personal
cd services/<site>
cp example.tfvars terraform.tfvars   # first time only; fill in tokens from the DigitalOcean and Mailgun dashboards
terraform init
terraform plan
```

## State

Each site keeps its state at `<site>/terraform.tfstate` in `backstage-tfstate-746760141262` (eu-west-2). The bucket is versioned, keeps old versions for 90 days, and locks state while a command is running. The state includes secrets such as the app's AWS keys and the Mailgun sending key, so keep it out of git.

`tfstate/` keeps its own state locally, because the bucket can't hold the state that creates it. If that file is lost, recover it with `terraform import aws_s3_bucket.state backstage-tfstate-746760141262` (and the same for the other resources).

## Restoring state

Roll back to an earlier version:

```sh
B=backstage-tfstate-746760141262
K=elisebeer.art/terraform.tfstate
aws s3api list-object-versions --bucket $B --prefix $K --profile personal \
  --query 'Versions[].[VersionId,LastModified]' --output table
aws s3api copy-object --bucket $B --key $K --copy-source "$B/$K?versionId=<id>" --profile personal
terraform plan
```

If a command crashed and left the state locked: `terraform force-unlock <lock id from the error>`.
