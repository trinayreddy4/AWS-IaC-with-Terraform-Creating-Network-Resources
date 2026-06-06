provider "aws" {
  region = var.region

  default_tags {
    tags = {
      managedBy = "terraform",

    }
  }
}