terraform {
  backend "s3" {
    bucket       = "terraform-multi-env-state-559148370687-945266db"
    key          = "qa/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
