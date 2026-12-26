terraform {
  backend "s3" {
    bucket       = "techfest-tfstate-niba-1798281770"
    key          = "techfest/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
