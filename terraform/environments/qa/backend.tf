terraform {
  backend "s3" {
    bucket       = "banking-platform-tfstate-118178010323"
    key          = "qa/networking.tfstate"
    region       = "ap-southeast-2"
    use_lockfile = true
    encrypt      = true
  }
}
