set -e

echo "-----------------------------------------------------------"

terraform destroy -target=module.argo_cd -auto-approve
#rm -rf .terraform .terraform.lock.hcl 

echo "-----------------------------------------------------------"
echo "----------------------------------------------------------" 

terraform destroy -target=module.load_balancer -auto-approve
#rm -rf .terraform .terraform.lock.hcl 

echo "-----------------------------------------------------------" 
terraform destroy -target=module.eks -auto-approve
#rm -rf .terraform .terraform.lock.hcl

echo "++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++"
echo "------------------------------------------------------------" 

terraform destroy -target=module.vpc -auto-approve
rm -rf .terraform .terraform.lock.hcl

echo " Destroyed" 
