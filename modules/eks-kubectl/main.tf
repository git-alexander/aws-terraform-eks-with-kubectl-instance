resource "aws_instance" "kubectl" {
  ami                         = "ami-0e53db6fd757e38c7"
  key_name                    = var.eks_kubectl_instance_key_name_in
  instance_type               = "t2.micro"
  associate_public_ip_address = true
  subnet_id                   = var.eks_public_1_in
  vpc_security_group_ids      = [var.eks_kubectl_sg_in]
  iam_instance_profile        = "role-needed" 

  provisioner "file" {
    source      = "${path.module}/../../scripts/aws_cli.sh"
    destination = "aws_cli.sh"
  }

  provisioner "file" {
    source      = "${path.module}/../../scripts/dns_entry.sh"
    destination = "dns_entry.sh"
  }

  provisioner "file" {
    source      = "${path.module}/../../scripts/packages.sh"
    destination = "packages.sh"
  }

  provisioner "file" {
    source      = "${path.module}/../../scripts/kubectl_install.sh"
    destination = "kubectl_install.sh"
  }

  connection {
    type        = "ssh"
    user        = "ec2-user"
    private_key = file(var.eks_kubectl_pem_key_path_local_in)
    host        = self.public_ip
    agent       = false
  }

  provisioner "remote-exec" {
    inline = [
      "bash aws_cli.sh",
      "bash dns_entry.sh",
      "bash packages.sh",
      "bash kubectl_install.sh"
      
    ]

    connection {
      type        = "ssh"
      user        = "ec2-user"
      private_key = file(var.eks_kubectl_pem_key_path_local_in)
      host        = self.public_ip
      agent       = false
    }
  }

  tags = {
    Name = "kubectl"
  }

}
