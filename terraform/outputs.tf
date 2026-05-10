output "vpc_id" {
  description = "The ID of the VPC"
  value       = module.vpc.vpc_id
}

output "public_subnet_ids" {
  description = "List of IDs of public subnets"
  value       = module.vpc.public_subnet_ids
}

output "private_app_subnet_ids" {
  description = "List of IDs of private app subnets"
  value       = module.vpc.private_app_subnet_ids
}

output "private_db_subnet_ids" {
  description = "List of IDs of private database subnets"
  value       = module.vpc.private_db_subnet_ids
}

output "db_subnet_group_name" {
  description = "The name of the database subnet group"
  value       = module.vpc.db_subnet_group_name
}

output "nat_gateway_id" {
  description = "The ID of the NAT Gateway"
  value       = module.vpc.nat_gateway_id
}

# Security Group Outputs
output "alb_security_group_id" {
  value = module.security_groups.alb_security_group_id
}

output "app_security_group_id" {
  value = module.security_groups.app_security_group_id
}

output "rds_security_group_id" {
  value = module.security_groups.rds_security_group_id
}

# IAM Outputs
output "ec2_role_arn" {
  value = module.iam.ec2_role_arn
}

output "ec2_instance_profile_name" {
  value = module.iam.ec2_instance_profile_name
}

# RDS Outputs
output "rds_endpoint" {
  value = module.rds.rds_endpoint
}

output "rds_identifier" {
  value = module.rds.rds_identifier
}

# EC2 Outputs
output "launch_template_id" {
  value = module.ec2.launch_template_id
}

output "selected_ami_id" {
  value = module.ec2.ami_id
}

# Load Balancer & Auto Scaling Outputs
output "alb_dns_name" {
  value = module.alb.alb_dns_name
}

output "autoscaling_group_name" {
  value = module.autoscaling.autoscaling_group_name
}

# CloudWatch Outputs
output "sns_topic_arn" {
  value = module.cloudwatch.sns_topic_arn
}

output "log_group_app" {
  value = module.cloudwatch.log_group_app
}

# Domain Outputs
output "application_url" {
  value = module.route53.application_url
}
