# Velero has its OWN state (separate key in the same bucket), so it can be
# applied/destroyed independently of the Phase-1 infra state.
terraform {
  backend "s3" {
    bucket       = "banking-platform-tfstate-118178010323"
    key          = "dev/velero.tfstate"
    region       = "ap-southeast-2"
    use_lockfile = true
    encrypt      = true
  }
}
