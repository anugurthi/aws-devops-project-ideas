# Project 4: Docker on AWS (ECS Fargate)

**Goal:** Run a containerized application without managing servers.

## Architecture
User -> Application Load Balancer -> ECS Fargate (Containers)

## Steps

1.  **Dockerize the App**
    *   Write a `Dockerfile` for your application.
    *   Build the image: `docker build -t my-app .`

2.  **Push to ECR**
    *   Create an Elastic Container Registry (ECR) repository.
    *   Push your Docker image to ECR.

3.  **Create ECS Cluster**
    *   Create a Fargate cluster (serverless).

4.  **Define Task Definition**
    *   Tell ECS how to run your container (CPU, Memory, Image URL).

5.  **Run Service**
    *   Create a Service to keep your containers running.
    *   Attach a Load Balancer to distribute traffic.

## Key Concepts
*   **Docker:** Packages your app and everything it needs.
*   **ECR:** Stores your Docker images (like GitHub for code).
*   **ECS:** Orchestrates your containers (starts/stops them).
*   **Fargate:** Serverless compute engine for containers (no EC2 to manage).
