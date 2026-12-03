---
on:
  issues:
    types: [labeled]
    names: [approved]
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
  add-comment:
    max: 1
---

# Publish an approved status report

Issue #${{ github.event.issue.number }} was just labelled "approved" by
${{ github.actor }}.

1. If the issue's title doesn't start with "[Draft status]", stop and do
   nothing.
2. Create the final status issue. Title: the draft's title without
   "[Draft status] ". Body: the report exactly as it now stands in the draft,
   including any edits the reviewer made, without the "DRAFT for review" line.
   Don't add, remove or reword anything else.
3. Comment on the draft: "Published as #<number of the new issue>. Approved
   by @${{ github.actor }}."
