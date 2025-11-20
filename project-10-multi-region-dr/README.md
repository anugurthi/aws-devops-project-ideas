# Project 10: Multi-Region Disaster Recovery

**Goal:** Ensure your app survives even if an entire AWS Region (e.g., us-east-1) goes down.

## Architecture
Route 53 (DNS) -> Primary Region (Active) / Secondary Region (Standby)

## Steps

1.  **Replicate Data**
    *   Enable Cross-Region Replication for S3 buckets.
    *   Enable Global Database or Read Replicas for RDS in a different region.

2.  **Deploy Infrastructure**
    *   Use Terraform to deploy your app stack to a second region (e.g., us-west-2).

3.  **Configure DNS Failover**
    *   Use Route 53 Health Checks.
    *   If Primary Region fails health check, Route 53 automatically sends traffic to Secondary Region.

## Key Concepts
*   **RTO (Recovery Time Objective):** How fast can you get back up?
*   **RPO (Recovery Point Objective):** How much data can you afford to lose?
*   **Active-Passive:** One region works, the other waits.
*   **Active-Active:** Both regions work at the same time (harder to build).
