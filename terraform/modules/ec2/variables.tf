variable "project_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "ami_id" {
  description = "Optional AMI ID. If null, data source will find the latest Amazon Linux 2023"
  type        = string
  default     = null
}

variable "ec2_instance_profile_name" {
  type = string
}

variable "app_security_group_id" {
  type = string
}

variable "github_repo" {
  type    = string
  default = "https://github.com/yourusername/multi-tier-app.git"
}

variable "db_host" {
  type = string
}

variable "db_name" {
  type = string
}

variable "db_user" {
  type = string
}

variable "db_password" {
  type      = string
  sensitive = true
}
