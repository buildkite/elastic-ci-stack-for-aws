#!/bin/bash
set -euo pipefail

service_role_stack="$(buildkite-agent meta-data get service-role-stack-name --default '')"
if [ -n "${service_role_stack}" ]; then
  # A delete step can pass before its test stack exists, such as when a retry
  # launches it later. CloudFormation needs the role to delete that stack, so
  # leave both for cleanup.sh.
  live_test_stacks="$(aws cloudformation describe-stacks --output text \
    --query "Stacks[?starts_with(StackName, 'buildkite-aws-stack-test-') && ends_with(StackName, '-${BUILDKITE_BUILD_NUMBER}')].[StackName]")"
  if [ -n "${live_test_stacks}" ]; then
    echo "Keeping service-role stack $service_role_stack: test stacks still exist:"
    echo "$live_test_stacks"
    exit 0
  fi

  echo "--- Deleting service-role stack $service_role_stack"
  aws cloudformation delete-stack --stack-name "$service_role_stack"
  aws cloudformation wait stack-delete-complete --stack-name "$service_role_stack"
fi
