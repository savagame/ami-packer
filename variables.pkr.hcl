variable "region" {
  type    = string
  default = "ap-southeast-1"
}


variable "instance_type" {
  type    = string
  default = "t3.micro"
}


variable "ami_name" {
  type    = string
  default = "al2023-nginx"
}