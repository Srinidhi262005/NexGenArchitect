variable "project_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "autoscaling_group_name" {
  type = string
}

variable "rds_identifier" {
  type = string
}

variable "alb_arn_suffix" {
  type = string
}

variable "target_group_arn_suffix" {
  type = string
}

variable "notification_email" {
  type    = string
  default = "admin@example.com"
}
