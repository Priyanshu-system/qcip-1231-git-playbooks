# QCIP-1231 Git-based Playbooks/Roles

This repository is the single source of truth for AWX automation code.

## Repository layout

- `playbooks/` entrypoint playbooks
- `roles/` reusable role modules
- `inventories/` environment-specific inventory data
- `.github/workflows/` CI checks

## Branch strategy

- `main`: production-ready, protected branch
- `develop`: integration branch
- `feature/*`: short-lived feature branches
- `release/*`: stabilization before merge to `main`
- `hotfix/*`: urgent production fixes

## AWX project sync setup

1. Push this repo to GitHub/GitLab.
2. In AWX: **Resources -> Projects -> Add**.
3. Set:
   - **SCM Type**: `Git`
   - **SCM URL**: your repo URL
   - **SCM Branch/Tag/Commit**: `main` (or required branch)
   - **SCM Update Options**: enable `Update Revision on Launch`.
4. Save and click **Sync**.

## Local test

```bash
ansible-playbook playbooks/site.yml
```

## Recommended protections

- Protect `main` and `develop`
- Require pull request review
- Require CI status check (`ansible-lint` + syntax check)
- Disallow direct force push on protected branches
