module "ec2-instance" {
    source  = "terraform-aws-modules/ec2-instance/aws"
    version = "6.4.0"

    ami = "ami-0a0823e4ea064404d"

    for_each = toset(["one", "two", "three"])

    name = "instance-${each.key}"

    instance_type = "t3.micro"
    subnet_id = module.vpc.public_subnets[0]
    vpc_security_group_ids = [module.vpc.default_security_group_id]
}