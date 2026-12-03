# ops-demo

Trainer demo repository for the GH-700 Enterprise Agentic AI programme.
All names, systems and data are invented.

Participants can read this repository but don't work in it. Their labs run in
the shared repository `gh700-lab`.

- `demo/` holds everything you paste or copy in during the 12 demos. See
  `demo/README.md` for which demo uses which file.
- `golden/` holds a finished result of every AI step, for when a live run fails.
- `scripts/reset-demo.sh ORG` puts the repository back to its starting state
  before each session. Between demos, Actions › reset-demo-quick does the
  issues, pull requests and runs without a terminal.
- The weekly-status workflow runs every Monday at 07:00 UTC. Disable it after the
  programme: `gh workflow disable weekly-status.lock.yml`.
