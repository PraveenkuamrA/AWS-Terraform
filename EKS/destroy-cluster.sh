#!/bin/bash
set -e

echo "==================================="
echo "STEP-1 : External-dns "
echo "===================================="
cd 07_externaldns-install
terraform destroy -auto-approve 
rm -rf .terraform .terraform.lock.hcl

echo "==================================="
echo "STEP-2 : Destroy LB  "
echo "===================================="
cd ../06_Load_Balancer_controller
terraform destroy -auto-approve
rm -rf .terraform .terraform.lock.hcl

echo "==================================="
echo "STEP-3 : Destroy OIDC "
echo "===================================="
cd ../03_oidc-IRSA-Demo
terraform destroy -auto-approve 
rm -rf .terraform .terraform.lock.hcl

echo "==============================="
echo "STEP-4: Destroy EKS Cluster"
echo "==============================="
cd ../02_EKS_terraform-manifests
terraform destroy -var-file=env/dev.tfvars -auto-approve

echo
echo "🧹 Cleaning up local Terraform cache..."
rm -rf .terraform .terraform.lock.hcl

echo
echo "==============================="
echo "STEP-5 : Destroy VPC"
echo "==============================="
cd ../01_VPC_terraform-manifests
terraform destroy -auto-approve

echo
echo "🧹 Cleaning up local Terraform cache..."
rm -rf .terraform .terraform.lock.hcl

echo
echo "✅ EKS Cluster and VPC destroyed and cleaned up successfully!"
