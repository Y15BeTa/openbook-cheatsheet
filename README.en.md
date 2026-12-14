# OpenBook Aqua

[简体中文](README.md) · English

**Find the concept in Chinese. Write the answer in English.** `openbook-3col-aqua` is an Agent Skill for students taking open-book exams in English. It guides an AI assistant through organizing slides, tutorials, quizzes, assignments and past papers into editable Typst notes. One build produces two A4 landscape booklets, one in aqua and one in high-contrast black and white.

[![One full A4 page adapted from CS5187 revision notes, with six questions on edges, features, texture and model fitting.](docs/preview.webp)](docs/vision-color.pdf)

[Full page in aqua](docs/vision-color.pdf) · [Black and white](docs/vision-mono.pdf) · [Editable page source](docs/vision.typ) · [Layout template](skills/openbook-3col-aqua/assets/sheet.typ)

**Six questions on one side of A4.** I adapted this page from my CS5187 Vision and Image revision notes. The left column covers non-maximum suppression and LoG. The middle column works through a corner test and SIFT matching. The right column shows a co-occurrence matrix and a RANSAC calculation. The exercise IDs follow my notes. These are rewritten study questions with my own explanations.

**Try the index** in the 26-page page replacement booklet ([aqua PDF](docs/fifo-lru-color.pdf) · [monochrome PDF](docs/fifo-lru-mono.pdf)). Follow `C1` to the right column of page 3. Compare `Q-01` and `Q-02` on page 4 to see why adding a frame can increase FIFO page faults.

## Who this is for

I designed this for English-language master's courses in Hong Kong where students can bring several pages of notes. Check your exam's rules on page limits, paper size and printing. The template has no fixed page cap.

| What you remember | Where to look |
| --- | --- |
| A concept in Chinese | Find its topic code for the English definition, necessary conditions and a counterexample. |
| A word in the question | Look up command verbs, qualifiers and technical terms in the A–Z glossary. |
| A similar exercise | Follow the question ID to the prompt, answer, worked steps and source. |
| A late addition to the syllabus | Edit the source and rebuild. The index updates its clickable links and printed page and column references. |

## Use an AI assistant

With Node.js and `npx` installed, use the [Skills CLI](https://github.com/vercel-labs/skills) to install the skill across projects.

```sh
npx skills add Y15BeTa/openbook-cheatsheet --skill openbook-3col-aqua --global
```

For a manual install, download the [skill ZIP](https://github.com/Y15BeTa/openbook-cheatsheet/releases/latest/download/openbook-3col-aqua.zip) and extract it. Copy the entire [skill folder](skills/openbook-3col-aqua) into your client's skills directory. PDF generation also needs [Typst and fonts](skills/openbook-3col-aqua/references/setup.md). Keep private materials in a separate project outside this repository. Open that project in your assistant and try this prompt.

> Use openbook-3col-aqua on Lecture 3 and Tutorial 2 in this folder. My exam allows multiple printed pages and requires answers in English. Make a concept guide and worked question cards. Keep slide references, question IDs and subparts. Use Chinese for lookup cues and pitfalls. Write complete English answers and label any inferred solutions. Build indexed aqua and monochrome PDFs and flag missing source material.

You can request a single booklet or add to existing notes. The [booklet guide](skills/openbook-3col-aqua/references/modules.md) lists the options. The assistant reads the materials and drafts the notes. The build scripts typeset an existing Typst project.

## Run the example without an assistant

Install the [Typst CLI](https://github.com/typst/typst/releases). Check `typst --version` and `typst fonts`. The defaults are Songti SC, Heiti SC and Times New Roman. To select installed fonts, set `OPENBOOK_CJK`, `OPENBOOK_HEI` and `OPENBOOK_LATIN` as shown in [setup](skills/openbook-3col-aqua/references/setup.md). Building requires neither Node.js nor Python.

[Download the full repository](https://github.com/Y15BeTa/openbook-cheatsheet/archive/refs/heads/main.zip), extract it and run these commands from its root. Use a new directory for `demo`.

```sh
sh skills/openbook-3col-aqua/scripts/build.sh --init demo example
sh skills/openbook-3col-aqua/scripts/build.sh demo
```

On Windows, use PowerShell.

```powershell
.\skills\openbook-3col-aqua\scripts\build.cmd --init demo example
.\skills\openbook-3col-aqua\scripts\build.cmd demo
```

Open `demo/output/color/sheet.pdf` or `demo/output/mono/sheet.pdf` to see the [six-page example](skills/openbook-3col-aqua/assets/example/main.typ). Edit an answer in `demo/main.typ` and rerun the second command. Each theme also includes PNG previews, column measurements in `metrics.json` and index positions in `layout.json`.

To rebuild the six-question page pictured above with the default fonts, run these commands from the repository root.

```sh
typst compile --root . docs/vision.typ vision-color.pdf
typst compile --root . --input theme=mono docs/vision.typ vision-mono.pdf
```

| Goal | Change |
| --- | --- |
| Start small | Omit `example` during initialization and choose a fresh directory name. |
| Build only the monochrome PDF | Append `mono` to the build command. Set `OPENBOOK_PNG=0` to skip PNG previews. |
| Index a short booklet | Pass `toc: true` to `sheet`. By default the index appears when the body exceeds 12 pages and has index entries. |
| Fit a large diagram or combine volumes | Use `wide` for two columns, `full` for one or `series` for multiple volumes. See the [layout guide](skills/openbook-3col-aqua/references/spec.md). |

## Before printing

`flow` moves whole blocks between columns and pages. `slides` places two slide cards per page. Each column fits independently within a default base size of 9.5–10.5 pt. Split an oversized block or give it a wider column. Builds check fonts, duplicate IDs, unresolved links and index placement across themes. Original images retain their colors unless you [supply monochrome variants](skills/openbook-3col-aqua/references/figures.md). Review long equations, image labels, answers and sources using the [checklist](skills/openbook-3col-aqua/references/verify.md).

On macOS with Typst 0.15.1, we checked all 82 index links in each 26-page practice booklet and independently recalculated all 66 exercises. A separate test with 100 topics and 101 slide cards produced 72 pages per theme. Run `python3 tests/regression.py` from the repository root to test layout and failure handling. Native Windows builds and physical printing remain unverified.

## About the author

I'm [Y15BeTa](https://github.com/Y15BeTa), an MSc Computer Science student at City University of Hong Kong. I built this for the moment when I remember a concept in Chinese but need to explain it precisely in English. I want the wording, the condition I might miss and the original source within sight of one another. I'm sharing this personal project with students who study the same way.

Thanks to [inscripoem's dense-cheatsheet](https://github.com/inscripoem/skills/tree/main/skills/dense-cheatsheet) for the ideas behind the Typst template, per-column binary search for font sizes and build checks. OpenBook Aqua focuses on bilingual lookup, multi-page booklets and two print themes.

For layout problems, please open an issue with your operating system, Typst version, error message and a minimal synthetic example. Keep private slides and exam papers local.
