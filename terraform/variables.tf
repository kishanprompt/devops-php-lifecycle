variable "aws_region" {
  type        = string
  default     = "ap-south-1"
  description = "Mumbai region for Delhi NCR/India latency"
}

variable "instance_type" {
  type        = string
  default     = "t3.micro"
}

variable "allowed_ssh_cidr" {
  type        = string
  description = "Restrict SSH to your IP/CIDR, e.g. 203.0.113.10/32"
}
