# Project 8: Security Best Practices

**Goal:** Lock down your AWS account and infrastructure.

## Architecture
IAM Users/Roles -> Policies -> Resources (S3, EC2, etc.)

## Steps

1.  **IAM (Identity & Access Management)**
    *   Never use the Root user.
    *   Create individual users with MFA (Multi-Factor Authentication).
    *   Use Roles for services (e.g., EC2 accessing S3), not hardcoded keys.

2.  **Network Security**
    *   Use Security Groups (Firewalls) to only allow necessary ports (e.g., only port 80/443 for web).
    *   Keep databases in private subnets.

3.  **Secrets Management**
    *   Don't put passwords in code!
    *   Use AWS Secrets Manager to store database passwords and API keys.

## Key Concepts
*   **Least Privilege:** Give users/services only the permissions they strictly need.
*   **Shared Responsibility Model:** AWS secures the cloud; you secure what you put in the cloud.
