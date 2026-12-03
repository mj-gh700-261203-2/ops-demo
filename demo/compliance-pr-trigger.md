<!-- Demo 8 / LAB-6: show this frontmatter on screen. Nothing here runs.
     In gh700-lab the trainer starts the check by hand with the pull-request
     number. With EMU and Business seats (Layer B) the trigger below comes back. -->
---
on:
  pull_request:
    types: [opened, synchronize]
    paths: ["pairs/*/procedure/**"]
permissions:
  contents: read
  issues: read
  pull-requests: read
engine: copilot
safe-outputs:
  create-issue:
    title-prefix: "[gap] "
    labels: [compliance-gap]
    max: 10
  add-comment:
    max: 1
---
