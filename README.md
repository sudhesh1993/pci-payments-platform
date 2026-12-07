# PCI DSS-aligned payments platform on AWS (personal project)

A reference cloud platform for a fictional card-payments company, built to show how a
bank or fintech would run payment workloads on AWS: private Kubernetes, encryption
everywhere, compliance guardrails, audit logging and disaster recovery.

> No real card data is ever stored. Built in `ap-south-1` (Mumbai); designed so the region
> is one variable, with `me-central-1` (UAE) as the target for UAE data residency.

## Progress

- [x] Account baseline: root MFA, IAM Identity Center with MFA enforced, budget alerts, CloudTrail
- [ ] Remote state: encrypted, versioned S3 with native locking and TLS-only access
- [ ] Network: three-tier VPC, isolated data tier, locked default SG, encrypted flow logs (12-month retention)
- [ ] Private EKS cluster
- [ ] Secrets and encryption (KMS, Secrets Manager)
- [ ] Compliance guardrails (AWS Config PCI DSS conformance pack, Kyverno policies)
- [ ] CI/CD with approval gates
- [ ] Multi-region disaster recovery

## Network design

| Tier | Subnets | Purpose | Internet access |
| --- | --- | --- | --- |
| Public | 3 x /24 | Load balancers, NAT gateways only | Inbound via load balancer only; no public IPs on instances |
| Private | 3 x /20 | EKS nodes and pods | Outbound only, through NAT |
| Data | 3 x /24 | Databases, cardholder data zone | None |

## PCI DSS mapping (so far)

| Control | Requirement |
| --- | --- |
| Root MFA, Identity Center MFA, short sessions | Req. 7 and 8: restrict and authenticate access |
| Isolated data subnets, locked default security group | Req. 1: network security controls |
| TLS-only state bucket, KMS encryption | Req. 3 and 4: protect stored and transmitted data |
| CloudTrail, VPC flow logs kept 12 months, KMS key rotation | Req. 10: log and monitor all access |

## Usage

```bash
# one time
cd bootstrap && terraform init && terraform apply

# the platform
cd envs/dev
cp backend.hcl.example backend.hcl   # put in the bucket name from the bootstrap output
terraform init -backend-config=backend.hcl
terraform plan -out tfplan
terraform apply tfplan
```
