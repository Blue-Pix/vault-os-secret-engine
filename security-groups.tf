resource "aws_security_group" "rhel" {
  name        = "vault-demo-rhel-sg"
  description = "Security group for RHEL instance"
  vpc_id      = aws_vpc.main.id

  # SSH access from allowed CIDR (external)
  ingress {
    description = "SSH from allowed CIDR"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.allowed_ssh_cidr]
  }

  egress {
    description = "Allow all outbound"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "rhel-security-group"
  }
}