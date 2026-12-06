variable "aws_region" {
  description = "AWS region for the disposable demo lab."
  type        = string
  default     = "ap-south-1"
}

variable "instance_type" {
  description = "Instance type used for both temporary test instances."
  type        = string
  default     = "t3.micro"
}
