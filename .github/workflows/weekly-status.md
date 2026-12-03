---
on:
  schedule:
    - cron: "0 7 * * 1"        # every Monday at 07:00 UTC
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
    title-prefix: "[Status] "
    labels: [status]
    max: 1
---

# Weekly programme status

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
