################################################################################
# AWS - LOCALSTACK
################################################################################
variable "aws_region" {
  type        = string
  description = "AWS region"
  default     = "eu-west-1"
}

variable "localstack_endpoint" {
  type        = string
  description = "LocalStack endpoint"
  default     = "http://localhost:4566"
}

variable "localstack_dummy" {
  type        = string
  description = "LocalStack dummy"
  default     = "test"
}

################################################################################
# EC2
################################################################################
variable "ami" {
  type        = string
  description = "AMI ID"
  default     = "ami-12345678"
}

variable "instance_type" {
  type        = string
  description = "Instance type"
  default     = "t2.micro"
}

variable "name" {
  type        = string
  description = "Instance name"
  default     = "mock-ec2"
}
