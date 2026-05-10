variable "project_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "private_app_subnet_ids" {
  type = list(string)
}

variable "launch_template_id" {
  type = string
}

variable "target_group_arn" {
  type = string
}

variable "min_size" {
  default = 2
}

variable "max_size" {
  default = 4
}

variable "desired_capacity" {
  default = 2
}
