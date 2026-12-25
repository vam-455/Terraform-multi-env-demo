**LESSON 6: MANUAL INFRASTRUCTURE DEPLOYMENT**

Objective:
Deploy infrastructure manually before introducing Jenkins automation.

**Step 1: Deploy Dev**

cd ~/terraform-project/Terraform-multi-env-demo/environments/dev

Initialize:
terraform init

Format:
terraform fmt -check

Validate:
terraform validate

Generate plan:
terraform plan -out=dev.tfplan

Review:
terraform show dev.tfplan

Check:
Correct AWS account.
Correct Region.
Expected VPC and subnet.
Correct EC2 AMI and instance type.
No unexpected destruction.
Expected cost.

Apply only after reviewing:

terraform apply dev.tfplan

Verify:

terraform output
terraform state list

**Step 2: Deploy QA**

cd ../qa

terraform init
terraform validate
terraform plan -out=qa.tfplan
terraform show qa.tfplan

After approval:

terraform apply qa.tfplan

Verify:

terraform output
terraform state list

**Step 3: Deploy Prod**

cd ../prod

terraform init
terraform validate
terraform plan -out=prod.tfplan
terraform show prod.tfplan

Only after authorization:

terraform apply prod.tfplan

Verify:

terraform output
terraform state list

**Step 4: Verify AWS Infrastructure**

Check EC2:

aws ec2 describe-instances \
  --query 'Reservations[].Instances[].[InstanceId,State.Name,InstanceType,VpcId]' \
  --output table

Check VPCs:

aws ec2 describe-vpcs \
  --query 'Vpcs[].[VpcId,CidrBlock]' \
  --output table

Check Terraform state:

terraform state list

Check S3:

aws s3 ls s3://YOUR_BUCKET_NAME/ --recursive

**Lesson 6: Common Errors**

**Error 1: Terraform wants to recreate existing resources**

Possible causes:
Wrong S3 state key.
Wrong AWS account.
Wrong Region.
Resource not tracked in state.

Solution:
Stop before applying.

Verify:
aws sts get-caller-identity
terraform state list
Review backend configuration.

**Error 2: Saved plan is stale**

Cause:
Terraform state changed after the plan was generated.

Solution:
Generate a fresh plan, review it and obtain approval again.

**Error 3: EC2 launch fails**

Possible causes:
Invalid AMI.
Insufficient IAM permissions.
AWS quota.
Unsupported instance type.
Review the exact AWS error.

**Interview Question**

Q: What is your manual Terraform deployment procedure?

Answer:
"I initialize Terraform, check formatting, validate the configuration and generate a saved execution plan. I review the proposed infrastructure changes before applying the plan. After deployment, I verify Terraform outputs, state and actual AWS resources."
