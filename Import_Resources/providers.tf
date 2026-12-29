terraform {
  backend "s3" {
    bucket = "cmtr-sdlada1n-backend-bucket-1798573459"
    key    = "tf_code.tfstate"
    region = "eu-west-1"
  }
}
