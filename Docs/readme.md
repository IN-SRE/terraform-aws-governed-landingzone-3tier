## Business Context

Built for a global bank running payment workloads on AWS, where regulators demand evidence, security demands isolation, and delivery teams still need to ship fast. This platform delivers all three through code: reduced blast radius, least privilege and a full audit trail on every change.

| Risk | Control | Component |
|---|---|---|
| Dev mistake reaches prod (large blast radius) | Reduced blast radius: separate accounts, state and keys per environment | Organizations, AFT, per-env state and KMS |
| Teams weaken guardrails | Preventive policies no team can override | SCPs at OU level |
| Over-privileged access | Least privilege, no static credentials | OIDC roles, cross-account assume-role |
| Leaked or stale secrets | Central secrets management, rotation | Vault, Secrets Manager |
| Payment data exposure | Network segmentation, encryption | VPC per env, endpoints, KMS |
| Audit and GDPR evidence | Immutable logs, policy-as-code, eu-central-1 only | CloudTrail, Config, OPA |
| Manual change and drift | Git as the only change path, drift detection | PR gates, daily drift run |
| Outage or data loss | Defined recovery targets (RTO 1h, RPO 15 min) | AWS Backup, Terraform rebuild |



## Architecture 



















Blast Radius Isolation: Visual diagram clearly marking trust boundaries (Public ALB subnets vs. Private App ASG & Isolated RDS subnets across Multi-AZ), eu-central-1 residency, separate dev/prod state isolation, and zero-downtime ASG rolling updates.

• 3. Architectural Trade-offs (Engineering Judgment): 3–4 blunt bullets explaining why you chose each design over alternatives (e.g., EC2/ASG over EKS to avoid control-plane cost/overhead, single NAT Gateway for sandbox FinOps vs. Multi-AZ NAT in prod, SSM Session Manager over bastion hosts).
• 4. Zero-Trust Security & CI/CD Guardrails: Keyless GitHub Actions OIDC authentication (no static AWS keys), Security Group chaining (ALB → App → DB with no 0.0.0.0/0 internal rules), KMS/Secrets Manager encryption, S3 remote state locking, and automated PR plan + tfsec gates.
• 5. Honest Production Gaps & Limitations: Explicitly stating what was scoped out to control personal AWS sandbox costs (e.g., no AWS WAF, single NAT Gateway egress, no Route53/ACM custom domain, basic CloudWatch metrics instead of centralized alerting) and what would be added for enterprise production.












**Stack:** Terraform ~> 1.13 · AWS Provider ~> 6.20 · Vault Provider ~> 5.0 
