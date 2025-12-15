variable "ami" {
    description = "AMI ID you want to use for this instance"
    type = string
    default = "ami-099400d52583dd8c4" #Amazon Linux 2023 (kernel-6.1)
}

variable "instance_type" {
    description = "Type of instance you want to use"
    type = string
    default = "t3.micro"
}
