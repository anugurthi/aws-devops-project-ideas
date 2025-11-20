# Project 5: Kubernetes (EKS) with Terraform

**Goal:** Deploy a production-ready Kubernetes cluster using Infrastructure as Code.

## Architecture
Terraform -> EKS Cluster -> Worker Nodes

## Steps

1.  **Understand Modules**
    *   We use Terraform Modules to organize code (e.g., a module for VPC, a module for EKS).

2.  **Provision EKS**
    *   Run `terraform apply` to create the EKS cluster.
    *   This will create the Control Plane and Worker Nodes.

3.  **Configure kubectl**
    *   Update your kubeconfig: `aws eks update-kubeconfig --name my-cluster`

4.  **Deploy Apps**
    *   Use `kubectl apply -f deployment.yaml` to run apps on your new cluster.

## Key Concepts
*   **Kubernetes (K8s):** The standard for running containers at scale.
*   **EKS:** AWS managed Kubernetes service.
*   **Terraform Modules:** Reusable blocks of Terraform code.
