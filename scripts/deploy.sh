#!/bin/bash
# Deploys the application. Usage: bash scripts/deploy.sh ENVIRONMENT TAG
set -e

aws cloudformation deploy \
  --template-file infra/app.yaml \
  --stack-name "todo-app-$1" \
  --role-arn "$CLOUDFORMATION_ROLE" \
  --capabilities CAPABILITY_IAM \
  --parameter-overrides \
    Environment="$1" ImageTag="$2" AlertEmail="$ALERT_EMAIL"
