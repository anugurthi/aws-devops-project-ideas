# Project 6: GitOps with ArgoCD

**Goal:** Automate Kubernetes deployments using Git as the single source of truth.

## Architecture
Git (GitHub) -> ArgoCD (Controller) -> EKS Cluster

## Steps

1.  **Install ArgoCD**
    *   Install ArgoCD in your EKS cluster using `kubectl`.
    *   Access the ArgoCD UI.

2.  **Create a Git Repo**
    *   Put your Kubernetes YAML files (Deployment, Service) in a Git repository.

3.  **Connect ArgoCD**
    *   Tell ArgoCD to watch your Git repository.
    *   ArgoCD will detect the YAML files and deploy them to your cluster.

4.  **Make a Change**
    *   Change the replica count in your Git repo and commit.
    *   Watch ArgoCD automatically update the cluster to match.

## Key Concepts
*   **GitOps:** Operations by Pull Request. Git is the source of truth.
*   **ArgoCD:** A tool that ensures your cluster matches what's in Git.
*   **Self-Healing:** If someone manually deletes a pod, ArgoCD brings it back to match Git.
