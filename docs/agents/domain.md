# Domain Docs

How the engineering skills should consume this repo's domain documentation when exploring the codebase.

This is a **multi-context repo: every model is its own context.** The models are unrelated (a calendar bracket, a sensor holder, lighting for a display case), so a term defined for one model must never constrain another. `GLOSSARY-MAP.md` at the root states this; there is no root `GLOSSARY.md`.

## Before exploring, read these

- **`GLOSSARY-MAP.md`** at the repo root: the convention for where glossaries live.
- **`models/<model>/GLOSSARY.md`** for the model you're working on, and only that model's. Don't read other models' glossaries for vocabulary, and don't carry their terms across.
- **`models/<model>/docs/adr/`**: that model's recorded decisions.
- **`docs/adr/`** at the root: decisions about the repo itself (workflow, conventions every model follows), not about any one model.

If any of these files don't exist, **proceed silently**. Don't flag their absence; don't suggest creating them upfront. The `/domain-modeling` skill (reached via `/grill-with-docs` and `/improve-codebase-architecture`) creates them lazily when terms or decisions actually get resolved.

## File structure

```
/
├── GLOSSARY-MAP.md                    ← the convention, not a list of models
├── docs/adr/                          ← repo-wide decisions
└── models/
    ├── detolf-led-lighting/
    │   ├── GLOSSARY.md                ← this model's terms only
    │   └── docs/adr/                  ← this model's decisions
    └── cubicle-calendar-bracket/      ← no glossary until it needs one
```

When a new model gets its first settled term, create `models/<model>/GLOSSARY.md`. Don't edit `GLOSSARY-MAP.md` for it: the map describes the pattern rather than listing models.

When the work is about a model that doesn't have a folder yet (for example while specifying it in an issue), still write its glossary at `models/<model>/GLOSSARY.md`, under the folder name the model will use.

## Use the glossary's vocabulary

When your output names a domain concept (in an issue title, a refactor proposal, a hypothesis, a test name), use the term as defined in that model's `GLOSSARY.md`. Don't drift to synonyms the glossary explicitly avoids.

If the concept you need isn't in the glossary yet, that's a signal: either you're inventing language the project doesn't use (reconsider) or there's a real gap (note it for `/domain-modeling`).

## Flag ADR conflicts

If your output contradicts an existing ADR, surface it explicitly rather than silently overriding:

> _Contradicts ADR-0007 (event-sourced orders), but worth reopening because…_
