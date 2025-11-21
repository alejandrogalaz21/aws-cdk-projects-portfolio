🛠️ AWS CDK Setup Guide (TypeScript) — Region: us-west-2

This guide explains how to install and configure all required tools to start building AWS CDK projects in TypeScript, using the AWS region us-west-2 (Oregon).

✅ 1. Install Required Tools
Node.js (LTS 18+ or 20+)

Check your version:
```bash
node -v
```
If not installed, download and install from: https://nodejs.org/

AWS CLI

Check:
```bash
aws --version
```
If not installed, download and install from: https://aws.amazon.com/cli/

AWS CDK CLI

Install globally:
```bash
npm install -g aws-cdk
```
Check:
```bash
cdk --version
```
----

VSCode Extensions (Recommended)

ESLint

Prettier

AWS Toolkit (optional but useful)

---
✅ 2. Configure AWS CLI Credentials

Run:
```bash
aws configure
```
Enter your AWS Access Key ID, Secret Access Key, default region (us-west-2), and output format (json).

```bash
AWS Access Key ID: your-key
AWS Secret Access Key: your-secret
Default region name: us-west-2
Default output format: json
```

---
✅ 3. Verify Your AWS Account

Make sure AWS CLI can authenticate:
```bash
aws sts get-caller-identity
```
Expected output includes:

* Your AWS Account ID
* ARN
* User/Role

If this works → you're successfully connected.

---
✅ 4. Bootstrap Your AWS Environment for CDK

CDK needs to prepare your account with roles, buckets, and deployment resources.

Use this command:
```bash
cdk bootstrap aws://YOUR_ACCOUNT_ID/us-west-2
```
Replace `YOUR_ACCOUNT_ID` with your actual AWS account ID.	

🧠 5. Simple Analogy (Non-Technical Explanation)

Setting up CDK is like preparing a kitchen before cooking.

* Node.js = the stove — without it, nothing can “cook.”

* AWS CLI = your access badge — it lets you into the supermarket (AWS).

* AWS CDK = your cookware — pots and pans to build cloud architectures.
* CDK Bootstrap = stocking your pantry — it prepares storage and tools CDK needs to deploy recipes (infrastructure).

Once everything is installed and the pantry is ready, you can start cooking real AWS architectures.