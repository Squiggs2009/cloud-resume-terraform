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
