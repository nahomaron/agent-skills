---
name: review
description: Get one independent review of a large or risky change from the other agent, then settle its findings. Use before calling such work done, or when asked for a review.
---

# Review

One reviewer, one pass, by the agent that did not write the code. No panels.

**If you are Claude and wrote the change**
1. Commit the work. Tell the user you are starting a Codex review, since it uses their weekly limit.
2. From the repo, run `codex review --base <branch this one started from>`. If it fails or the limit is reached, tell the user and offer one fresh Claude subagent instead.
3. Check each finding against the code. Fix the real ones, test first. Reject the others with a reason.
4. Don't run a second review unless the fixes were substantial and the user agrees.

**If you are Codex and wrote the change**
Commit, update the ticket, and tell the user it is ready for Claude to review.

**If you are the reviewer**
Read the diff, plus the spec or ticket if there is one. Don't edit anything. Look for, in order:
1. behaviour that differs from what was asked, including extras nobody asked for
2. other features or apps this could break
3. permission gaps, church data leaking between churches, payment errors, unsafe migrations
4. missing tests for the behaviour that changed
5. code that is more complex than it needs to be

For each finding give the file and line, a concrete way it fails, and its severity. Leave out style preferences. If nothing is wrong, say so.

Tell the user what was found, what was fixed, and what was rejected and why.
