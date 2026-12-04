resource "aws_instance" "main" {
    ami = var.ami_id
    instance_type = var.instance_type
    vpc_security_group_ids = var.vpc_security_group_ids
    subnet_id = var.subnet_ids[0]
    iam_instance_profile   = var.iam_instance_profile
    tags = merge(var.ec2_tags,local.common_tags,
    {
        Name = "${local.common_name}-${var.instance_name}"
    })


    dynamic "root_block_device" {
    for_each = var.root_block_device != null ? [var.root_block_device] : []
    content {
      volume_type           = root_block_device.value.volume_type
      volume_size           = root_block_device.value.volume_size
      delete_on_termination = root_block_device.value.delete_on_termination
      encrypted             = root_block_device.value.encrypted
    }

}

}