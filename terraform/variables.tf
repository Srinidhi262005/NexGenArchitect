variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Project name for tagging"
  type        = string
  default     = "nexgen"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "production"
}

variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "availability_zones" {
  description = "List of AZs for the VPC"
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b"]
}

# RDS Variables
variable "db_name" {
  default = "productdb"
}

variable "db_username" {
  default = "admin"
}

variable "db_password" {
  description = "Master password for RDS"
  type        = string
  sensitive   = true
}

variable "db_instance_class" {
  default = "db.t3.micro"
}

variable "allocated_storage" {
  default = 20
}

# EC2 Variables
variable "instance_type" {
  default = "t3.micro"
}

variable "github_repo" {
  description = "URL of the application repository"
  type        = string
}

variable "notification_email" {
  default = "admin@example.com"
}

variable "domain_name" {
  description = "Custom domain name for the application"
  type        = string
}
