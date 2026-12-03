---
# Demo 9 / LAB-4: the label trigger. Adding the label "summarise" to an incident
# issue starts this workflow. (In gh700-lab the trainer starts runs by hand.)
on:
  issues:
    types: [labeled]
    names: [summarise]
permissions:
  contents: read
  issues: read
  pull-requests: read
engine: copilot
tools:
  github:
    toolsets: [default]
safe-outputs:
  add-comment:
    max: 1
  add-labels:
    allowed: [sev-1, sev-2, sev-3, needs-engineer-review]
    max: 2
---

# Incident summary

Summarise the incident in issue #${{ github.event.issue.number }} using the
incident-summary skill (.github/skills/incident-summary/).

- Post the summary as one comment, following the skill's template exactly.
- Add one severity label, and needs-engineer-review when the skill says so.
- Never invent a cause, a number or a time.
