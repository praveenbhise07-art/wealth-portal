variable "environment" {
  type = string
}

variable "location" {
  type    = string
  default = "canadacentral"
}

variable "app_name" {
  type    = string
  default = "wealthportal"
}

variable "pipeline_sp_object_id" {
  type    = string
  default = ""
}