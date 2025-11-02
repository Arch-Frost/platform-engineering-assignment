variable "subnet_ids" { type = list(string) }
variable "app_sg_id" { type = string }
variable "instance_type" { 
    type = string 
    default = "t3.micro" 
    }
variable "ami" { 
    type = string
    description = "AMI id to use" 
    }
variable "desired_count" { 
    type = number
    default = 1 
    }
variable "name_prefix" { 
    type = string
    default = "tf-mini" 
    }

# validation
variable "desired_count" {
  type    = number
  default = 1
  validation {
    condition     = var.desired_count >= 1 && var.desired_count <= 4
    error_message = "desired_count must be between 1 and 4 for cost-safety"
  }
}
