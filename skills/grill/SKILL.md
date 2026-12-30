---
name: grill
description: Interview the user to settle the decisions behind a medium or large change before any code is written. Use before such work, or when asked to grill or challenge an idea.
---

# Grill

Goal: what gets built is what the user meant. Write no code during this skill.

1. Look up every fact yourself in the code and docs. Ask the user only for decisions.
2. List the open decisions. Put first the ones that change the most work if they are wrong.
3. Ask in rounds. Number the questions, keep them in plain language, and give each a recommended answer, so "yes to all" is a valid reply. Hold back any question that depends on an answer you don't have yet.
4. Challenge the idea. Name conflicts with existing behaviour, cases the user has not mentioned, and any simpler option. If you disagree, say so and why.
5. Update the open decisions after each answer. Don't ask again about anything settled.

**Medium:** one round, at most 5 questions. Choose sensible defaults for the rest and list them.
**Large:** as many rounds as it takes, at most 7 questions each, until no open decision would change the design. Cover who uses it, what happens on failure, permissions and church data separation, existing data, effects on the other apps, and what is out of scope.

Finish with a short summary: decisions, defaults you chose, out of scope. Wait for the user's OK. Then use `to-spec` for large work, or `implement-tdd` for medium.
