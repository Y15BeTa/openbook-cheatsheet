# OpenBook Aqua · A reference guide for open-book exams

[简体中文](README.md) · English

**Find the concept in Chinese. Write the answer in English.** OpenBook Aqua is an AI skill that turns a course’s worth of notes and practice questions into a printable A4 reference booklet for exams in English.

- 🔍 **Find the page and column** — Look up a topic code, question number or A–Z entry. Click the PDF index or follow the printed page and column references.
- 📚 **Choose what to include** — Mix concept notes, worked questions, vocabulary, annotated slides, English answer patterns, formula sheets, drawing guides and cases.
- 🗂️ **Bring your sources together** — Your assistant groups local files and accessible course links by topic, combines duplicates and keeps question numbers and sources.
- 🎨 **Keep questions and answers together** — Three columns on landscape A4 adjust type size independently. Cards move as a unit. Extra-long questions can continue by subpart.
- 📖 **Update notes without reprinting everything** — Rebuild the index while keeping existing IDs, or make a separate insert for a printed booklet.
- 🖨️ **Choose a print style** — Use aqua for screens and color printing or high-contrast monochrome for black-and-white printing. Switch editions from the same source.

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

For manual installation, [download the repository](https://github.com/Y15BeTa/openbook-cheatsheet/archive/refs/heads/main.zip), extract it and copy the entire `skills/openbook-3col-aqua` folder into your assistant’s `skills` directory.

To generate PDFs, install the [Typst CLI](https://github.com/typst/typst/releases). The template uses Songti SC, Heiti SC and Times New Roman by default. Follow the [font setup guide](skills/openbook-3col-aqua/references/setup.md) to use fonts available on your computer.

### 2. Give your assistant the course materials

Open your course folder in your assistant and include any course links it can access. The assistant inventories the slides, tutorials, quizzes, assignments and past papers before grouping them by topic.

> Use openbook-3col-aqua to organize Lecture 3 and Tutorial 2. My exam allows multiple printed pages and requires answers in English. Combine a concept guide and worked questions in one indexed booklet. Keep slide references, question numbers and subparts. Use Chinese for keywords and common pitfalls. Answer each part in English. Label any solution you write without an official answer as “proposed solution.” I print in black and white. Generate only the monochrome PDF and list questions with missing source material.

When choosing [booklet sections](skills/openbook-3col-aqua/references/modules.md), ask for aqua, monochrome or both. New projects default to aqua. For existing notes, try “Add Quiz 3 and keep the original question numbers” or “I’ve already printed the booklet. Make a separate insert.”

<details>
<summary>Build the example locally without an AI assistant</summary>

After setting up Typst and fonts, [download the repository](https://github.com/Y15BeTa/openbook-cheatsheet/archive/refs/heads/main.zip) and extract it. Run the commands for your system from the repository root. Choose a new directory name if `demo` already exists.

**macOS / Linux**

```sh
sh skills/openbook-3col-aqua/scripts/build.sh --init demo example
sh skills/openbook-3col-aqua/scripts/build.sh demo color
```

**Windows PowerShell**

```powershell
.\skills\openbook-3col-aqua\scripts\build.cmd --init demo example
.\skills\openbook-3col-aqua\scripts\build.cmd demo color
```

Open `demo/output/color/sheet.pdf` to see the [example booklet](skills/openbook-3col-aqua/assets/example/main.typ). Edit `demo/main.typ` and rerun the second command. Replace `color` with `mono` for `demo/output/mono/sheet.pdf` or use `color mono` for both editions. See the [layout guide](skills/openbook-3col-aqua/references/spec.md) to customize the index, column widths and page breaks.

</details>

## About the author

I’m [Y15BeTa](https://github.com/Y15BeTa), an MSc Computer Science student at City University of Hong Kong. When I study for an open-book exam, I want to start with a Chinese term I remember and find the English explanation, the conditions I might miss and the original slide number in the same column. I built OpenBook Aqua around that habit.
