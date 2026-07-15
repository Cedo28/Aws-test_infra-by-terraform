#Region
variable "region" {
  description = "la région où je déploie le VPC"
  type        = string
  default     = "eu-west-3"
}

#Zone
variable "a_zone" {
  description = "zone de disponibilité"
  type        = string
  default     = "eu-west-3a"
}

#Nomprojet
variable "project_name" {
  description = "nom du projet"
  type        = string
  default     = "aws_terra_test"
}

#VPC
variable "vpc_cidr" {
  description = "le vpc de la région"
  type        = string
  default     = "10.0.0.0/16"
}

#subnet_public
variable "spub_cidr" {
  description = "sous-réseau publique"
  type        = string
  default     = "10.0.1.0/24"
}

#subnet_private
variable "spriv_cidr" {
  description = "sous-réseau privé"
  type        = string
  default     = "10.0.2.0/24"
}

#instance EC2
variable "i_ec2" {
  description = "machine virtuelle"
  type        = string
  default     = "t3.micro"
}