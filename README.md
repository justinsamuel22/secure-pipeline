# secure-pipeline

A small lab repo where a change must pass automated security checks before it can reach the `main` branch.

## What it does

| Workflow | Tool | Checks for |
|---|---|---|
| `secrets.yml` | Gitleaks | Secrets (API keys, tokens) committed to the repo, including in full Git history |
| `iac.yml` | Checkov | Insecure Terraform settings (ex. public storage, old TLS) |
| `hello.yml` | — | My first pipeline; it simply prints a message |

Both scanners run on every push and pull request, with read-only permissions to enforce least-privilege for the runners.

## The gate

`main` is protected by a ruleset:
- No direct commits; every change goes through a pull request
- `gitleaks` and `checkov-scan` must pass before merging
- No bypass list, not even for the repo owner (me!)

## What I've tested so far

- **Leaked a fake token:** Gitleaks failed the build. Deleting the file made the next push pass, but a full-history scan still caught it, so the finding was waived with `.gitleaksignore` rather than hidden.
- **Wrote a misconfigured Azure storage account:** Checkov flagged 11 issues. I fixed 5 with a later commit (public blob access, public network access, TLS 1.2, Shared Key auth, replication) and waived 5 lab-only checks with written reasons.
- **Tried to merge weak TLS through a PR:** Checkov blocked the merge; fixing it on the branch unlocked it.

## Layout

    .github/workflows/   pipelines
    infra/main.tf        Terraform scanned by Checkov (never deployed)
    .gitleaksignore      documented waiver for the test token

## Next

- Pin actions to commit SHAs
- Add Semgrep for code scanning
- Run `terraform validate` before Checkov
