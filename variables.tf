variable "aws_instance_type" {
    description = "what type of instance to launch"
    type = string
    validation {
      condition = var.aws_instance_type=="t2.micro" || var.aws_instance_type=="t3.micro"
      error_message = "Only t2 and t3 micro are allowed"
    }
  
}

variable "root_voulme_size" {
  type = number
  default = 30
}

variable "root_voulme_type" {
  type = string
  default = "gp2"
  
}