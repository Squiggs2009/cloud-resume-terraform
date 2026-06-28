resource "aws_s3_bucket" "website" {
    bucket = "nodelync-resume-tf"

    tags = {
        Project     = "cloud_resume"
        Environment = "production"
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