# 🛠️ Terraform Complete Theory Guide for Beginners (Save in Obsidian)

---

## 🌟 What is Terraform?

Terraform is an **Infrastructure as Code (IaC)** tool that lets you **define, provision, and manage cloud resources** through human-readable configuration files instead of manual clicks.  
It supports multiple cloud providers (AWS, Azure, GCP, etc.) and automates creation, update, and deletion of infrastructure.

---

## 🧩 Core Concepts

### 1️⃣ Provider

- Defines **which cloud or service Terraform talks to**.
    
- Example: AWS provider connects Terraform to AWS cloud.
    
- **Code example:**
  
```json
provider "aws" {   region = "us-east-1" }
```
    

### 2️⃣ Resource

- Represents **a piece of infrastructure** to create or manage.
    
- Examples: EC2 instance, S3 bucket, IAM user.
    
- **Code example:**
    
    ```json
resource "aws_instance" "example" {   ami           = "ami-0c02fb55956c7d316"   instance_type = "t2.micro" }
	```
    

### 3️⃣ State File (`terraform.tfstate`)

- Terraform’s **local database** of current infrastructure state.
    
- Keeps track of what’s deployed and maps resources to real-world IDs.
    
- Must be kept safe and ideally version-controlled remotely in teams.
    

### 4️⃣ Variables

- Allow your code to be **dynamic and reusable** by accepting inputs.
    
- Declared separately, used inside resources with `var.<name>`.
    
- **Example:**
    
    hcl
    
    CopyEdit
    
    `variable "instance_type" {   type    = string   default = "t2.micro" } resource "aws_instance" "example" {   instance_type = var.instance_type }`
    

### 5️⃣ Outputs

- **Show important information** after `terraform apply`.
    
- Useful to get IP addresses, ARNs, URLs of created resources.
    
- **Example:**
    
    hcl
    
    CopyEdit
    
    `output "instance_ip" {   value = aws_instance.example.public_ip }`
    

### 6️⃣ Modules

- Encapsulated, reusable Terraform configurations.
    
- Helps organize big projects and reuse code.
    
- You can create your own or use public modules.
    
- **Example:**
    
    hcl
    
    CopyEdit
    
    `module "vpc" {   source = "terraform-aws-modules/vpc/aws"   version = "3.0.0"   # module variables here }`
    

---

## 🛠️ Terraform Files Structure

|Filename|Purpose|Notes|
|---|---|---|
|`main.tf`|Main configuration file with resources|Core infra definitions|
|`variables.tf`|Declares variables|Helps keep config reusable|
|`outputs.tf`|Declares output values|Outputs resource info|
|`terraform.tfstate`|Stores infra state (auto-generated)|Don’t edit manually!|
|`terraform.tfvars`|Variable values (optional)|Override default variable values|

---

## ⚙️ Terraform Workflow Explained

1. **Write** infrastructure code in `.tf` files.
    
2. Run `terraform init`
    
    - Initializes working directory.
        
    - Downloads provider plugins (e.g., AWS).
        
3. Run `terraform plan`
    
    - Shows what changes Terraform will make (create/update/delete).
        
    - Review carefully before applying.
        
4. Run `terraform apply`
    
    - Actually provisions infrastructure.
        
    - Confirm before execution or use `-auto-approve`.
        
5. Run `terraform destroy`
    
    - Deletes all resources created by your config.
        
    - Use carefully to clean up infra.
        

---

## 🔍 Deep Dive: Important Terraform Commands

|Command|Purpose|
|---|---|
|`terraform init`|Initialize Terraform (plugins, backend)|
|`terraform plan`|Preview infra changes|
|`terraform apply`|Apply changes to cloud|
|`terraform destroy`|Remove all infra created|
|`terraform fmt`|Format code files to standard style|
|`terraform validate`|Check syntax and correctness|
|`terraform show`|Show current state or plan|
|`terraform output`|Show output variables|
