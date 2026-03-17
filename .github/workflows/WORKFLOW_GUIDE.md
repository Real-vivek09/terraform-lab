# CI/CD Workflow Configuration Guide

## GitHub Actions Workflow: Terraform Validation

**File Location**: `.github/workflows/terraform-check.yml`

### Workflow Overview

This workflow automates Terraform validation and planning on every push and pull request. It ensures code quality and infrastructure correctness before changes are applied.

## 🔄 Workflow Triggers

The workflow runs automatically when:

1. **Code is pushed to**:
   - `main` branch
   - `master` branch

2. **Changes include**:
   - Any files in `terraform-lab/` directory
   - The workflow file itself (`.github/workflows/terraform-check.yml`)

3. **Pull requests** against `main` or `master`

### Trigger Configuration

```yaml
on:
  push:
    branches:
      - main
      - master
    paths:
      - 'terraform-lab/**'
      - '.github/workflows/terraform-check.yml'
  pull_request:
    branches:
      - main
      - master
    paths:
      - 'terraform-lab/**'
```

## 📋 Workflow Jobs

### Job: `terraform`

**Runs on**: `ubuntu-latest`

**Strategy**: Matrix build for multiple configurations

```yaml
strategy:
  matrix:
    terraform-configs:
      - terraform-lab/day1
      - terraform-lab/day2
      - terraform-lab/day3
      - terraform-lab/day4
```

This ensures each assignment's configuration is validated independently.

## 🔧 Workflow Steps

### 1. Checkout Code
```yaml
- uses: actions/checkout@v3
```
Downloads the repository code for validation.

### 2. Setup Terraform
```yaml
- uses: hashicorp/setup-terraform@v2
  with:
    terraform_version: 1.5.7
```
Installs Terraform v1.5.7 in the GitHub Actions runner.

### 3. Terraform Format Check
```bash
terraform fmt -check -recursive -diff
```

**Purpose**: Ensures consistent code formatting

**Flags**:
- `-check`: Fail if formatting is needed
- `-recursive`: Check all files in directory
- `-diff`: Show differences if found

**Output**: Shows files that need formatting

### 4. Terraform Validate
```bash
terraform init
terraform validate
```

**Purpose**: Validates configuration syntax and structure

**Checks**:
- Configuration file syntax
- Resource type validity
- Argument consistency
- Provider requirements

**Output**: Shows any configuration errors

### 5. Terraform Plan
Runs different plans based on configuration:

#### Day 1 Plan
```bash
cd terraform-lab/day1
terraform init
terraform plan -out=tfplan
```

#### Day 2 Plans (Dev & Prod)
```bash
cd terraform-lab/day2
terraform plan -var-file="dev.tfvars" -out=tfplan_dev
terraform plan -var-file="prod.tfvars" -out=tfplan_prod
```

#### Day 3 Plan
```bash
cd terraform-lab/day3
terraform init
terraform plan -out=tfplan
```

#### Day 4 Plan (Modules)
```bash
cd terraform-lab/day4
terraform init
terraform plan -out=tfplan
```

### 6. Results Reporting
Final steps report the outcome of checks:

```yaml
- name: Format Check Result
  if: always()
  run: |
    if [ "${{ steps.fmt.outcome }}" == "failure" ]; then
      echo "❌ Terraform formatting check failed"
      exit 1
    else
      echo "✅ Terraform formatting check passed"
    fi
```

## 📊 Workflow Execution Flow

```
1. Event Triggered (Push/PR)
   ↓
2. Checkout Code
   ↓
3. Setup Terraform
   ↓
4. For each config (day1, day2, day3, day4):
   ├─ Format Check
   ├─ Validate
   ├─ Plan
   └─ Report Results
   ↓
5. Overall Status (Pass/Fail)
```

## ✅ Success Criteria

All checks must pass:

- ✅ **Format Check**: All .tf files properly formatted
- ✅ **Validation**: All configurations valid syntax
- ✅ **Plan**: Plan succeeds for all assignments
- ✅ **Results**: All reporting steps complete

## ❌ Failure Handling

If any check fails:

1. **Workflow stops** (subsequent checks may skip)
2. **GitHub PR shows failure** status
3. **Error details** available in workflow logs
4. **Developer must fix** issues locally

### Common Failures

| Issue | Solution |
|-------|----------|
| Formatting fail | Run `terraform fmt terraform-lab/` |
| Validation fail | Check configuration syntax |
| Plan fail | Review variable files, check provider |
| Port conflict | Check for existing Docker containers |

## 🔍 Viewing Workflow Results

### In GitHub

1. Go to repository
2. Click **Actions** tab
3. Find **Terraform Validation** workflow
4. Click on run to see details
5. Expand steps to see full output

### Job Status Indicators

- 🟢 **Success**: All checks passed
- 🔴 **Failure**: One or more checks failed
- 🟡 **Skipped**: Conditional step not executed
- ⏳ **Running**: Currently executing

### Sample Output

```
✅ Terraform formatting check passed for terraform-lab/day1
✅ Terraform validation passed for terraform-lab/day1
✅ Plan succeeded for terraform-lab/day1
```

## 🛠️ Local Validation (Pre-commit)

Before pushing, validate locally:

```bash
# Check all assignments
for dir in terraform-lab/day{1,2,3,4}; do
  echo "Checking $dir..."
  cd $dir
  terraform fmt -check
  terraform init
  terraform validate
  cd ../..
done
```

Or use individual commands:

```bash
# Format check
terraform fmt -check -recursive terraform-lab/

# Validate specific config
cd terraform-lab/day1
terraform init
terraform validate
```

## 📝 Modifying the Workflow

### Adding New Steps

```yaml
- name: Custom Check
  run: |
    echo "Running custom validation"
    # Your command here
```

### Adding New Configurations

Update the matrix strategy:

```yaml
strategy:
  matrix:
    terraform-configs:
      - terraform-lab/day1
      - terraform-lab/day2
      - terraform-lab/day3
      - terraform-lab/day4
      - terraform-lab/day5  # New
```

### Changing Terraform Version

Update the setup step:

```yaml
- uses: hashicorp/setup-terraform@v2
  with:
    terraform_version: 1.6.0  # Update version
```

### Adding Slack Notifications

Add after results:

```yaml
- name: Notify Slack
  if: always()
  uses: slackapi/slack-github-action@v1
  with:
    status: ${{ job.status }}
```

## 🔐 Secrets and Variables

### Using Secrets in Workflow

For sensitive data (API keys, tokens):

```yaml
env:
  TF_VAR_api_key: ${{ secrets.API_KEY }}
```

### Setting Secrets in GitHub

1. Go to repository **Settings**
2. Select **Secrets and variables** → **Actions**
3. Click **New repository secret**
4. Add `Name` and `Value`

## 📚 References

- [GitHub Actions Documentation](https://docs.github.com/actions)
- [Terraform GitHub Actions](https://github.com/hashicorp/setup-terraform)
- [Workflow Syntax Reference](https://docs.github.com/en/actions/using-workflows/workflow-syntax-for-github-actions)
- [Matrix Builds](https://docs.github.com/en/actions/using-jobs/using-a-matrix-for-your-jobs)

## 🎯 Best Practices

1. **Run validation locally before pushing**
2. **Review workflow logs for detailed errors**
3. **Keep Terraform version consistent**
4. **Use matrix strategy for multiple configs**
5. **Tag releases with workflow approvals**
6. **Archive artifacts for compliance**
7. **Monitor workflow execution time**

## 🚀 Next Steps

1. Set up GitHub repository
2. Create `main` branch
3. Push code with workflow
4. Verify Actions run successfully
5. Set branch protection requiring workflow pass
6. Add additional checks as needed

---

**Workflow Status**: Ready to use
**Last Updated**: Assignment 5 Complete
