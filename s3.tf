resource "aws_s3_bucket" "website" {
    bucket = var.bucket_name

    tags = {
        Project     = var.project_name
        Environment = var.environment
        ManagedBy   = "terraform"
    }
}

resource "aws_s3_bucket_public_access_block" "website" {
    bucket = aws_s3_bucket.website.id

    block_public_acls       = true
    ignore_public_acls      = true
    block_public_policy     = true
    restrict_public_buckets = true
}

resource "aws_s3_bucket_website_configuration" "website" {
    bucket = aws_s3_bucket.website.id

    index_document {
        suffix = "index.html"
    }

    error_document {
        key = "error.html"
    }
}