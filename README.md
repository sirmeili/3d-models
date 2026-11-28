# 3D Models

Parametric, printable 3D models designed in [OpenSCAD](https://openscad.org/) with an AI agent as a design partner.

Each model starts as a plain-language brief (and usually a photo), goes through a concept sketch that is checked before any CAD is written, and then evolves through feedback rounds. The **design log** in each model's folder records that process: what was asked, what the agent proposed, what changed and why.

## Models

| Model | Description | Status |
|---|---|---|
| [Cubicle calendar bracket](models/cubicle-calendar-bracket/) | Holds a whiteboard calendar on top of cubicle walls, with a print-in-place 360° pivot so it can span a corner | Ready for test prints |

## Repo layout

```
models/
  <model-name>/
    <model>.scad      parametric source (open in OpenSCAD, use the Customizer)
    README.md         what it is, parameters, how to print
    DESIGN_LOG.md     brief → concept → iterations
    images/           reference photos, renders, prints
templates/model/      starting point for a new model
docs/workflow.md      how models are designed with an AI agent
```

## How to use a model

1. Install [OpenSCAD](https://openscad.org/downloads.html) (2021.01 or newer).
2. Open the model's `.scad` file and show the Customizer (**Window → Customizer**).
3. Print the model's **test coupons** first (most models have a `test_*` option) and set the measured values.
4. Pick the printable part, render (**F6**) and export the STL (**F7**).

## Workflow

See [docs/workflow.md](docs/workflow.md) for how these models are made with an agentic AI workflow.

## License

[CC BY-NC 4.0](LICENSE): free to use, print, and remix for non-commercial purposes with credit.
