---
name: handoff
description: Pass unfinished work between sessions or between Claude and Codex, or pick it up. Use when stopping midway, when a usage limit is near, or when asked to continue another agent's work.
---

# Handoff

**Leaving**
1. Commit finished work. Commit unfinished work separately, with a message starting `WIP:`.
2. Write the note in the ticket's Progress section. With no ticket, use `docs/tickets/handoff-<branch>.md`. Keep it under 20 lines: goal, done, next step, decisions and why, what failed, tests that fail now. Point to files and commits instead of copying them.
3. Commit the note. Give the user one line to paste into the next session, naming the branch and the note.

**Picking up**
1. Read the note, the spec if there is one, and `git log` and `git diff` since the branch started. There may be no note if the last agent was cut off; then rely on Progress, the commits and any uncommitted changes.
2. Run the related tests to see the real state. Trust them over the note.
3. Tell the user where things stand and the next step, then wait for the OK.

**Taking over from the other agent**
- Find its commits by their `Co-Authored-By` lines and review them before building on them.
- If you disagree with something, explain the problem and your alternative, and change it only after the user agrees. A different style is not a reason.
- Make the change in a new commit that says why. Never rewrite the other agent's commits.

Delete a `handoff-<branch>.md` file once its work is finished.
