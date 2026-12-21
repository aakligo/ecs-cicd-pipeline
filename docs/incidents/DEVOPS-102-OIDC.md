# DEVOPS-102 — AWS OIDC Authentication Incident

## Incident Information

- Project: 60 Days CI/CD: Code to Cloud
- Repository: ecs-cicd-pipeline
- Date: December 20, 2026
- Engineer: Atsu Emmanuel Akligo
- Component: GitHub Actions and AWS IAM
- Status: Resolved
- Environment: Development

## 1. Incident Description

The GitHub Actions workflow failed to authenticate
to AWS using OpenID Connect (OIDC).

The authentication failure prevented the workflow
from successfully assuming the configured IAM role.

## 2. Business and Technical Impact

- CI/CD authentication was unsuccessful.
- AWS temporary credentials could not be obtained.
- Automated AWS deployment workflows were blocked
  from progressing through authentication.

## 3. Root Cause

The GitHub repository was configured to use
immutable OIDC subject claims containing unique
owner and repository identifiers.

However, the AWS IAM trust policy expected the
legacy repository-name-based subject format.

This configuration mismatch prevented successful
IAM role assumption through AWS STS.

## 4. Troubleshooting Activities

- Verified GitHub CLI installation and authentication.
- Inspected GitHub OIDC repository configuration.
- Retrieved the deployed AWS IAM trust policy.
- Compared the expected and configured subject claims.
- Identified the subject claim mismatch.
- Reviewed Terraform infrastructure configuration.

## 5. Remediation

- Added the github_oidc_subject_prefix variable.
- Updated the Terraform IAM trust policy.
- Preserved the main branch authentication restriction.
- Preserved the sts.amazonaws.com audience restriction.
- Executed Terraform formatting and validation.
- Reviewed and applied the Terraform execution plan.
- Verified the deployed IAM trust policy.
- Committed and pushed the infrastructure correction.
- Integrated the correction through Pull Request #3.

## 6. Terraform Deployment Results

- Resources added: 0
- Resources changed: 1
- Resources destroyed: 0

## 7. Validation Results

| Test | Result |
|---|---|
| Terraform validation | PASS |
| IAM trust policy verification | PASS |
| Immutable OIDC subject configuration | PASS |
| GitHub Actions authentication | PASS |
| AWS STS role assumption | PASS |
| Temporary credential generation | PASS |
| AWS identity verification | PASS |
| Account ID masking | PASS |
| Local main branch synchronization | PASS |

## 8. Before and After Remediation

| Metric | Before | After |
|---|---|---|
| Workflow status | Failed | Successful |
| Execution duration | 91 seconds | 13 seconds |
| AWS authentication | Failed | Successful |
| Temporary credentials | Not obtained | Obtained |

## 9. Security Controls

- OIDC-based authentication.
- Short-lived AWS STS credentials.
- Immutable GitHub repository identity.
- Exact IAM trust policy conditions.
- Main branch authentication restriction.
- AWS account ID and credential masking.
- No stored long-lived AWS access keys required.

## 10. Preventive Actions

- Verify OIDC subject formats before deployment.
- Validate IAM trust policies after infrastructure changes.
- Maintain automated authentication verification.
- Review GitHub Actions dependency versions regularly.
- Document authentication failures and remediation.
- Consider automated negative authentication tests.

## 11. Outstanding Maintenance

- Investigate recurring GitHub CLI PATH configuration.
- Review the Node.js 20 deprecation warning associated
  with aws-actions/configure-aws-credentials@v5.

These maintenance items do not block the successful
OIDC authentication test.

## 12. Evidence

- Pull Request: #3
- Remediation commit: f619830
- Main branch commit: 14068b6
- Failed workflow run: 50707613889
- Successful workflow run: 50720578010

## 13. Lessons Learned

Successful OIDC authentication requires alignment
between the identity provider's token claims and
the AWS IAM trust policy.

Infrastructure changes must be validated through
both configuration inspection and end-to-end testing.

## 14. Conclusion

The AWS OIDC authentication incident was resolved
through Terraform-based IAM trust policy remediation.

GitHub Actions successfully assumed the AWS IAM role,
obtained temporary credentials, and verified its
identity using AWS STS.

