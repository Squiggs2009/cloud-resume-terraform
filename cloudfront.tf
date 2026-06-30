resource "aws_cloudfront_origin_access_control" "website" {
  name                              = "nodelync-resume-oac"
  description                       = "OAC for resume website S3 bucket"
  origin_access_control_origin_type = "s3"
  signing_behavior                  = "always"
  signing_protocol                  = "sigv4"
}

resource "aws_cloudfront_distribution" "website" {
    enabled             = true
    default_root_object = "index.html"
    aliases             = [var.cf_alias]

    origin {
        domain_name              = aws_s3_bucket.website.bucket_regional_domain_name
        origin_id                = "S3Origin"
        origin_access_control_id = aws_cloudfront_origin_access_control.website.id
    }

    default_cache_behavior {
    target_origin_id       = "S3Origin"
    viewer_protocol_policy = "redirect-to-https"
    allowed_methods        = ["GET", "HEAD"]
    cached_methods         = ["GET", "HEAD"]

    forwarded_values {
      query_string = false
      cookies {
        forward = "none"
      }
    }
  }


    restrictions {
        geo_restriction {
        restriction_type = "none"
        }
    }

    viewer_certificate {
        acm_certificate_arn      = aws_acm_certificate_validation.resume2.certificate_arn
        ssl_support_method       = "sni-only"
        minimum_protocol_version = "TLSv1.2_2021"
    }

    tags ={
        Project         = var.project_name
        Environment     = var.environment
        ManagesBy       = "terraform"
    }
}
