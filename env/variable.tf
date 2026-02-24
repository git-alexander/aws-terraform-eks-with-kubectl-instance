
#eks-kubectl instance  dynamic values


variable "eks_kubectl_instance_key_name" {
  default = "pri_mum"
}


variable "eks_kubectl_pem_key_local_path" {
  default = "/home/e1087/.pri_mum.pem"
}

variable "eks_kubectl_allowed_ports" {
  description = "List of ports to allow"
  type        = list(number)
  default     = [22, 80, 443, 9090, 8080, 9093]
}



#eks-node-group-template dynamic values


variable "eks_node_group_template_instance_key_name" {
  default = "pri_mum"
}

variable "eks_node_group_template_instance_type" {
  default = "t2.medium"
}