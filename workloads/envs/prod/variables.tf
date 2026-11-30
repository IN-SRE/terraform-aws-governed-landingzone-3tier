variable "region" {
    description = "this is aws region for HR-dev-VPC" 
    default = "us-east-1"
    type = string
}

variable "department" {
    description = "project3 department name"
    default = "HR"
    type = string
  
}

variable "environment" {
    description = "define enviornment for resource"
    default = "Prod"
    type = string
  
}
variable "cidr" {
    description = "hr-prod-vpc cidr"
    default = "10.2.0.0/16"
    type = string
  
}

variable "av_zones" {
    description = "define availablity zones for hr-dev-vpc"
    default = [ "us-east-1a", "us-east-1b" ]
    type = list(string)
  
}

variable "private_subnets" {
    description = "define private subnets for hr-prod-vpc"
    default = [ "10.2.3.0/24", "10.2.4.0/24" ]
    type = list(string)
  
}

variable "private_subnets_names" {
    description = "define private subnets names for hr-prod-vpc"
    default = ["private-prod-01" , "private-prod-02"]
    type = list(string)
  
}

variable "public_subnets" {
    description = "define public subnets for hr-prod-vpc"
    default = [ "10.2.1.0/24", "10.2.2.0/24" ]
    type = list(string)
  
}

variable "public_subnets_names" {
    description = "define public subnets names for hr-prod-vpc"
    default = ["public-prod-01" , "public-prod-02"]
    type = list(string)
  
}

variable "db_subnets" {
    description = "define database subnets for hr-prod-vpc"
    default = [ "10.2.11.0/24", "10.2.12.0/24" ]
    type = list(string)
}
