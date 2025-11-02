variable "aws_region" {
    type    = string
    default = "ap-south-1"
}

variable "name_prefix" {
    type    = string
    default = "tf-mini"
}

variable "vpc_cidr" {
    type    = string
    default = "10.0.0.0/16"
}

variable "azs" {
    type    = list(string)
    default = [
        "ap-south-1a",
        "ap-south-1b",
    ]
}

variable "public_subnet_cidrs" {
    type    = list(string)
    default = [
        "10.0.1.0/24",
        "10.0.2.0/24",
    ]
}

variable "admin_cidr_blocks" {
    type    = list(string)
    default = [
        "0.0.0.0/0",
    ]
}

variable "instance_type" {
    type    = string
    default = "t3.micro"
}

variable "desired_count" {
    type    = number
    default = 1
}
