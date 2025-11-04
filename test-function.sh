#!/bin/bash

# Usage: ./call-on-request-method.sh <USER_ID>
if [ -z "$1" ] || [ -z "$2" ]; then
  echo "Usage: $0 <PROJECT_ID> <USER_ID>"
  exit 1
fi

echo "Verifying with gcloud that you have the serviceAccountTokenCreator role..."
gcloud projects get-iam-policy "$1" --flatten="bindings[].members" --format="table(bindings.role)" \
  --filter="bindings.members:user:$(gcloud config get-value account)" | grep roles/iam.serviceAccountTokenCreator

if [ $? -ne 0 ]; then
  echo "You do not have the serviceAccountTokenCreator role. Please assign it and try again."
  exit 1
fi

echo
echo "Calling the createToken function..."

PROJECT_ID="$1"
USER_ID="$2"
FUNCTION_URL="http://localhost:5001/$PROJECT_ID/us-central1/createToken"

curl -X POST "$FUNCTION_URL" \
  -H "Content-Type: application/json" \
  -d "{\"uid\": \"$USER_ID\"}"
echo
