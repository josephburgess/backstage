# backstage

Terraform for my sites.

- `services/joeburgess.dev`: DNS, with Proton Mail records. The sites run on the elisebeer.art droplet
- `services/elisebeer.art`: droplet, DNS, S3 media and backups, Mailgun sending on `mail.elisebeer.art`, and Proton Mail on the root domain
- `tfstate`: S3 bucket holding the state for both sites

## Running

```sh
aws sso login --profile personal
cd services/<site>
cp example.tfvars terraform.tfvars # fill in tokens from DigitalOcean/Mailgun
terraform init
terraform plan
```

## State

Each site keeps its state at `<site>/terraform.tfstate` in S3.

`tfstate/` keeps its own state locally. Recover it with `terraform import aws_s3_bucket.state backstage-tfstate-746760141262` (and the same for the other resources).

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
