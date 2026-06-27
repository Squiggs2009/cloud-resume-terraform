resource "aws_s3_bucket" "website" {
    bucket = "nodelync-resume-tf"

    tags = {
        Project     = "cloud_resume"
        Environment = "production"
        ManagedBy   = "terraform"
    }
}