variable "project" {

    type = string
  
}

variable "environment" {
  
  type = string

}

variable "ami_id" {

    type = string

  
}

variable "instance_name" {

    type = string
  
}

variable "subnet_ids" {
  type = list(string)
}

variable "instance_type" {

    type = string
  
}

variable "vpc_security_group_ids" {

    type = list
  
}

variable "ec2_tags" {

    type  = map
  
}

variable "iam_instance_profile" {
  type    = string
  default = null
}

variable "root_block_device" {
  description = "Configuration block to customize details about the root block device of the instance"
  type = object({
    volume_type           = optional(string, "gp3")
    volume_size           = optional(number, 20)
    delete_on_termination = optional(bool, true)
    encrypted             = optional(bool, true)
  })
  default = null
}