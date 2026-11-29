# Designing models with an AI agent

These models are designed in conversation with an agentic AI (Claude). The AI writes and revises the OpenSCAD code; I set the requirements, check the design, print, and decide.

## The loop

1. **Brief.** Describe the problem in plain language, with a photo and measured dimensions. Note which numbers are measured and which are starting guesses.
2. **Concept check before CAD.** Ask for a sketch of the agent's understanding (end, front and top views) and correct any misreadings *before* code exists. This is where the biggest mistakes are caught cheaply.
3. **Constraints up front.** State the tool (OpenSCAD), the manufacturing method (FDM, print-in-place, no supports) and the need for test prints.
4. **First model.** Fully parametric, with every key dimension in the Customizer.
5. **Review and iterate.** Render, inspect, and push back on weak points. Ask *why* a feature exists; the answer often shows a better design.
6. **Test coupons.** Print small fit tests (gaps, slots, clearances) before printing the full part, then feed the measured values back into the parameters.
7. **Log it.** Record each round in the model's `DESIGN_LOG.md`.

## Conventions for every model

- Single `.scad` file, parameters at the top, grouped for the Customizer.
- A `part` selector covering: printable part(s), an assembled preview, a cut-away section where useful, and `test_*` coupons.
- A `plate` part with every printable part, oriented and spaced apart. Each part is its own top-level statement (not wrapped in one module or `union()`), so a lazy-union 3MF export keeps them as separate objects.
- Fit-critical dimensions (gaps, clearances) are parameters, never hard-coded.
- Print orientation is designed in from the start; the file outputs parts already oriented for the bed.
- A `manifest.json` next to the `.scad` so the model opens in the [3D mockup viewer](https://github.com/sirmeili/3d-mockup-viewer); at least a `preview` part rendered from the `.scad`.
- Comments explain *why* a feature exists, not just what it is.
