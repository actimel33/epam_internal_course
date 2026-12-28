vpc_name             = "cmtr-sdlada1n-01-vpc"
vpc_cidr             = "10.10.0.0/16"
enable_dns_support   = true
enable_dns_hostnames = true
internet_gw_name     = "cmtr-sdlada1n-01-igw"
route_table_name     = "cmtr-sdlada1n-01-rt"

subnets = [
  {
    name              = "cmtr-sdlada1n-01-subnet-public-a"
    cidr_block        = "10.10.1.0/24"
    availability_zone = "eu-west-1a"
    public            = true
  },
  {
    name              = "cmtr-sdlada1n-01-subnet-public-b"
    cidr_block        = "10.10.3.0/24"
    availability_zone = "eu-west-1b"
    public            = true
  },
  {
    name              = "cmtr-sdlada1n-01-subnet-public-c"
    cidr_block        = "10.10.5.0/24"
    availability_zone = "eu-west-1c"
    public            = false
  },
]
