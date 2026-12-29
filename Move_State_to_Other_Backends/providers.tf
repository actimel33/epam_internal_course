terraform {
  backend "s3" {
    bucket = "cmtr-sdlada1n-backend-new-bucket-1798572214"
    key    = "tf_code.tfstate"
    region = "eu-west-1"
  }
}
