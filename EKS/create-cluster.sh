#!/bin/bash
set -e

echo "==============================="
echo "STEP-1: Create VPC using Terraform"
echo "==============================="
cd 01_VPC_terraform-manifests
terraform init 
terraform apply -auto-approve

echo
echo "==============================="
echo "STEP-2: Create EKS Cluster using Terraform"
echo "==============================="
cd ../02_EKS_terraform-manifests
terraform init 
terraform apply -var-file=env/dev.tfvars -auto-approve
echo
echo "✅ EKS Cluster and VPC creation completed successfully!"

echo 
echo "==============================="
echo "Step-3: Creating OIDC and IRSA" 
echo "==============================="
cd ../03_oidc-IRSA-Demo
terraform init
terraform apply -auto-approve 
echo
echo " OIDC & IRSA creation completed!"

echo "--------------------------------------------"
echo "Step-4 : LB controller install"
cd ../06_Load_Balancer_controller
terraform init 
terraform apply -auto-approve 
echo 

echo "-----------------------------------------------" 
echo "Step-5 : Install external DNS" 
cd ../07_externaldns-install
terraform init 
terraform apply -auto-approve 
echo "------------------------------------------------" 
