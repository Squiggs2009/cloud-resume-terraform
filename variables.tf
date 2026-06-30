variable "bucket_name" {
    description = "name of the S3 bucket for the resume website"
    type        = string
    default     = "nodelync-resume-tf"
}

variable "project_name" {
    description = "Project name used for tagging resources"
    type        = string
    default     = "cloud-resume"  
}

variable "environment" {
    description = "Deployment environment"
    type        = string
    default     = "production"
}

variable "domain_name" {
    description = "Primary domain name for the resume website"
    type        = string
    default     = "resume.nodelync.cloud"
}

variable "hosted_zone_id" {
    description  = "Route 53 hosted zone ID for nodelync.cloud"
    type         = string
    default      = "Z02678192ZMT1TWNEJU87"
}
variable "cf_alias" {
    description = "Temporary Cloudfront alias for Terraform distribution"
    type        = string
    default     = "resume2.nodelync.cloud"
}