#!/bin/bash
set -e

echo "Destroying all CDK stacks..."
cdk destroy --all --force

echo "Deleting CloudFormation stacks left behind..."
aws cloudformation delete-stack --stack-name CDKToolkit --region us-west-2

echo "Cleaning up unused S3 buckets..."
aws s3 ls | awk '{print $3}' | while read bucket; do
    echo "Checking bucket: $bucket"
done

echo "Cleanup complete!"
