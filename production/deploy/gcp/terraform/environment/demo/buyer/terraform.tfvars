# -----------------------------------------------------------------------------
# Buyer demo deployment — iSPIRT/DEPA KMS end-to-end (TEST_MODE=false).
# Terraform loads this file automatically (terraform.tfvars).
# State backend bucket/prefix is in terraform.tf (points at the live buyer state).
# -----------------------------------------------------------------------------

gcp_project_id = "p3dx-depa-sandbox"
environment    = "tst"
image_repo     = "us-central1-docker.pkg.dev/p3dx-depa-sandbox/bidding-auction"
buyer_operator = "iudx"
image_tag      = "kms-e2e-nonprod-v2"  # v2 adds tee.launch_policy.allow_env_override=KMS_UNWRAP_URL

# Primary load-balanced arm (weight 0-1000).
traffic_weight = 1000

frontend_certificate_map_id = "//certificatemanager.googleapis.com/projects/p3dx-depa-sandbox/locations/global/certificateMaps/wildcard-buyer-iudx-org-in-cert-map"

buyer_domain_name = "bfe.buyer.iudx.org.in"
frontend_dns_zone = "bfe-buyer-iudx-org-in"

service_account_email = "ba-services@p3dx-depa-sandbox.iam.gserviceaccount.com"

# KMS mode: no Google-coordinator impersonation (the iSPIRT KMS authenticates
# the workload via the Confidential Space OIDC JWT, not WIP/impersonation).
tee_impersonate_service_accounts = ""

# End-to-end KMS: fetch real HPKE keys from the iSPIRT CCF KMS (not test keys).
test_mode         = "false"
buyer_code_bucket = "p3dx-depa-sandbox-buyer-code"
buyer_code_blob   = "generateBid.js"
