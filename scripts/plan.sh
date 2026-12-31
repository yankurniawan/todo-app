#!/bin/bash
# Makes a change set for dev, prints it and deletes it again.
set -eo pipefail

aws cloudformation deploy \
  --template-file infra/app.yaml \
  --stack-name todo-app-dev \
  --capabilities CAPABILITY_IAM \
  --no-execute-changeset \
  --no-fail-on-empty-changeset | tee plan.txt

if grep -q "No changes to deploy" plan.txt; then
  exit
fi

CHANGES=$(grep -o 'arn:aws:cloudformation:[^ ]*' plan.txt) || {
  echo "Can't find the change set in the output of deploy."
  exit 1
}

echo "Action, resource, replacement:"
aws cloudformation describe-change-set \
  --stack-name todo-app-dev --change-set-name "$CHANGES" \
  --query "Changes[].ResourceChange.[Action,LogicalResourceId,Replacement]" \
  --output text
aws cloudformation delete-change-set \
  --stack-name todo-app-dev --change-set-name "$CHANGES"
