---
name: fix-bug
description: Fix a bug at its cause without breaking other features. Use for any bug, regression, failing test or unexpected behaviour.
---

# Fix a bug

1. **Reproduce it.** Get the real failure: a failing test, request or log. If you can't, say so and ask for what is missing.
2. **Find the cause.** List the likely causes and run the check that rules out the most. Follow the symptom back to the first place something goes wrong. Check git history if it used to work.
3. **Find what depends on it.** Search for everything that uses the code you plan to change: callers, shared components, events, queries, and the other apps if an API is involved. Unrelated features breaking is this user's biggest problem, so don't guess.
4. **Confirm.** Send the usual confirmation with the cause, the evidence for it, the fix, and what step 3 found. Wait for the OK.
5. **Write a test that fails because of this bug.** If something from step 3 is at risk and has no test, add one that records how it works today.
6. **Fix the cause** with the smallest change. Don't hide it with a null check, retry or catch unless that state is valid. Leave unrelated clean-up out, but mention it.
7. **Prove it.** Run the new test, the tests for everything in step 3, then the full unit tests. Compare with what failed before you started.

If two fixes fail, stop. Write down what both assumed and test that directly.

Risky area: use `review`. Report the cause, the fix, what you checked for side effects, and what you could not check.
