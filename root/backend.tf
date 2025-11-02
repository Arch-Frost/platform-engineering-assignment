terraform {
  backend "s3" {
    bucket = "your-existing-bucket-name"    # replace or pass via -backend-config
    key    = "terraform/state/mini-cloud.tfstate"
    region = "ap-south-1"
    dynamodb_table = "tf-state-lock"
  }
}
