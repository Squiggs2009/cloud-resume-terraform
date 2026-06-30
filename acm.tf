resource "aws_acm_certificate" "cert" {
    domain_name       = var.domain_name
    validation_method = "DNS"

    tags = {
        Project     = var.project_name
        Environment = var.environment
        ManagedBy   = "terraform"
    }

    lifecycle {
        create_before_destroy = true
    }
}

resource "aws_route53_record" "cert_validation" {
  for_each = {
    for dvo in aws_acm_certificate.cert.domain_validation_options : dvo.domain_name => {
      name   = dvo.resource_record_name
      record = dvo.resource_record_value
      type   = dvo.resource_record_type
    }
  }

  allow_overwrite = true
  name            = each.value.name
  records         = [each.value.record]
  ttl             = 60
  type            = each.value.type
  zone_id         = var.hosted_zone_id
}

resource "aws_acm_certificate_validation" "cert" {
    certificate_arn         = aws_acm_certificate.cert.arn
    validation_record_fqdns = [for record in aws_route53_record.cert_validation : record.fqdn]
}

resource "aws_acm_certificate" "resume2" {
  domain_name       = "resume2.nodelync.cloud"
  validation_method = "DNS"

  tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "terraform"
  }

  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_route53_record" "resume2_cert_validation" {
  for_each = {
    for dvo in aws_acm_certificate.resume2.domain_validation_options : dvo.domain_name => {
      name   = dvo.resource_record_name
      record = dvo.resource_record_value
      type   = dvo.resource_record_type
    }
  }

  allow_overwrite = true
  name            = each.value.name
  records         = [each.value.record]
  ttl             = 60
  type            = each.value.type
  zone_id         = var.hosted_zone_id
}

resource "aws_acm_certificate_validation" "resume2" {
  certificate_arn         = aws_acm_certificate.resume2.arn
  validation_record_fqdns = [for record in aws_route53_record.resume2_cert_validation : record.fqdn]
}