resource "aws_route53_record" "resume2" {
    zone_id = var.hosted_zone_id
    name    = var.cf_alias
    type    = "A"

    alias {
        name                   = aws_cloudfront_distribution.website.domain_name
        zone_id                = "Z2FDTNDATAQYW2"
        evaluate_target_health = false
    }
}