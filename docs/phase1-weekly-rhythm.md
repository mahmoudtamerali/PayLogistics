# Phase 1 weekly rhythm

## Proposed team cadence

- Hold one 30-minute Phase 1 checkpoint each week at a time chosen by the Lead and
  team.
- Review completed evidence, newly blocked dependencies, security findings, and
  AWS changes planned for the next week.
- Assign one owner and a due date to each action; keep Yusef-dependent IaC work in
  its own queue until the team is ready to resume it.
- Before any AWS write, confirm the relevant security scan passed and obtain the
  configured GitHub production-environment approval.
- Record decisions and evidence links in the task board; do not treat a successful
  workflow run as proof of current service health.

## Board setup status

This cadence is documented, but a GitHub Projects board could not be created or
checked because the authenticated GitHub CLI session lacks the `project` scope.
T16 remains waiting until the repository owner authorizes that scope and selects a
weekly meeting time.
