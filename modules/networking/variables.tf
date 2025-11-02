variable "name_prefix" {
  type        = string
  description = "Name prefix for resources"
  default     = "tf-mini"
}

variable "vpc_cidr" {
  type        = string
  description = "CIDR block for VPC"
  default     = "10.0.0.0/16"
}

variable "azs" {
  type        = list(string)
  description = "List of AZ names to place subnets in"
  default     = []
}

variable "public_subnet_cidrs" {
  type        = list(string)
  description = "CIDR blocks for public subnets; length must match azs"
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "admin_cidr_blocks" {
  type        = list(string)
  description = "CIDR(s) allowed SSH access (for debugging)"
  default     = ["0.0.0.0/0"] # change to your IP for production
}

# Validate important assumptions
variable "ensure_azs_count" {
  type        = number
  description = "internal"
  default     = 0
}
