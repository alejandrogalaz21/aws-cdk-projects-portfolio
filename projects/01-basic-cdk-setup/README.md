# Welcome to your CDK TypeScript project

This is a blank project for CDK development with TypeScript.

The `cdk.json` file tells the CDK Toolkit how to execute your app.

## Useful commands

* `npm run build`   compile typescript to js
* `npm run watch`   watch for changes and compile
* `npm run test`    perform the jest unit tests
* `npx cdk deploy`  deploy this stack to your default AWS account/region
* `npx cdk diff`    compare deployed stack with current state
* `npx cdk synth`   emits the synthesized CloudFormation template


Show the content of the template deployed by CDK (CloudFormation):
```bash
aws cloudformation get-template --stack-name BasicCdkSetupStack --region us-west-2
```

This command lists all CloudFormation stacks in your account and region, excluding deleted ones:
```bash
aws cloudformation list-stacks \
  --stack-status-filter CREATE_COMPLETE UPDATE_COMPLETE CREATE_IN_PROGRESS UPDATE_IN_PROGRESS \
    CREATE_FAILED UPDATE_FAILED ROLLBACK_IN_PROGRESS ROLLBACK_FAILED \
    UPDATE_ROLLBACK_FAILED UPDATE_ROLLBACK_IN_PROGRESS \
  --region us-west-2 \
  --output table
```

This command shows stacks that are in the process of being deleted or have been deleted:
```bash
aws cloudformation list-stacks \
  --stack-status-filter DELETE_IN_PROGRESS DELETE_FAILED DELETE_COMPLETE \
  --region us-west-2 \
  --output table
```


This command lists resources in the deployed stack:
```
aws cloudformation list-stack-resources --stack-name BasicCdkSetupStack --region us-west-2
```



🧹 Cleanup (Avoid Charges)

Always destroy stacks when you finish testing:

```bash
cdk destroy
```