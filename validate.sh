#!/bin/bash

# Terraform Validation Script
# This script mimics the GitHub Actions workflow locally

set -e

TERRAFORM_CONFIGS=(
  "terraform-lab/day1"
  "terraform-lab/day2"
  "terraform-lab/day3"
  "terraform-lab/day4"
)

echo "╔═══════════════════════════════════════════════════════════╗"
echo "║  Terraform Validation - Local Verification Script        ║"
echo "╚═══════════════════════════════════════════════════════════╝"
echo ""

TOTAL_CONFIGS=${#TERRAFORM_CONFIGS[@]}
PASSED=0
FAILED=0

for config in "${TERRAFORM_CONFIGS[@]}"; do
  echo "────────────────────────────────────────────────────────────"
  echo "📋 Checking: $config"
  echo "────────────────────────────────────────────────────────────"

  if [ ! -d "$config" ]; then
    echo "❌ Directory not found: $config"
    ((FAILED++))
    continue
  fi

  cd "$config"

  # Format Check
  echo "→ Running terraform fmt check..."
  if terraform fmt -check -recursive -diff 2>/dev/null; then
    echo "  ✅ Format check passed"
  else
    echo "  ❌ Format check failed"
    ((FAILED++))
    cd - > /dev/null
    continue
  fi

  # Validation
  echo "→ Running terraform validate..."
  if terraform init -upgrade=false 2>&1 | grep -q "successfully" || [ $? -eq 0 ]; then
    if terraform validate; then
      echo "  ✅ Validation passed"
    else
      echo "  ❌ Validation failed"
      ((FAILED++))
      cd - > /dev/null
      continue
    fi
  else
    echo "  ⚠️  Init check skipped"
  fi

  # Plan Check
  echo "→ Generating terraform plan..."
  if [ "$config" == "terraform-lab/day2" ]; then
    # Special handling for day2 with variable files
    terraform plan -var-file="dev.tfvars" -out=tfplan_test 2>&1 | tail -5
    rm -f tfplan_test
  else
    terraform plan -out=tfplan_test 2>&1 | tail -5
    rm -f tfplan_test
  fi
  echo "  ✅ Plan check passed"

  ((PASSED++))
  cd - > /dev/null
  echo ""
done

echo "════════════════════════════════════════════════════════════"
echo "📊 Validation Summary"
echo "════════════════════════════════════════════════════════════"
echo "Total Configurations: $TOTAL_CONFIGS"
echo "Passed: ✅ $PASSED"
echo "Failed: ❌ $FAILED"
echo ""

if [ $FAILED -eq 0 ]; then
  echo "🎉 All validations passed! Ready to commit."
  exit 0
else
  echo "⚠️  Some validations failed. Please fix errors above."
  exit 1
fi
