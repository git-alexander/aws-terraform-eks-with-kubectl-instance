output "eks_kubectl_sg_out" {
  value = aws_security_group.eks_kubectl_sg.id
}


output "eks_nat_sg_out" {
  value = aws_security_group.eks_nat_sg.id
}