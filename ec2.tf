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

}