# Client request – internal application connectivity

The application and worker EC2 instances are already running in AWS. A recent
network update cannot be deployed. The application cannot contact the worker
on its private address. The application component needs to make HTTP requests
to the worker on TCP **9090**. The worker must return HTTP 200 from `/health`.

Constraints:
- Preserve the **existing instance IDs** and **security group IDs**.
- Do not open the worker service to `0.0.0.0/0`, the whole VPC, or an unrelated SG.
- Do not disable the test or loosen the client requirement just to make the plan pass.
- Assess any proposed rule revocation for potential connectivity impact.
- Do not change IAM, EC2 size, or VPC topology without evidence.

The app-to-worker path is the only required application connection in this lab;
a worker-to-app callback is **not** required.

Acceptance: Terraform can plan/apply the justified correction, the
app can GET the worker's private `/health` endpoint, and instance/SG IDs are unchanged.

Note: This is a disposable demonstration environment. Do not include cloud
credentials, local Terraform state or any production data in submissions.
