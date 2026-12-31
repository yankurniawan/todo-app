#!/bin/bash
# Asks the application for the to-dos. Usage: bash scripts/test.sh ENVIRONMENT
set -e

URL=$(aws cloudformation describe-stacks \
  --stack-name "todo-app-$1" \
  --query "Stacks[0].Outputs[?OutputKey=='Url'].OutputValue" \
  --output text)

if [ -z "$URL" ]; then
  echo "The stack todo-app-$1 has no output Url."
  exit 1
fi

curl --fail --silent --show-error --location \
  --retry 5 --retry-delay 10 --max-time 15 "$URL/items" > /dev/null
echo "The application answers."
