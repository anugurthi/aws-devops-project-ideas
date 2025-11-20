# Project 3: Automate Everything with Terraform

**Goal:** Use Infrastructure as Code (IaC) to build the same 3-tier app from Project 2, but automatically.

## Architecture
Same as Project 2, but defined in code files (`.tf`) instead of clicking in the AWS Console.

## Steps

1.  **Install Terraform**
    *   Download and install Terraform on your machine.

2.  **Initialize Project**
    *   Run `terraform init` in the `terraform/` directory.
    *   This downloads the AWS provider.

3.  **Review the Code**
    *   `vpc.tf`: Creates the network.
    *   `ec2.tf`: Creates the servers.
    *   `rds.tf`: Creates the database.
    *   `variables.tf`: Settings like region and instance type.

4.  **Plan and Apply**
    *   Run `terraform plan` to see what will be created.
    *   Run `terraform apply` to actually create it. Type `yes` to confirm.

5.  **Destroy**
    *   Run `terraform destroy` to delete everything when you're done.

## Key Concepts
*   **Infrastructure as Code (IaC):** Managing infrastructure like software.
*   **Declarative:** You say *what* you want (e.g., "I want 2 servers"), not *how* to do it.
*   **State:** Terraform keeps track of what it created in a `terraform.tfstate` file.
