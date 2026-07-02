resource "aws_s3_object" "index" {
    bucket       = aws_s3_bucket.website.id
    key          = "index.html"
    source       = "index.html"
    content_type = "text/html"
    etag         = filemd5("index.html")
}

resource "aws_s3_object" "error" {
    bucket       = aws_s3_bucket.website.id
    key          = "error.html"
    source       = "error.html"
    content_type = "text/html"
    etag         = filemd5("error.html")
}