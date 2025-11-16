variable "vpc_cider" {
  default     = "10.0.0.0/16"
}

variable "enable_dns_hostnames" {
    default = true
}

variable "project_name" {
    type = string
}

variable "environment" {
    type = string
}
variable "common_tag" {
    default = {}
}
variable "vpc_tags" {
    default = {}
}
variable "igw_tags" {
    default ={}
}
variable "public_subnets_cidrs" {
    type = list
      validation {
        condition     = length(var.public_subnets_cidrs) == 2
        error_message = "please provide two valid public subnet cidrs"
      }
}
variable "public_cidr_tags" {
    default ={}
}
variable "private_subnets_cidrs" {
    type = list
      validation {
        condition     = length(var.private_subnets_cidrs) == 2
        error_message = "please provide two valid public subnet cidrs"
      }
}
variable "private_cidr_tags" {
    default ={}
}
variable "database_subnets_cidrs" {
    type = list
      validation {
        condition     = length(var.database_subnets_cidrs) == 2
        error_message = "please provide two valid public subnet cidrs"
      }
}
variable "database_cidr_tags" {
    default ={}
}

variable "is_peering_required" {
type = bool
  default = false
}