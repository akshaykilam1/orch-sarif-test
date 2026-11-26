terraform {
  backend "s3" {
    bucket = "orch-mp-test-30132"
    key    = "orch-mp-test/terraform.tfstate"
    region = "us-east-1"
  }
  required_providers { aws = { source = "hashicorp/aws" } }
}
provider "aws" { region = "us-east-1" }
module "app" {
  source = "./modules/app"
  name   = "orch-mp-30132"
}
module "nested" {
  source = "./modules/app"
  name   = "orch-mp-30132-b"
}
