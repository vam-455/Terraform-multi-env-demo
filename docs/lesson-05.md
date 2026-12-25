**LESSON 5: TERRAFORM REMOTE BACKEND**

Objective:
Configure Amazon S3 to store Terraform state remotely and enable state locking.

**Step 1: Create S3 Bucket**

On Workstation EC2:

export AWS_REGION=ap-south-1
export BUCKET_NAME=YOUR_GLOBALLY_UNIQUE_BUCKET_NAME

Create bucket:

aws s3api create-bucket \
  --bucket "$BUCKET_NAME" \
  --region "$AWS_REGION" \
  --create-bucket-configuration LocationConstraint="$AWS_REGION"

This example applies to ap-south-1. Bucket creation syntax differs for us-east-1.

**Step 2: Enable Versioning**

aws s3api put-bucket-versioning \
  --bucket "$BUCKET_NAME" \
  --versioning-configuration Status=Enabled

Verify:

aws s3api get-bucket-versioning \
  --bucket "$BUCKET_NAME"
  
**Step 3: Block Public Access**

aws s3api put-public-access-block \
  --bucket "$BUCKET_NAME" \
  --public-access-block-configuration \
  BlockPublicAcls=true,IgnorePublicAcls=true,BlockPublicPolicy=true,RestrictPublicBuckets=true
  
**Step 4: Configure Encryption**

aws s3api put-bucket-encryption \
  --bucket "$BUCKET_NAME" \
  --server-side-encryption-configuration \
  '{"Rules":[{"ApplyServerSideEncryptionByDefault":{"SSEAlgorithm":"AES256"}}]}'
  
**Step 5: Create Backend Configuration**

environments/dev/backend.tf

terraform {
  backend "s3" {
    bucket = "YOUR_BUCKET_NAME"
 
    key = "dev/terraform.tfstate"
 
    region = "ap-south-1"
 
    encrypt = true
 
    use_lockfile = true
  }
}

environments/qa/backend.tf

terraform {
  backend "s3" {
    bucket = "YOUR_BUCKET_NAME"
 
    key = "qa/terraform.tfstate"
 
    region = "ap-south-1"
 
    encrypt = true
 
    use_lockfile = true
  }
}

environments/prod/backend.tf

terraform {
  backend "s3" {
    bucket = "YOUR_BUCKET_NAME"
 
    key = "prod/terraform.tfstate"
 
    region = "ap-south-1"
 
    encrypt = true
 
    use_lockfile = true
  }
}

Important:
The backend configuration uses literal values. Terraform input variables cannot be used directly inside a backend block.
S3-native locking requires a compatible Terraform version and appropriate S3 permissions.

**Step 6: Initialize Terraform**

Navigate to Dev:

cd ~/terraform-project/Terraform-multi-env-demo/environments/dev

Execute:
terraform init

Repeat for QA and Prod.

If you previously used local state, do not blindly reconfigure the backend. Review whether state migration is required.

**Lesson 5: Common Errors**

**Error 1: AccessDenied while creating S3 bucket**

Cause:
The IAM identity lacks required permissions, or an organization policy blocks bucket creation.

Troubleshooting:
aws sts get-caller-identity
Review the exact denied API action and IAM policies.

**Error 2: BucketAlreadyExists**

Cause:
S3 bucket names must be globally unique.

Solution:
Choose another bucket name.

**Error 3: Error acquiring state lock**

Cause:
Another Terraform operation may hold the lock, or lock-file permissions may be insufficient.

Solution:
Check active operations before taking action.
Do not immediately execute terraform force-unlock.

**Interview Question**

Q: Why do we use remote Terraform state?

Answer:

"We store Terraform state in Amazon S3 so multiple authorized engineers and Jenkins can access the same environment state. We enable encryption, versioning and state locking. Each environment has a separate state key to prevent state conflicts."
