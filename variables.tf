variable "region" {
  description = "Region to deploy resources"
  type        = string
  default     = "eu-west-1"
}

variable "main_vpc_cidr_block" {
  description = "Cidr block for VPC"
  type        = string
  default     = "10.10.0.0/16"
}