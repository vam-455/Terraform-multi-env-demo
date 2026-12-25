**LESSON 10: ADVANCED PRACTICES**

Objective:
Improve Terraform and Jenkins security, reliability and operational control.

**Step 1: IAM Least Privilege**

Create separate deployment roles:

JenkinsTerraformDevRole
 
JenkinsTerraformQARole
 
JenkinsTerraformProdRole

Grant each role only the permissions required for its environment.

For stronger isolation, use separate AWS accounts for Dev, QA and Prod.

**Step 2: Secure Terraform State**

Ensure:

S3 versioning enabled.
S3 Block Public Access enabled.
Encryption enabled.
IAM permissions restricted.
State locking enabled.
State files excluded from GitHub.

**Step 3: Drift Detection**

Navigate to an environment:

cd ~/terraform-project/Terraform-multi-env-demo/environments/dev

Execute:
terraform plan -refresh-only

Then:

terraform plan
Explanation

terraform plan -refresh-only helps inspect differences between remote resources and recorded state.

A normal terraform plan identifies changes required to reconcile actual infrastructure with the desired configuration.

**Step 4: Terraform Lifecycle Protection**

Example:

lifecycle {
  prevent_destroy = true
}

This prevents Terraform from planning destruction while the lifecycle rule remains in the resource configuration.

It is not a substitute for IAM restrictions, backups or AWS-level deletion protection.

**Step 5: GitHub Branch Protection**

Configure protection for:

main

Recommended:

Pull request required.
Code review required.
Terraform validation checks required.
Force pushes disabled.
Production deployment restricted.

**Step 6: Infrastructure Recovery**

If deployment fails:

Stop further promotion.
Review Jenkins logs.
Identify the affected AWS resources.
Check Terraform state.
Identify the problematic Git revision.
Prepare a corrective change.
Generate a new Terraform plan.
Review and approve the recovery.
Apply and verify.

Terraform does not automatically roll back all changes after a failed apply.

**Lesson 10: Common Errors**

**Error 1: Terraform drift**

Cause:
Resources changed outside Terraform.

Solution:
Investigate the changes and decide whether to update the Terraform configuration or restore the intended infrastructure.

**Error 2: State lock remains**

Cause:
An operation may still be running or may have terminated unexpectedly.

Solution:
Confirm no active Terraform process remains before considering lock recovery.

**Error 3: Failed production deployment**

Cause:
Could include IAM permissions, AWS API failures, resource dependencies or invalid configuration.

Solution:
Inspect partial changes and prepare a reviewed recovery plan.

**Interview Question**

Q: How do you secure Terraform infrastructure deployments?

Answer:
"We use least-privilege IAM roles, S3 remote state with encryption and locking, GitHub branch protection, Jenkins approval gates and separate environment configurations. We also monitor infrastructure changes and investigate drift before making corrective changes."
