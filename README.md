# Secure Static Website Hosting on AWS

A Terraform project that stores static website files in a private Amazon S3 bucket and delivers them through Amazon CloudFront using Origin Access Control (OAC). The intended design keeps the S3 bucket private rather than enabling public bucket access.

## Security design

- S3 Block Public Access is enabled.
- Bucket ownership controls disable ACL-based access.
- CloudFront Origin Access Control signs requests to the S3 origin.
- The bucket policy is intended to grant object reads to the designated CloudFront distribution only.
- Viewer traffic is redirected to HTTPS.

## Prerequisites

- Terraform 1.6 or newer
- AWS CLI v2
- An AWS account and an IAM identity permitted to create the S3, CloudFront and IAM resources

## Deploy

From this directory:

```
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform validate
terraform plan -out=tfplan
terraform apply tfplan
```

## Cleanup

```
aws s3 rm s3://$(terraform output -raw bucket_name)/ --recursive
terraform destroy
```
