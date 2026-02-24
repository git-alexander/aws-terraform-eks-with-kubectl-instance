variable "eks_vpc_id_in" {

}

variable "eks_nat_sg_ingress_ports" {
  type        = list(number)
  default     = [22, 80, 443]
  description = "list of ingress ports only"
}

variable "eks_nat_sg_egress_ports" {
  type        = list(number)
  default     = [80, 443]
  description = "list of egress ports only"
}


variable "eks_cluster_sg_id_in" {
  type = string
}


variable "eks_kubectl_allowed_ports_in" {

}
