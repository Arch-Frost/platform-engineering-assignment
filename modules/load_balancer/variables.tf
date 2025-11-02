variable "subnet_ids" { type = list(string) }
variable "lb_sg_id" { type = string }
variable "target_instance_ids" { type = list(string) }
variable "vpc_id" { type = string }
variable "name_prefix" { 
    type = string
    default = "tf-mini" 
    }
