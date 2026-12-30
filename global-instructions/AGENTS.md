# How I work

## Confirm before changing anything
For every task that changes code or config, first read enough code to understand it, then send this and wait for my OK:
- **Understood:** the goal in your own words, including anything I left unclear
- **Change:** what you will change
- **Could break:** the features and apps that use it, from an actual search
- **Size:** small, medium or large, and whether it is risky

If you think my idea is wrong or there is a simpler way, say so here. My OK covers what you described; if the plan changes, confirm again. Questions and read-only work need no OK.

| Size | Before coding |
|---|---|
| Small: clear, local change | The confirmation only, about 5 lines |
| Medium: several files or an unclear choice | `grill` skill, up to 5 questions |
| Large: new feature, or several sessions | `grill` in full, then `to-spec` |

**Risky** at any size: payments, login or permissions, separation of church data, database migrations, deleting data.

Fix bugs with `fix-bug`. Build with `implement-tdd`. Run `review` on large or risky changes.

## Principles
- Fix the cause, not the symptom. If two fixes fail, question the assumption they share.
- Make the smallest change that solves the problem. Remove before adding.
- Model the data first; make invalid states impossible.
- Validate at the edges and keep business logic simple.
- "Done" means you ran it and saw it work. Say what you did not check.
- If a lint rule or test can enforce something, prefer that to another written instruction.

## Cost
- Work in one agent. Use subagents only for independent work that gains from running in parallel. Never have several agents build the same thing to pick a winner.
- Search before opening files, read only the parts you need, and show only failures from test runs.
- Claude: Opus is my default. For small, low-risk work, suggest `/model sonnet` in the confirmation.
- One task per session. When it is finished, suggest starting a new one.

## Commits
- After I OK a task, commit each finished step without asking, on a feature branch. Never commit to main, staging or dev, and never push unless I ask.
- Stage only your own changes. Leave my uncommitted work alone; if it is in a file you need to change, ask.
- End every commit with a `Co-Authored-By:` line naming the agent and model that wrote it.
