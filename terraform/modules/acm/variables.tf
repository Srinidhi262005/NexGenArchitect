variable "domain_name" {
  description = "The primary domain name for the certificate"
  type        = string
}

variable "hosted_zone_id" {
  description = "The ID of the Route 53 hosted zone for DNS validation"
  type        = string
}

variable "project_name" {
  type = string
}

variable "environment" {
  type = string
}
