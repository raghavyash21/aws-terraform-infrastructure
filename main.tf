# AWS Infrastructure Project
# Main Terraform configuration

# Get the AWS account ID
data "aws_caller_identity" "current" {}


# Find the available Availability Zones in the selected AWS region
data "aws_availability_zones" "available" {
  state = "available"
}

# Create the networking infrastructure
module "networking" {
  source = "./modules/networking"

  vpc_cidr            = var.vpc_cidr
  public_subnet_cidrs = var.public_subnet_cidrs
  availability_zones  = slice(data.aws_availability_zones.available.names, 0, 2)
  environment         = var.environment
}

# Create the EC2 web server
module "compute" {
  source = "./modules/compute"

  environment   = var.environment
  subnet_id     = module.networking.public_subnet_ids[0]
  instance_type = var.instance_type
  ami_id        = var.ami_id
  vpc_id        = module.networking.vpc_id
}


# Create a secure S3 application bucket
resource "aws_s3_bucket" "app" {
  bucket_prefix = "terraform-project-app-"

  tags = {
    Name        = "${var.environment}-app-bucket"
    Environment = var.environment
  }
}

# Enable bucket versioning
resource "aws_s3_bucket_versioning" "app" {
  bucket = aws_s3_bucket.app.id

  versioning_configuration {
    status = "Enabled"
  }
}

# Enable server-side encryption
resource "aws_s3_bucket_server_side_encryption_configuration" "app" {
  bucket = aws_s3_bucket.app.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

# Block all public access
resource "aws_s3_bucket_public_access_block" "app" {
  bucket = aws_s3_bucket.app.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
