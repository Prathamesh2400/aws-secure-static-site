variable "aws_region" {
  description = "AWS region for the S3 bucket."
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Globally unique prefix for the bucket name."
  type        = string
  default     = "prathamesh-secure-static-site"
}
