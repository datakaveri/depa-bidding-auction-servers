# Overrides for the p3dx-depa-sandbox-fsid migration (layered on top of terraform.tfvars).
# init:  TF_DATA_DIR=.terraform-fsid terraform init -reconfigure -backend-config="bucket=p3dx-depa-sandbox-fsid-tfstate"
# plan:  TF_DATA_DIR=.terraform-fsid terraform plan -var-file=terraform-fsid.tfvars
gcp_project_id              = "p3dx-depa-sandbox-fsid"
image_repo                  = "us-central1-docker.pkg.dev/p3dx-depa-sandbox-fsid/bidding-auction"
frontend_certificate_map_id = "//certificatemanager.googleapis.com/projects/p3dx-depa-sandbox-fsid/locations/global/certificateMaps/wildcard-buyer-iudx-org-in-cert-map"
service_account_email       = "bidding-auction-services@p3dx-depa-sandbox-fsid.iam.gserviceaccount.com"
buyer_code_bucket           = "p3dx-depa-sandbox-fsid-buyer-code"
