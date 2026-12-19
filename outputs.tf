output "bucket_name" {
  value       = aws_s3_bucket.site.bucket
  description = "Private S3 bucket name for site assets."
}

output "cloudfront_url" {
  value       = "https://${aws_cloudfront_distribution.site.domain_name}"
  description = "Public HTTPS URL of the CloudFront distribution."
}

output "cloudfront_distribution_id" {
  value = aws_cloudfront_distribution.site.id
}
