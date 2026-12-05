terraform {
  backend "s3" {
    bucket       = "the-great-books-terraform-state"
    key          = "bootstrap/terraform.tfstate"
    region       = "eu-north-1"
    encrypt      = true
    use_lockfile = true
  }
}
