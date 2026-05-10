terraform {
  required_version = ">= 1.0.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

# 1. Networking
module "vpc" {
  source             = "./modules/vpc"
  project_name       = var.project_name
  environment        = var.environment
  vpc_cidr           = var.vpc_cidr
  availability_zones = var.availability_zones
}

# 2. Security & Identity
module "security_groups" {
  source       = "./modules/security_groups"
  project_name = var.project_name
  environment  = var.environment
  vpc_id       = module.vpc.vpc_id
}

module "iam" {
  source       = "./modules/iam"
  project_name = var.project_name
  environment  = var.environment
}

# 3. Database
module "rds" {
  source                = "./modules/rds"
  project_name          = var.project_name
  environment           = var.environment
  db_name               = var.db_name
  db_username           = var.db_username
  db_password           = var.db_password
  db_instance_class     = var.db_instance_class
  allocated_storage     = var.allocated_storage
  db_subnet_group_name  = module.vpc.db_subnet_group_name
  rds_security_group_id = module.security_groups.rds_security_group_id
}

# 4. Domain & SSL (New)
module "route53" {
  source       = "./modules/route53"
  project_name = var.project_name
  environment  = var.environment
  domain_name  = var.domain_name
  alb_dns_name = module.alb.alb_dns_name
  alb_zone_id  = module.alb.alb_zone_id
}

module "acm" {
  source         = "./modules/acm"
  project_name   = var.project_name
  environment    = var.environment
  domain_name    = var.domain_name
  hosted_zone_id = module.route53.hosted_zone_id
}

# 5. Load Balancer (Updated with Cert)
module "alb" {
  source                = "./modules/alb"
  project_name          = var.project_name
  environment           = var.environment
  vpc_id                = module.vpc.vpc_id
  public_subnet_ids     = module.vpc.public_subnet_ids
  alb_security_group_id = module.security_groups.alb_security_group_id
  certificate_arn       = module.acm.certificate_arn
}

# 6. Compute
module "ec2" {
  source                    = "./modules/ec2"
  project_name              = var.project_name
  environment               = var.environment
  instance_type             = var.instance_type
  ec2_instance_profile_name = module.iam.ec2_instance_profile_name
  app_security_group_id     = module.security_groups.app_security_group_id
  github_repo               = var.github_repo
  db_host                   = module.rds.rds_endpoint
  db_name                   = module.rds.rds_db_name
  db_user                   = var.db_username
  db_password               = var.db_password
}

# 7. Scalability
module "autoscaling" {
  source                = "./modules/autoscaling"
  project_name          = var.project_name
  environment           = var.environment
  private_app_subnet_ids = module.vpc.private_app_subnet_ids
  launch_template_id    = module.ec2.launch_template_id
  target_group_arn      = module.alb.target_group_arn
}

# 8. Monitoring
module "cloudwatch" {
  source                  = "./modules/cloudwatch"
  project_name            = var.project_name
  environment             = var.environment
  autoscaling_group_name  = module.autoscaling.autoscaling_group_name
  rds_identifier          = module.rds.rds_identifier
  alb_arn_suffix          = module.alb.alb_arn_suffix
  target_group_arn_suffix = module.alb.target_group_arn_suffix
  notification_email      = var.notification_email
}
