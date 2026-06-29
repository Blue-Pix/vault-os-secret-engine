data "aws_ami" "rhel9" {
  most_recent = true
  owners      = ["309956199498"] # Red Hat official account

  filter {
    name   = "name"
    values = ["RHEL-9*_HVM-*-x86_64-*"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

resource "aws_iam_role" "rhel_instance" {
  name = "vault-demo-rhel-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      }
    ]
  })

  tags = {
    Name = "vault-demo-rhel-role"
  }
}

resource "aws_iam_instance_profile" "rhel_instance" {
  name = "vault-demo-rhel-profile"
  role = aws_iam_role.rhel_instance.name
}

resource "aws_instance" "rhel" {
  ami                    = data.aws_ami.rhel9.id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.public.id
  vpc_security_group_ids = [aws_security_group.rhel.id]
  iam_instance_profile   = aws_iam_instance_profile.rhel_instance.name
  key_name               = var.ssh_key_name

  root_block_device {
    volume_size = var.root_volume_size
    volume_type = "gp3"
  }

  depends_on = [
    module.vault,
    aws_internet_gateway.main
  ]

  tags = {
    Name = "vault-demo-rhel"
  }
}