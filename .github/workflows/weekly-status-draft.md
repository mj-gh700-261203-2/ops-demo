---
on:
  workflow_dispatch:
permissions:
  contents: read
  issues: read
  pull-requests: read
engine: copilot
tools:
  github:
    toolsets: [default]
safe-outputs:
  create-issue:
    title-prefix: "[Draft status] "
    labels: [draft]
    max: 1
---

# Weekly programme status (draft for approval)

Summarise the last 7 days in this repository for the programme steering group.

## Data
- Issues closed and pull requests merged in the last 7 days.
- Open issues labelled blocked.
- Open issues with no update for 5 days or more.

## Rules
- Group by area label: reporting, platform, data, change. An area with
  nothing to report gets "No updates".
- Mark every blocked issue as Risk, with the reason from its body.
- Never guess owners or dates: write "Not set".

## Output
One issue titled with the week, for example "Week 48, 2026":
a table (Area | Done | In progress | Risk), then "Stale items" and
"Data gaps". Under 250 words. Link every item.

Start the issue with this line: "DRAFT for review. To publish it, add the
label approved." Don't publish anything else.
