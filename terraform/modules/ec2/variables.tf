variable "ami" {
  type        = string
  description = "AMI ID"
  default     = "ami-0c55b159cbfafe1f0"
}

variable "instance_type" {
  type        = string
  description = "Instance type"
  default     = "t2.micro"
}

variable "name" {
  type        = string
  description = "Instance name"
  default     = "ec2"
}
