# Agent skills

One set of preferences and skills for Claude Code and Codex.

- `global-instructions/AGENTS.md`: loaded in every session, in every project. Keep it short.
- `skills/`: loaded only when needed. Aim for about 500 tokens each.
- `scripts/link-skills.sh`: run after adding a skill. Edits to linked files need no re-run.
- `scripts/link-skills.sh <project>`: links a project's own `.agents/skills` for Claude Code.

Flow: small → confirm → build. Medium → `grill` → `implement-tdd`. Large → `grill` → `to-spec` → `implement-tdd` per ticket → `review`. Bugs → `fix-bug`. Switching agent or session → `handoff`.

## Credits

Condensed and adapted from two MIT-licensed projects (see `THIRD_PARTY_LICENSES`):
- [mattpocock/skills](https://github.com/mattpocock/skills) by Matt Pocock
- [pstack](https://github.com/cursor/plugins/tree/main/pstack), Copyright (c) 2026 Lauren Tan
