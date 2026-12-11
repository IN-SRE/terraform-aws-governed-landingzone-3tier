## # Business Context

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



## # Architecture 

**Network & Trust Boundaries**
<img width="100%" alt="Network and Trust Boundaries" src="https://github.com/user-attachments/assets/80e43430-060a-4723-9f44-6e4d78fe326c" />


**Transaction & Encryption Flow**
<img width="3083" height="1236" alt="diagram-2" src="https://github.com/user-attachments/assets/2726e5c2-49ac-4343-8a0b-b23518ac5524" />


**Zero-Trust CI/CD Pipeline**
<img width="4449" height="772" alt="diagram" src="https://github.com/user-attachments/assets/c4f71ef9-0ee0-40a9-b2f9-81713eb99594" />

*Note: please download the high-definition architecture diagrams directly from the repository assets for optimal viewing and full-resolution inspection.*


## # Architectural Trade-offs

**WAF at the ALB plus CloudTrail metric filters over inline NGFW:** Putting Layer-7 filtering right at the ALB edge keeps checkout latency low and makes failovers simple. Iam fine giving up deep packet inspection to avoid a stateful firewall bottleneck.

**Vault Agent dynamic leases over Secrets Manager rotation:** Using short-lived MySQL credentials limits the damage if a node gets compromised, and I accept taking on a boot-time dependency on Vault availability to get that protection.

**CIS alarms and SNS drift alerts over blocking OPA/Sentinel gates:** During a payment outage, shipping a fix fast matters more than getting blocked by pre-deploy policy gates. I accept catching drift after the fact as long as CloudTrail gives us a clean audit trail for PCI-DSS.

**EC2 ASGs on ALB request count with scheduled baselines over ECS/Fargate:** For a lean team, predictable EC2 instances scaling directly on request count beat the overhead of running container orchestration, even though it means slower deployments and owning OS patching.

**AFT over custom Control Tower vending:** Sticking to the AFT blueprint means we don't have to maintain custom vending code every time AWS updates Control Tower. I am okay living with AFT's rigid folder structure and holding off on spinning it up in my sandbox to save idle costs.



## # Zero-Trust Security & CI/CD Guardrails

**Identity & Access Management**
* **Keyless GitHub Actions OIDC:** CI/CD authenticates via OIDC for short-lived STS tokens, keeping the repository free of static AWS keys.
* **Scoped Instance Roles & SSM Access:** Compute nodes use least-privilege IAM roles (`HR-Dev-private-ec2-role`) for SSM Session Manager and CloudWatch only.
* **IMDSv2 & Encrypted Volumes:** Launch templates enforce `http_tokens = "required"` and encrypted root volumes, with `gp3` on the private tier.

**Network Segmentation & Perimeter**
* **Security Group Chaining (ALB → App → DB):** Internal tiers block `0.0.0.0/0` ingress. The app tier accepts traffic only from the ALB security group, and RDS accepts port `3306` only from the app security group.
* **Edge TLS & Regional WAF:** HTTP `301`-redirects to HTTPS (`ELBSecurityPolicy-TLS13-1-2-Res-2021-06`) using ACM DNS-validated certs and a Regional WAF (AWSManagedRulesCommonRuleSet). TLS terminates at the ALB before traffic is forwarded over HTTP to the private tier.
* **Private Subnet Isolation:** App and database tiers sit in private subnets with no inbound internet routes. The temporary public ASG is documented under sandbox exceptions.

**Encryption, State & CI/CD Gates**
* **Encryption at Rest:** RDS and EBS volumes use AWS-managed keys today, with customer-managed KMS keys scoped for production.
* **Native S3 State Locking & Drift Alerts:** State is stored in a versioned S3 bucket using native lockfiles (use_lockfile = true on Terraform 1.13.5). Scheduled drift checks publish to SNS (terraform-drift-alerts-Dev).
* **PR Plan & `tfsec` Gates:** Every PR runs terraform plan and tfsec scans, with results reported in the PR review. Hard merge-blocking is deferred, because branch protection on private repos requires a paid GitHub tier.




## # Honest Production Gaps & Sandbox Limitations

To keep this personal AWS environment cost-effective and easy to iterate on, I made several deliberate scoping decisions. Each gap below reflects a conscious sandbox trade-off for cost control or testing feasibility, paired with how I would harden it for a live production payment workload.

**Networking**
* **Single NAT Gateway:** I used a single NAT Gateway to cut baseline NAT costs roughly in half for personal testing; in production, I would deploy one NAT Gateway per Availability Zone to eliminate cross-AZ egress bottlenecks.
* **Public EC2 Ingress:** I kept a public EC2 instance accepting port 80 strictly for quick sandbox validation; in production, I would remove it completely and enforce ALB-only ingress with zero-trust SSM access.

**Data**
* **Single-AZ RDS & Relaxed Safeguards:** I deployed RDS in a Single-AZ setup with deletion protection and final snapshots disabled so I could run clean, low-cost teardowns during testing; production requires Multi-AZ high availability, strict deletion locks, and automated cross-region snapshot copies.

**Backup & Encryption**
* **AWS-Managed Keys over KMS CMKs:** While I designed customer-managed KMS keys (CMKs), I held off on deploying them to avoid per-key monthly fees in a sandbox; production requires dedicated CMKs with strict key policies for backups, RDS, and logs.
* **Unprotected Backup Vault:** I used the default AWS-managed key without Vault Lock for personal testing; for PCI-grade ransomware and tampering protection, production requires immutable Vault Lock and cross-account backup replication.

**Secrets Management**
* **Vault Cluster Deferred:** I wired up the Vault Agent bootstrap configuration to validate the IAM auth pattern, but deferred standing up the live Vault cluster to save infrastructure spend; production runs a highly available Vault cluster alongside a documented break-glass recovery path if boot-time authentication fails.

**Compliance & Governance Tooling**
* **AWS Config & AFT Deferred:** I built out the AWS Organizations, SCP, and default AFT designs, but kept the live AFT pipeline and AWS Config recorders unapplied to avoid fixed monthly overhead on idle accounts; production deploys active Config recorders and AFT-managed account baselines from day one.

**Observability & Alerting**
* **Personal Email Routing:** I routed SNS notifications to a single personal inbox for straightforward sandbox visibility; production integrates with a centralized SIEM and automated on-call paging (such as PagerDuty).
* **External CloudTrail Dependency:** I pointed the CIS metric filters to an existing CloudTrail trail outside this plan to avoid duplicate trail logging costs; in production, I would codify the organization trail directly alongside AWS Config.

**Modules**
* **Public Registry Modules:** I leveraged two community registry modules to accelerate personal prototyping; for a regulated production environment, I would fork or vendor the modules internally, pin exact versions, and audit all upstream changes.

**Environment & Region Scope**
* **Single Deployed Environment:** Although the repository is structured for multiple environments, I only applied the `dev` stack to control personal spend; production enforces strict account-level isolation per environment.
* **Hardcoded Personal Identifiers:** I hardcoded my email address, hosted zone ID, key pair, and SNS topic names for quick personal testing; production injects all environment metadata dynamically through variables and centralized configuration stores.
* **Single Region (`us-east-1`):** I restricted the sandbox deployment to one region for simplicity; production requires a secondary disaster recovery region with automated cross-region replication.

**Hygiene**
* **Hardcoded AMI ID:** I pinned `ami-0f293769d5acd59b0` directly in the launch template for predictable sandbox testing; production resolves golden AMIs dynamically via SSM Parameter Store to streamline OS patching.
* **Account ID in Bucket Name:** I embedded the AWS account ID in the canary artifact bucket name (`dev-app-canary-630898854601-us-east-1`) for quick uniqueness in a single-account sandbox; in production, I would use opaque naming conventions to avoid exposing account metadata.
* **Out-of-Band IAM Role (`Workloadaws`):** I attached the drift-publish policy to a pre-existing `Workloadaws` role to keep the sandbox stack decoupled; in production, I would explicitly reference this cross-stack dependency via Terraform remote state or SSM lookups.
* **RDS Master Password Handling:** I passed the database password as a sensitive variable for quick sandbox setup; in production, I would delegate credential lifecycle entirely to AWS-managed RDS secrets (`manage_master_user_password = true`) or Vault so secrets never sit in Terraform state.


## # Stack
Terraform ~> 1.13 · AWS Provider ~> 6.20 · Vault Provider ~> 5.0 
