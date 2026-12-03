# On-call runbook

Copy this page into the repository wiki as a page named "Runbook" (slide 22).

## When the nightly data load is late
1. Check the load status page and note the start and end times.
2. If the load is more than 2 hours late, post in the ops channel.
3. If dashboards are affected, open an issue with the **Incident or anomaly** form.

## Escalation
| Severity | Who | How fast |
| --- | --- | --- |
| sev-1 | On-call engineer and service owner | Within 15 minutes |
| sev-2 | On-call engineer | Within 1 hour |
| sev-3 | Next working day | Next working day |
