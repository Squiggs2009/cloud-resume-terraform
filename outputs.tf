output "cloudfront_domain_name" {
    description = "Cloudfront distribution domain name"
    value       = aws_cloudfront_distribution.website.domain_name
}

output "cloudfront_distribution_id" {
    description = "CLoudfront distribution ID"
    value       = aws_cloudfront_distribution.website.id
}

output "s3_bucket_name" {
    description = "Name of the S3 bucket"
    value       = aws_s3_bucket.website.bucket
}

output "website_url" {
    description = "Website URL"
    value       = "https://${var.cf_alias}"
}
