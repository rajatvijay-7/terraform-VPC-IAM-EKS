variable "aws-region" {
  type        = string
  description = "This is a region in which we are going to create resource"
}

variable "aws-vpc-cidr" {
  type        = string
  description = "This is the CIDR block we want to define in our VPC"
}

variable "az1" {
  type        = string
  description = "This is availability zone1"
}

variable "az2" {
  type        = string
  description = "This is avaialability zone2"
}

variable "private-cidr-1" {
  type = string
  description = "This is the private cidr 1"
}

variable "private-cidr-2" {
  type = string
  description = "This is the private cidr 2"
}

variable "public-cidr-1" {
  type = string
  description = "This is the public cidr 1"
}

