output "hosted_zone_id" {
  value = aws_route53_zone.main.zone_id
}

output "application_url" {
  value = "https://${var.domain_name}"
}
