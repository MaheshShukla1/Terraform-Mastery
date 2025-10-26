# Terraform Interview Q&A

Each Q&A links to code examples. Explain why/how + gotchas.

## Q1: What is Terraform state? Why is it important?
A: State file (`terraform.tfstate`) tracks resource mappings. Important for updates/destroys. How: Terraform compares config vs state. Linked: See any `.tf` file after `apply`.

Gotcha: Never commit state to Git; use remote backend (see /advanced/remote_backend/). Edge case: State drift if manual AWS changes – fix with `terraform refresh`.

## Q2: Explain Terraform modules and benefits.
A: Modules are reusable directories with `.tf` files. Benefits: DRY code, scalability. How: Define inputs/outputs, call with `module`. Linked: /modules/vpc/.

Gotcha: Version modules with `source = "git::https://..."`. Edge case: Cyclic dependencies – avoid by layering.

## Q3: How does remote backend work? Why use it?
A: Stores state in S3, locks with DynamoDB. Why: Team collaboration, no local state loss. How: Configure in `backend.tf`. Linked: /advanced/remote_backend/.

Gotcha: Bucket must exist first. Edge case: Lock conflicts in CI/CD – use partial locks.

## Q4: What are Terraform variables? Types?
A: Inputs for customization (e.g., `var.region`). Types: string, number, bool, list, map. Linked: /basics/variables.tf.

Gotcha: Sensitive vars leak in state – use `sensitive = true`. Edge case: Override with `-var` or `.tfvars`.

## Q5: Explain security groups in Terraform.
A: Resources for inbound/outbound rules. How: Define ingress/egress. Linked: /networking/security_groups.tf.

Gotcha: Default deny-all; over-permissive rules = security risk. Edge case: Dynamic ports – use variables.