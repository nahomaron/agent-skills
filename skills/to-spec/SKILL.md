---
name: to-spec
description: Turn settled decisions for a large feature into one short spec and small ordered tickets, saved as local files. Use after grill on large work.
---

# To spec

Use what the conversation has already settled. If a decision is missing, ask; don't invent it.

Write to `docs/tickets/<feature>/` in the repo where most of the work happens. A feature that spans apps still has one folder, and each ticket names its repo.

**`spec.md`**, one page at most: problem, what users will be able to do, decisions and their reasons, out of scope, how we will know it works.

**`NN-<name>.md`**, one per ticket, blockers first:

```
# NN: <title>
Status: todo | doing | done
Repo:
Blocked by: <ticket numbers or none>
Risky: yes | no

## What works when this is done
## Checks
- [ ] <behaviour someone can observe>
## Progress
```

Rules for tickets:
- Each one delivers a thin, complete piece of behaviour through every layer it needs, not one layer of everything.
- Each one fits in a single session and can be verified by itself.
- Put clean-up that makes later tickets easier first.
- For a change that touches code everywhere: add the new form beside the old, move callers over in batches, then delete the old one.
- Describe behaviour, not file paths or code, which go stale.

Show the user the ticket list (title, blocked by, what it delivers) and adjust it until they approve. Then suggest a new session for ticket 01.
