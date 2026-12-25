| Error | Common Cause | Troubleshooting |
|-------|--------------|-----------------|
| Terraform not found | Installation or PATH | `which terraform` |
| AWS credentials missing | IAM role or profile | `aws sts get-caller-identity` |
| AWS AccessDenied | IAM permissions | Inspect denied API action |
| Missing required argument | Missing module input | Check `variables.tf` |
| Unsupported argument | Incorrect module input | Compare module interface |
| Invalid AMI | Region or AMI mismatch | Check AMI availability |
| S3 AccessDenied | Bucket/object permissions | Check IAM and bucket policy |
| State lock error | Concurrent operation | Check active Terraform processes |
| Jenkins not starting | Java or service issue | `journalctl -u jenkins` |
| Jenkinsfile missing | Wrong branch/path | Check GitHub repository |
| GitHub checkout failed | Credentials or permissions | Verify SCM configuration |
| Saved plan stale | State changed | Recreate and review plan |
| Unexpected destroy | Configuration/state mismatch | Stop and investigate |
| Production approval missing | Jenkins permissions | Check approver and RBAC |
