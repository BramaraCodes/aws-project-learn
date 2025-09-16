provider "aws" {
  region = "ap-south-1"

}

resource "aws_s3_bucket" "smartbuy" {
  bucket = "smartbuy-store-bucket"
  tags = {
    Name        = "store-bucket"
    Environment = "Dev"
  }
}

# Enable versioning for the S3 bucket
resource "aws_s3_bucket_versioning" "smartbuy" {
  bucket = aws_s3_bucket.smartbuy.id
  versioning_configuration {
    status = "Enabled"
  }
}

# Relaxed public access for the S3 bucket forq static website hosting
resource "aws_s3_bucket_public_access_block" "smartbuy" {
  bucket = aws_s3_bucket.smartbuy.id

  block_public_acls       = true
  ignore_public_acls      = true
  block_public_policy     = false
  restrict_public_buckets = false
}

# Upload index.html to the S3 bucket
resource "aws_s3_object" "index_html" { # Here index_html is the object resource name
  bucket = aws_s3_bucket.smartbuy.id
  key    = "index.html"
  source = "D:/smartbuy-store/index.html"
  acl    = "private"
  content_type = "text/html"
}

# Upload app-products.js to the S3 bucket
resource "aws_s3_object" "app_products_js" { # Here app_products_js is the object resource name
  bucket = aws_s3_bucket.smartbuy.id
  key    = "app-products.js"
  source = "D:/smartbuy-store/app-products.js"
  acl    = "private"
  content_type = "application/javascript"
}

# Upload styles.css to the S3 bucket
resource "aws_s3_object" "style_css" {  # Here styles_css is the object resource name
  bucket = aws_s3_bucket.smartbuy.id
  key    = "style.css"
  source = "D:/smartbuy-store/style.css"
  acl    = "private"
  content_type = "text/css"
}

# Enable static website hosting on the S3 bucket
resource "aws_s3_bucket_website_configuration" "smartbuy" {
  bucket = aws_s3_bucket.smartbuy.id

  index_document {
    suffix = "index.html"
  }

  error_document {
    key = "error.html"
  }
}

# Bucket policy to allow public read access to the objects in the bucket
resource "aws_s3_bucket_policy" "smartbuy" {
  bucket = aws_s3_bucket.smartbuy.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = "*"
        Action = "s3:GetObject"
        Resource = "${aws_s3_bucket.smartbuy.arn}/*"
      }
    ]
  })
}