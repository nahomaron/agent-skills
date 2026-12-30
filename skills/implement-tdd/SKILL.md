---
name: implement-tdd
description: Build an approved change or ticket in small, test-first steps. Use once the user has approved the plan.
---

# Implement, test first

1. If there is a ticket, read it and its `spec.md`, and set it to `doing`. Work on one ticket only.
2. Run the related tests before changing anything, so you know what already fails.
3. Name the behaviours to test and the public interface to test each one through. Include them in the confirmation if it has not been sent yet.
4. For each behaviour: write one test, watch it fail for the right reason, write just enough code to pass, then commit. Don't write all the tests up front.
5. If the change alters an API (path, fields, status, permissions), search every app that calls it and update or report each caller.
6. After each step, tick the ticket's checks and add one line under Progress, in the same commit. Another agent may have to continue from there at any moment.
7. Finish with the related tests, the full unit tests, and the project's lint or type check. Try the real behaviour when you can.

Good tests:
- check what a user or caller can observe, not internals or private methods
- take expected values from the spec or a worked example, not from the code's own calculation
- mock only external systems, and only with responses they really give

Never weaken, skip or delete a test to get a pass. If a test looks wrong, tell the user.

Large or risky: use `review`. Then set the ticket to `done` and report what works, what you ran, and what you did not check.
