# 🧩 Modules Folder: Reusable IaC Components

Modules promote DRY (Don't Repeat Yourself) in **Terraform**. Theory: Inputs/outputs make code modular.

## Purpose
Build/test reusable modules for VPC, EC2, IAM.

## Practice Steps
1. In a module dir (e.g., vpc/), run `terraform init`.
2. Call modules from root `main.tf` (examples in projects).
3. Pass variables, capture outputs.

SEO: Terraform Modules Best Practices, Reusable AWS Infrastructure.