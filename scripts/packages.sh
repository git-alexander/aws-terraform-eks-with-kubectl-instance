#!/bin/bash


#Install git

sudo yum install git -y

#Install helm

curl -fsSL -o helm.tar.gz https://get.helm.sh/helm-v3.14.0-linux-amd64.tar.gz && tar -zxvf helm.tar.gz && sudo mv linux-amd64/helm /usr/local/bin/helm

#Add helm repository

helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo update

