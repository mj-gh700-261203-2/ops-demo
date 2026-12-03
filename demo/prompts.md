# Demo prompts (12 demos)

Replace ORG with your organisation and update the dates before each session.
Saved answers from rehearsal are in golden/chat/.

## Demo 4: a first workflow, then Copilot drafts issues
(Paste demo/meeting-notes-short.txt first.)
Draft one issue per action in these notes, for ORG/ops-demo. Put the owner and
the due date in each issue's body, and add the label demo. Assign the actions
for Alex to me. If an action has no owner, assign nobody and say so in the body.
Don't invent owners or dates.

Then: review the drafts in the panel, fix one, and click Review and create ›
Create issues. Nothing is created before that click.
If Copilot shows text instead of a drafts panel: say "that's the fallback",
and create one issue from the Request form.

## Demo 5: three surfaces, one question; context
Summarise the open issues in ORG/ops-demo labelled blocked, with links.
(Ask it on github.com, in VS Code, and once in the CLI.)

Context:
1. Without an attachment: What is blocking the reporting work?
2. Attach one issue with @, then ask the same question.
3. In agent mode: Rewrite docs/request-process.md as a pirate would.
   (Then restore the checkpoint.)

## Demo 6: before and after; instructions, prompt files, skills
Before:
Summarise what the team did last week.

After:
Summarise issues closed and PRs merged in ORG/ops-demo between {start} and {end}
for the programme steering group. Group by Project status. Table: item, owner,
outcome. Under 200 words. Mark blocked items as Risk. Link every item.

Meeting transcript (paste demo/meeting-transcript.txt first):
List the decisions and the actions, with owner and due date. If there's no
owner, say so.

## Demo 7: task for the status-reporter agent
Draft this week's status report as status/YYYY-Www.md.
(Then open .github/agents/helper-everything.agent.md and fix it with the class.)

## Demo 8: anatomy of an agentic workflow
Walk weekly-status.md, run it, read the log, then the broken copy
(demo/weekly-status-broken.md): compile, read the errors, fix them.
Show demo/compliance-pr-trigger.md: the pull-request trigger used in Layer B.

## Demo 9: skill and MCP
Skill (VS Code agent mode): Summarise incident issue #N for the on-call engineer.
(N = the "[Incident] Nightly data load finished 3 hours late" issue.)
Label trigger: add the label summarise to issue #N and watch incident-summary run.
MCP: Which open issues in ORG/ops-demo have had no update for 5 days?
