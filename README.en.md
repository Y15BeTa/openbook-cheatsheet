# OpenBook Aqua · A reference guide for open-book exams

[简体中文](README.md) · English

**Find the concept in Chinese. Write the answer in English.** OpenBook Aqua is an AI skill that turns a course’s worth of notes and practice questions into a printable A4 reference booklet for exams in English.

- **Find an answer by topic code, glossary letter or question number.** Click the index in the PDF or follow the page and column references on paper.
- **Read Chinese cues alongside complete English answers** to spot key conditions, see how to answer each part and find the original question.
- **Cover the whole course in one booklet** by combining slides, tutorials, quizzes, assignments and past papers. Add formula sheets, diagrams, cases or annotated slides as needed.
- **Fit several questions on one page** with three columns and aqua headings on landscape A4. Each column adjusts its own type size. Use two columns or the full page width for long equations and large figures.
- **Add questions or combine booklets without a fixed page limit.** Cards stay intact across column and page breaks. Rebuilding updates the page and column references in the index.
- **Generate two PDFs from one editable Typst source file.** The aqua edition highlights headings in color. The high-contrast monochrome edition uses lines to separate sections.

## Sample pages

I adapted these six questions from my CS5187 *Vision and Image* revision notes. The left column covers NMS and LoG, the middle works through Harris corner detection and SIFT matching, and the right shows calculations for a gray-level co-occurrence matrix and RANSAC sampling.

[![Six CS5187 questions on one A4 page, with Chinese cues, English answers and worked calculations](docs/preview.webp)](docs/vision-color.pdf)

[Aqua PDF](docs/vision-color.pdf) · [Monochrome PDF](docs/vision-mono.pdf) · [Editable source](docs/vision.typ) · [Layout template](skills/openbook-3col-aqua/assets/sheet.typ)

Try the index in the 26-page FIFO / LRU practice booklet ([aqua](docs/fifo-lru-color.pdf) · [monochrome](docs/fifo-lru-mono.pdf)). Click `C1` to jump to the right column of page 3. Then compare `Q-01` and `Q-02` on page 4 to see why adding a frame can increase FIFO page faults.

## Quick start

### 1. Install the skill

If you have Node.js, run this command in a terminal and select your AI assistant when prompted.

```sh
npx skills add Y15BeTa/openbook-cheatsheet --skill openbook-3col-aqua --global
```

For manual installation, [download the skill ZIP](https://github.com/Y15BeTa/openbook-cheatsheet/releases/latest/download/openbook-3col-aqua.zip), extract it and copy the entire `openbook-3col-aqua` folder into your assistant’s `skills` directory.

To generate PDFs, install the [Typst CLI](https://github.com/typst/typst/releases). The template uses Songti SC, Heiti SC and Times New Roman by default. Follow the [font setup guide](skills/openbook-3col-aqua/references/setup.md) to use fonts available on your computer.

### 2. Give your assistant the course materials

Put your slides and exercises in a folder and open it in your assistant. Adapt the file names and exam rules in this prompt.

> Use openbook-3col-aqua to organize Lecture 3 and Tutorial 2. My exam allows multiple printed pages and requires answers in English. Combine a concept guide and worked questions in one indexed booklet. Keep slide references, question numbers and subparts. Use Chinese for keywords and common pitfalls. Answer each part in English. Label any solution you write without an official answer as “proposed solution.” Generate aqua and monochrome PDFs and list any questions with missing source material.

Start with one booklet or ask the assistant to add questions to your existing notes. See the [booklet guide](skills/openbook-3col-aqua/references/modules.md) for more options.

<details>
<summary>Build the example locally without an AI assistant</summary>

After setting up Typst and fonts, [download the repository](https://github.com/Y15BeTa/openbook-cheatsheet/archive/refs/heads/main.zip) and extract it. Run the commands for your system from the repository root. Choose a new directory name if `demo` already exists.

**macOS / Linux**

```sh
sh skills/openbook-3col-aqua/scripts/build.sh --init demo example
sh skills/openbook-3col-aqua/scripts/build.sh demo
```

**Windows PowerShell**

```powershell
.\skills\openbook-3col-aqua\scripts\build.cmd --init demo example
.\skills\openbook-3col-aqua\scripts\build.cmd demo
```

Open `demo/output/color/sheet.pdf` or `demo/output/mono/sheet.pdf` to see the [example booklet](skills/openbook-3col-aqua/assets/example/main.typ). Edit `demo/main.typ` and rerun the second command. See the [layout guide](skills/openbook-3col-aqua/references/spec.md) to customize the index, column widths and page breaks.

</details>

## About the author

I’m [Y15BeTa](https://github.com/Y15BeTa), an MSc Computer Science student at City University of Hong Kong. When I study for an open-book exam, I want to start with a Chinese term I remember and find the English explanation, the conditions I might miss and the original slide number in the same column. I built OpenBook Aqua around that habit.
