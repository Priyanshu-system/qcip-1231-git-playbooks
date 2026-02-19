# Branching and Version Control Policy

## Commit format
Use small atomic commits:

- `feat(role-common): add baseline role tasks`
- `fix(playbook): correct host targeting`
- `chore(ci): add ansible lint workflow`

## Pull request checklist
- [ ] Scope is minimal and focused
- [ ] `ansible-lint` passes
- [ ] `ansible-playbook --syntax-check` passes
- [ ] Inventory and variable impact reviewed
- [ ] AWX sync branch decision is explicit
