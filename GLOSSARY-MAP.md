# Glossary map

This repo holds unrelated models, so each model is its own context with its own vocabulary. There is no repo-wide `GLOSSARY.md`: a term defined for one model means nothing for another.

| Context | Glossary | Decisions |
|---|---|---|
| Each model in `models/<model>/` | `models/<model>/GLOSSARY.md` | `models/<model>/docs/adr/` |
| The repo itself (workflow, conventions that apply to every model) | none yet | `docs/adr/` |

Both files are created lazily: a model gets a `GLOSSARY.md` when its first term is settled and a `docs/adr/` when its first decision needs recording. Many models will never need either.

To find a model's glossary, look in its folder. This map lists the convention rather than each model, so adding a model never means editing this file.
