variable "aws_region" {
  type        = string
  description = "AWS region for lab resources"
  default     = "ap-south-1"
}

variable "project_prefix" {
  type        = string
  description = "Prefix applied to AWS resource names"
  default     = "int333-lab"
}

variable "instance_type" {
  type        = string
  description = "EC2 instance size"
  default     = "t3.micro"
}

variable "key_name" {
  type        = string
  description = "Existing EC2 SSH key pair name in the target region"
}

variable "ssh_allowed_cidr" {
  type        = string
  description = "Restrict SSH to your public IP CIDR (e.g., 203.0.113.10/32)"
  default     = "0.0.0.0/0"
}
