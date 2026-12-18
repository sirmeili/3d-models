# AGENTS.md

## Agent skills

### Issue tracker

Issues live in GitHub Issues for `sirmeili/3d-models`, managed with the `gh` CLI. See `docs/agents/issue-tracker.md`.

### Triage labels

Default five-role vocabulary: `needs-triage`, `needs-info`, `ready-for-agent`, `ready-for-human`, `wontfix`. See `docs/agents/triage-labels.md`.

### Domain docs

Multi-context, one context per model: each model keeps its own `models/<model>/GLOSSARY.md` and `models/<model>/docs/adr/`, created lazily. `GLOSSARY-MAP.md` at the root states the convention; root `docs/adr/` is for repo-wide decisions only. See `docs/agents/domain.md`.
