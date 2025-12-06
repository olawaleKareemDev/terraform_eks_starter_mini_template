# AWS EC2 Instance Terraform Variables
# EC2 Instance Variables


variable "aws_region" {
  description = "Region in which AWS Resources to be created"
  type = string
  default = "us-east-1"  
}
# Environment Variable
variable "environment" {
  description = "Environment Variable used as a prefix"
  type = string
  default = "dev"
}
# Business Division
variable "business_divsion" {
  description = "Business Division in the large organization this Infrastructure belongs"
  type = string
  default = "SAP"
}
variable "cluster_name" {
  description = "Name of the EKS cluster. Also used as a prefix in names of related resources."
  type        = string
  default     = "eksdemo"
}


# AWS EC2 Instance Type
variable "instance_type" {
  description = "EC2 Instance Type"
  type = string
  default = "t3.micro"  
}

# AWS EC2 Instance Key Pair
variable "instance_keypair" {
  description = "AWS EC2 Key pair that need to be associated with EC2 Instance"
  type = string
  default = "eks-terraform-key"
}


variable "public_subnets" {
  description = "vpc public subnets"
}
variable "vpc_id" {
  description = "vpc id"
}

variable "module_vpc" {
  description = "vpc module"
}


variable "ssh_key_name" {
  description = "key name"
  default = "eks-terraform-key" 
}


variable "ssh_public_key" {
  description = "Public key"
  default = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIHS2Z28XWVyQaw7FcTQUNM6mEf0blk6FY8N++V6GCYp9 eksclustertest@gmail.com"
}