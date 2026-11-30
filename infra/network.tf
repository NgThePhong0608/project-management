# ==============================================================================
# Networking, Security Groups & EC2 ECS Node
# ==============================================================================

resource "aws_security_group" "ec2" {
  name        = "${var.app_name}-ec2-sg"
  description = "Security group for pm-ec2-instance"
  vpc_id      = var.vpc_id

  ingress {
    description = "HTTP from CloudFront and web clients"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "SSH access"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_security_group" "rds" {
  name        = "rds-sg"
  description = "Created by RDS management console"
  vpc_id      = var.vpc_id

  ingress {
    description     = "MySQL access strictly from ECS EC2 security group"
    from_port       = 3306
    to_port         = 3306
    protocol        = "tcp"
    security_groups = [aws_security_group.ec2.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "ecs_node" {
  ami                    = var.ec2_ami_id
  instance_type          = var.ec2_instance_type
  key_name               = var.ec2_key_name
  subnet_id              = var.ec2_subnet_id
  vpc_security_group_ids = [aws_security_group.ec2.id]
  iam_instance_profile   = aws_iam_role.ecs_instance.name

  tags = {
    Name = "${var.app_name}-ecs-node"
  }

  lifecycle {
    # Prevent accidental replacement on AMI updates or user_data changes
    ignore_changes = [ami, user_data]
  }
}

resource "aws_eip" "ecs_node" {
  domain   = "vpc"
  instance = aws_instance.ecs_node.id
}

