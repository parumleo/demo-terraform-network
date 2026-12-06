# demo Terraform network diagnosis – starter repository

This is a deliberately unfinished **training fixture**, not a production deployment.
The app and worker EC2 instances are deployed in an account's **default VPC** by
`scripts/prepare_baseline.sh`. The script then restores the pending networking
configuration that the engineer must investigate on camera.

## Requirements
- Terraform >= 1.5, AWS CLI configured, suitable AWS permissions.
- AWS account/region with default VPC and internet-routed default subnet.
- Working Session Manager support (EC2 instance role is provisioned; agent/registration
  can take time); Session Manager plugin if using AWS CLI locally.
- No existing local state in this fresh starter folder.
- AWS resources cost money. Run only in a disposable AWS account.

## Setup BEFORE recording
```bash
chmod +x scripts/*.sh
./scripts/prepare_baseline.sh
terraform output
terraform plan
```
The first `terraform apply` provisions real resources; confirmation is required.
After provisioning, `security-groups.tf` is reset to the pending, un-deployed network
configuration. A `terraform plan` against the real state should show a dependency
error. Verify the actual error before recording.

Check SSM readiness:
```bash
aws ssm describe-instance-information --region "$(terraform output -raw region)"
```

## During recording
Open Terraform files in Zed and use `narration.md` (provided separately).
The client requirements are in `requirements.md`.
Run the app-to-worker test from the **app EC2**:
```bash
./scripts/probe.sh
# Within the Session Manager shell:
# curl -i --connect-timeout 3 --max-time 8 http://WORKER_PRIVATE_IP:9090/health
```

## Cleaning up
Restore a valid final network configuration in `security-groups.tf`, then use
`terraform destroy` after the exercise. Temporarily remove `prevent_destroy`
ONLY after confirming this is the disposable lab, if teardown requires it.
Never run `destroy` on a shared or production workspace.

## Limits
- No AWS infrastructure has been deployed by the author of this ZIP.
- The output of `terraform plan` and EC2 connectivity **must be verified in your
  account**; AWS or provider-version differences may affect exact diagnostics.
- The standalone-rule approach requires checking provider rule ownership; mixing
  inline and standalone rules in the same SG is unsupported.
- AWS security groups can be stateful; do not add return-direction ingress solely
  for response packets.
