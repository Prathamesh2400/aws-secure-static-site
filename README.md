# Secure Static Website Hosting on AWS

A Terraform project that stores static website files in a private Amazon S3 bucket and delivers them through Amazon CloudFront using Origin Access Control (OAC). The intended design keeps the S3 bucket private rather than enabling public bucket access.

## Architecture

```mermaid
flowchart LR
  V[Website visitor] -->|HTTPS| CF[CloudFront distribution]
  CF -->|Signed origin request via OAC| S3[Private S3 bucket]
  IAM[IAM deployment identity] -->|Upload site files| S3
  BP[S3 Block Public Access] -. protects .-> S3
  POL[Bucket policy allows designated CloudFront distribution] -. controls .-> S3
```

## Security design

- S3 Block Public Access is enabled.
- Bucket ownership controls disable ACL-based access.
- CloudFront Origin Access Control signs requests to the S3 origin.
- The bucket policy is intended to grant object reads to the designated CloudFront distribution only.
- Viewer traffic is redirected to HTTPS.

Review the Terraform policy and distribution configuration before deployment to confirm the actual implementation.

## Prerequisites

- Terraform 1.6 or newer
- AWS CLI v2
- An AWS account and an IAM identity permitted to create the S3, CloudFront and IAM resources declared by the configuration

## Deploy

From this directory:

```bash
cp terraform.tfvars.example terraform.tfvars
# Review and edit the values required by the Terraform variables.
terraform init
terraform fmt -check
terraform validate
terraform plan -out=tfplan
# Review the plan and AWS costs before applying.
terraform apply tfplan
```

Upload the sample site after Terraform creates the bucket:

```bash
aws s3 sync site/ s3://$(terraform output -raw bucket_name)/ --delete
```

Get the CloudFront URL:

```bash
terraform output -raw cloudfront_url
```

CloudFront distribution deployment and cache propagation can take several minutes. Test the HTTPS URL and confirm that the site loads. Also verify that direct public access to the S3 object URL is denied.

## Validation checklist

- [ ] `terraform fmt -check` passes
- [ ] `terraform validate` passes
- [ ] Terraform plan reviewed
- [ ] CloudFront distribution reaches Deployed status
- [ ] Website loads over HTTPS through CloudFront
- [ ] Direct anonymous S3 object access is denied
- [ ] Bucket Block Public Access remains enabled
- [ ] CloudFront can retrieve the origin object

## Cleanup

Remove uploaded objects, then destroy the infrastructure:

```bash
aws s3 rm s3://$(terraform output -raw bucket_name)/ --recursive
terraform destroy
```

CloudFront and related resources can incur ongoing charges. Confirm that the distribution and bucket are removed when finished. For a custom domain, configure an ACM certificate in `us-east-1`, Route 53 records and distribution aliases.

## Evidence and screenshots

No live deployment screenshots are included yet. Once tested, add genuine screenshots of:
1. CloudFront distribution status and origin configuration.
2. S3 Block Public Access settings.
3. Successful HTTPS website response through CloudFront.
4. A denied direct S3 object request.

Redact account IDs, distribution identifiers and other sensitive information before publishing.
