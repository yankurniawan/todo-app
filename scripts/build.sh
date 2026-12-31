#!/bin/bash
# Builds the image and pushes it. Usage: bash scripts/build.sh TAG
set -e

REPOSITORY=$(aws cloudformation describe-stacks \
  --stack-name todo-registry \
  --query "Stacks[0].Outputs[?OutputKey=='RepositoryUri'].OutputValue" \
  --output text)

aws ecr get-login-password | docker login \
  --username AWS --password-stdin "${REPOSITORY%%/*}"

# A tag can't be pushed twice. If the job runs again, the image is there already.
if docker manifest inspect "$REPOSITORY:$1" > /dev/null 2>&1; then
  echo "The image $1 is already in the repository."
  exit
fi

docker build --platform linux/amd64 -t "$REPOSITORY:$1" app
docker push "$REPOSITORY:$1"
