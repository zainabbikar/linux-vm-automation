# Linux VM Automation

Deploy a free-tier Linux VM on GCP using Terraform and set up Nginx.

## Setup

1. Replace YOUR_PROJECT_ID in terraform/main.tf
2. Deploy VM:
   ```bash
   cd terraform
   terraform init
   terraform apply

3. SSH into VM:
gcloud compute ssh terraform-demo-vm --zone us-central1-a

4. Run setup script:
cd scripts
chmod +x setup.sh
./setup.sh

5. Destroy VM after testing:
terraform destroy
