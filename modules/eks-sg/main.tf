#KUBECTL_SERVER_SG

resource "aws_security_group" "eks_kubectl_sg" {
  name        = "eks_kubectl_sg"
  description = "This is only for kubectl instance"
  vpc_id      = var.eks_vpc_id_in

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "eks_kubectl_sg"
  }
}

# Ingress Rules
resource "aws_security_group_rule" "instance_sg_ingress" {
  for_each = { for port in var.eks_kubectl_allowed_ports_in : port => port }

  type              = "ingress"
  from_port         = each.value
  to_port           = each.value
  protocol          = "tcp"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.eks_kubectl_sg.id
}






# NAT_SG

resource "aws_security_group" "eks_nat_sg" {
  name        = "eks_nat_sg"
  description = "This is only for nat server"
  vpc_id      = var.eks_vpc_id_in

  tags = {
    Name = "eks_nat_sg"
  }
}

# Ingress Rules
resource "aws_security_group_rule" "eks_nat_sg_ingress" {
  for_each = { for port in var.eks_nat_sg_ingress_ports : port => port }

  type              = "ingress"
  from_port         = each.value
  to_port           = each.value
  protocol          = "tcp"
  cidr_blocks       = ["10.10.10.0/24"]
  security_group_id = aws_security_group.eks_nat_sg.id
}

# Egress Rules
resource "aws_security_group_rule" "eks_nat_sg_egress" {
  for_each = { for port in var.eks_nat_sg_egress_ports : port => port }

  type              = "egress"
  from_port         = each.value
  to_port           = each.value
  protocol          = "tcp"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.eks_nat_sg.id
}


data "aws_security_group" "eks_cluster_sg_id" {
  id = var.eks_cluster_sg_id_in


}

resource "aws_security_group_rule" "egress_rule" {
  type                     = "ingress"
  from_port                = 443
  to_port                  = 443
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.eks_kubectl_sg.id
  security_group_id        = data.aws_security_group.eks_cluster_sg_id.id
}

