<!-- Reference copy of the LAB-3 solution, for showing on screen (slide 49).
     Kept outside .github/workflows so it never runs here. -->
---
on:
  schedule:
    - cron: "0 6 * * 1-5"        # weekdays 06:00 UTC
  workflow_dispatch:
permissions:
  contents: read
  issues: read
  pull-requests: read
  copilot-requests: write
engine: copilot
tools:
  github:
    toolsets: [default]
safe-outputs:
  add-labels:
    allowed: [access, data, reporting, how-to, p1, p2, p3,
              triaged, urgent, needs-triage]
    target: "*"
    max: 20
  add-comment:
    target: "*"
    max: 15
  create-issue:
    title-prefix: "[escalation] "
    labels: [escalation]
    max: 1
---

# Daily request triage

Review every open issue labelled "request" that is not labelled "triaged".

## Rules
- Category: exactly one of access, data, reporting, how-to.
- Priority: p1 if it blocks a team's work, p2 if a deadline is within
  5 days, otherwise p3.
- Owner: look up the category in docs/owners.md and suggest that team and
  person in a comment. Never assign anyone.
- Urgent: p1, or any security or customer impact. Add "urgent".
- If the category or owner is unclear, add "needs-triage" and say why in
  the comment. Never guess.

## Output
- For each request: its labels, one comment with the suggested owner and
  a one-line reason, then "triaged".
- If anything is urgent, create one escalation issue for the on-call owner
  in docs/owners.md, listing each urgent request with its link and why.
