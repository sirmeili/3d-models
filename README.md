# 3D Models

Parametric, printable 3D models designed in [OpenSCAD](https://openscad.org/) with an AI agent as a design partner.

Each model starts as a plain-language brief (and usually a photo), goes through a concept sketch that is checked before any CAD is written, and then evolves through feedback rounds. The **design log** in each model's folder records that process: what was asked, what the agent proposed, what changed and why.

## Models

| Model | Description | 3D view | Status |
|---|---|---|---|
| [Cubicle calendar bracket](models/cubicle-calendar-bracket/) | Holds a whiteboard calendar on top of cubicle walls, with a print-in-place 360° pivot so it can span a corner | [Open](https://sirmeili.github.io/3d-mockup-viewer/openscad/viewer.html?manifest=https://raw.githubusercontent.com/sirmeili/3d-models/refs/heads/main/models/cubicle-calendar-bracket/manifest.json) | Ready for test prints |
| [Gridfinity shim bin](models/gridfinity-shim-bin/) | Open Gridfinity bin for flat printed shims, with slide-in tabbed dividers and an optional snap-on lid; any length in grid units | [Open](https://sirmeili.github.io/3d-mockup-viewer/openscad/viewer.html?manifest=https://raw.githubusercontent.com/sirmeili/3d-models/refs/heads/main/models/gridfinity-shim-bin/manifest.json) | Ready for test prints |
| [SNZB-02D holder plugin](models/snzb-02d-plugin/) | Holds a Sonoff SNZB-02D sensor in a filament box; plugs into the Holder Base of the Printables modular hygrometer holder, with magnets holding the sensor. Remix, CC BY-NC-SA 4.0 | [Open](https://sirmeili.github.io/3d-mockup-viewer/openscad/viewer.html?manifest=https://raw.githubusercontent.com/sirmeili/3d-models/refs/heads/main/models/snzb-02d-plugin/manifest.json) | Tested |
| [SNZB-02D corner-piece holder](models/snzb-02d-corner/) | The same SNZB-02D holder, pushed into a screw block on the filament box's inner corner piece; pulls straight out for battery changes. CC BY-NC-SA 4.0 | [Open](https://sirmeili.github.io/3d-mockup-viewer/openscad/viewer.html?manifest=https://raw.githubusercontent.com/sirmeili/3d-models/refs/heads/main/models/snzb-02d-corner/manifest.json) | Printed and in use |

## Repo layout

```
models/
  <model-name>/
    <model>.scad      parametric source (open in OpenSCAD, use the Customizer)
    README.md         what it is, parameters, how to print
    DESIGN_LOG.md     brief → concept → iterations
    manifest.json     loads the model in the 3D mockup viewer
    images/           reference photos, renders, prints
    GLOSSARY.md       the model's own terms (optional, only when it needs one)
templates/model/      starting point for a new model
GLOSSARY-MAP.md       where per-model glossaries and decisions live
docs/workflow.md      how models are designed with an AI agent
3d-models.json        repo settings read by the 3d-model agent skill
```

## View in 3D

Every model opens in my [3D mockup viewer](https://github.com/sirmeili/3d-mockup-viewer) straight from this repo: use the **3D view** link in the table. The viewer renders the `.scad` file in the browser, so you can change parameters and re-render without installing anything.

## How to use a model

1. Install [OpenSCAD](https://openscad.org/downloads.html) (2021.01 or newer; see below for multi-object export).
2. Open the model's `.scad` file and show the Customizer (**Window → Customizer**).
3. Print the model's **test coupons** first (most models have a `test_*` option) and set the measured values.
4. Pick the printable part, render (**F6**) and export the STL (**F7**).

### Exporting all parts as separate objects

Every model has a `part = plate` option with all the printable parts laid out together. To get each part as its own object in the slicer (its own settings, filament or plate):

- **Newer OpenSCAD** (a development snapshot or a release after 2021.01): turn on **lazy-union** (Edit → Preferences → Features) and export as **3MF** (File → Export → Export as 3MF). Each part comes out as a separate object.
- **OpenSCAD 2021.01:** this version always merges everything into one mesh. Export `plate` as usual and use your slicer's **Split to objects** command; the parts don't touch, so they split cleanly.

## Workflow

See [docs/workflow.md](docs/workflow.md) for how these models are made with an agentic AI workflow.

## License

[CC BY-NC 4.0](LICENSE): free to use, print, and remix for non-commercial purposes with credit.

Exceptions: remixes of other people's designs carry the license their sources require, stated in a `LICENSE.md` in the model's folder (currently [SNZB-02D holder plugin](models/snzb-02d-plugin/LICENSE.md) and [SNZB-02D corner-piece holder](models/snzb-02d-corner/LICENSE.md), both CC BY-NC-SA 4.0).
