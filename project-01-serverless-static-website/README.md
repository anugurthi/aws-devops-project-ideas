# Project 1: Serverless Static Website

**Goal:** Host a website globally using AWS S3 and CloudFront.

## Architecture
User -> CloudFront (CDN) -> S3 Bucket (Website Files)

## Steps

1.  **Create an S3 Bucket**
    *   Go to S3 Console -> Create Bucket.
    *   Name: `your-unique-bucket-name`.
    *   Uncheck "Block all public access" (since it's a public website).
    *   Enable "Static website hosting" in Properties.

2.  **Upload Files**
    *   Upload your `index.html` and other files to the bucket.

3.  **Create CloudFront Distribution**
    *   Go to CloudFront Console -> Create Distribution.
    *   Origin domain: Select your S3 bucket.
    *   Viewer protocol policy: Redirect HTTP to HTTPS.

4.  **Test**
    *   Visit the CloudFront Domain Name (e.g., `d1234.cloudfront.net`).

## Key Concepts
*   **S3:** Stores your files cheaply.
*   **CloudFront:** Makes your site load fast everywhere.
*   **Serverless:** No servers to manage!
