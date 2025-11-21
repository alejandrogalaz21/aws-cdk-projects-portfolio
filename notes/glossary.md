## 📘 AWS CDK & Cloud Glossary

### CloudFormation

AWS CloudFormation is a service that automates the provisioning of AWS resources using declarative templates (JSON or YAML).
It manages the entire lifecycle of your infrastructure — creation, update, and deletion.

CDK internally converts your TypeScript/Python code into a CloudFormation template and deploys it through CloudFormation.

---

### AWS CDK (Cloud Development Kit)

An open-source framework that lets you define cloud infrastructure using familiar programming languages such as TypeScript, Python, Java, or Go.
CDK synthesizes your code into a CloudFormation template, then delegates deployment to CloudFormation.

---

CDK Toolkit

A special CloudFormation stack created by running:
```bash
cdk bootstrap
```
It sets up the environment required for CDK deployments. The toolkit typically creates:

* An S3 bucket for storing assets (packaged Lambda code, templates, static files, etc.)

* An IAM role that CloudFormation uses during deployments

* Additional resources such as ECR repositories (depending on CDK usage)

This stack is safe to delete if you no longer deploy with CDK.

---

### Init a CDK App
To create a new CDK application, use the following command:

```bash
cdk init app --language=<language>
```
example typescript:

```bash
cdk init app --language=typescript
```

### S3 Asset Bucket

Created automatically by cdk bootstrap, this bucket stores:

Synthesized CloudFormation templates (if too large)

Lambda function bundles

Web assets

Docker image layers (in some configurations)

Its naming pattern usually follows:

```bash
cdk-hnb659fds-assets-<account>-<region>
```
Where `<account>` is your AWS account ID and `<region>` is the AWS region (e.g., us-west-2).	

---

### Stack

A collection of AWS resources managed by CloudFormation.
When you deploy a CDK app, each Stack is translated into a CloudFormation stack.

Stacks allow:

Versioned changes

Controlled deployments

Repeatability (infrastructure as code)