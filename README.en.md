# OpenBook Aqua · A reference guide for open-book exams

[简体中文](README.md) · English

**Find the concept in Chinese. Write the answer in English.** OpenBook Aqua is an AI skill for students who are more comfortable studying in Chinese and take exams in English. It turns course materials into a printable A4 booklet, especially useful for open-book exams with no page limit.

- 🔍 **Go from a term to a concept or a worked example** — Look up a word or topic to find both references. Each linked question takes you back to the explanation. Click the IDs in a combined PDF, or follow the booklet names and IDs in separate volumes.
- 📚 **Choose what to include** — Mix concept notes, worked questions, vocabulary, annotated slides, sample English answers, formula sheets, drawing guides and cases.
- 🗂️ **Bring sources together** — Group slides, tutorials, quizzes, assignments, past papers and other materials by topic. Keep the original question numbers and sources when removing duplicates.
- 🎨 **Keep questions and answers together** — Three columns on landscape A4 adjust type size independently. Cards move as a unit. Extra-long questions can continue by subpart.
- 📖 **Easy updates at any time** — Rebuild the index while keeping existing IDs, or make a separate insert for a printed booklet.
- 🖨️ **Choose a print style** — Use aqua for screens and color printing. For black-and-white printers, the high-contrast edition keeps light headings from fading into the page.

## CS5187 exam review · From a term to a worked example

I picked four topics I remember from the December 2026 CS5187 *Vision and Image* final and split them into 15 short questions on **convolution, pooling, least-squares translation and Harris corner detection**. The practice questions, data and solutions were created for this example.

**Try the linked booklet** · [Aqua PDF](docs/cs5187-book-color.pdf) · [Monochrome PDF](docs/cs5187-book-mono.pdf)

Download the PDF and find **pooling (池化)** in the glossary on page 1. Click `K3` to compare max and average pooling, or `P1` to go straight to the worked example and its English answer. Click `K3` in the question heading to return to the explanation.

[![The pooling entry links to concept K3 and example P1. The K3 link in the question leads back to the concept.](docs/cs5187-nav.webp)](docs/cs5187-book-color.pdf)

### Practice page preview · 15 questions on one A4 sheet

**Aqua for screens and color printing** · [Open PDF](docs/cs5187-color.pdf)

[![Aqua CS5187 page showing a flipped kernel, two pooling operations, a fitted translation and three types of image patches](docs/cs5187-color.webp)](docs/cs5187-color.pdf)

**Monochrome for printing and photocopying** · [Open PDF](docs/cs5187-mono.pdf)

[![Monochrome CS5187 page with the same 15 questions and white numbers on black marking the selected windows](docs/cs5187-mono.webp)](docs/cs5187-mono.pdf)

[Glossary and concepts](docs/cs5187-index.typ) · [Questions and booklet source](docs/cs5187.typ) · [Layout template](skills/openbook-3col-aqua/assets/sheet.typ)

### More examples

- **Computer vision** · Six questions adapted from my CS5187 revision notes, including corner detection, feature matching and sampling. [Preview](docs/preview.webp) · [Aqua PDF](docs/vision-color.pdf) · [Monochrome PDF](docs/vision-mono.pdf) · [Source](docs/vision.typ)
- **Multi-page navigation** · In the 26-page FIFO / LRU booklet, click `C1` in the index to reach the right column of page 3, then compare `Q-01` and `Q-02` on page 4. [Aqua PDF](docs/fifo-lru-color.pdf) · [Monochrome PDF](docs/fifo-lru-mono.pdf)
- **Four study guides** · Explore sample English answers, formulas, diagram drawing and cases using the same fictional email dataset. [Aqua PDF](docs/guides-color.pdf) · [Monochrome PDF](docs/guides-mono.pdf) · [Source](skills/openbook-3col-aqua/assets/guides.typ)

## Quick start

### 1. Install the skill

If you have Node.js, run this command in a terminal and select your AI assistant when prompted.

```sh
npx skills add Y15BeTa/openbook-cheatsheet --skill openbook-3col-aqua --global
```

For manual installation, [download the repository](https://github.com/Y15BeTa/openbook-cheatsheet/archive/refs/heads/main.zip), extract it and copy the entire `skills/openbook-3col-aqua` folder into your assistant’s `skills` directory.

To generate PDFs, install the [Typst CLI](https://github.com/typst/typst/releases). The template uses Songti SC, Heiti SC and Times New Roman by default. Follow the [font setup guide](skills/openbook-3col-aqua/references/setup.md) to use fonts available on your computer.

### 2. Give your assistant the course materials

Open your course folder and give the assistant your school and course code. For a whole course, an assistant with web access also searches public university pages, instructor sites and GitHub. Say “Use local files only” to skip that search.

[Source notes](skills/openbook-3col-aqua/references/sources.md) distinguish the original question from the solution. For example, `T02 Q3(b)` identifies Tutorial 2, question 3(b). A proposed solution based on Lecture 3, slide 12 is labelled separately.

> Use openbook-3col-aqua to organize Lecture 3 and Tutorial 2. My exam allows multiple printed pages and requires answers in English. Combine an A–Z glossary, concept notes and worked questions in one indexed PDF. Link key terms to the relevant concepts and examples, and link each example back to its concept. Keep slide references, question numbers and subparts. Use Chinese for keywords and common pitfalls. Answer each part in English. Label any solution you write without an official answer as “proposed solution.” I print in black and white. Generate only the monochrome PDF and list questions with missing source material.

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

## How do I write equations?

You can give your assistant notes containing LaTeX. The assistant rewrites the equations in Typst math syntax, so `\frac{a}{b}` becomes `$frac(a, b)$`. When editing `.typ` files directly, use Typst syntax. No LaTeX installation is required. [See the formula sheet](skills/openbook-3col-aqua/assets/guides.typ).

## Feedback

What helped you find an answer faster? What got in the way? Share your experience, report a problem or suggest an improvement in [GitHub Issues](https://github.com/Y15BeTa/openbook-cheatsheet/issues). For layout problems, a cropped screenshot with personal details removed is especially helpful.

## About the author

I’m [Y15BeTa](https://github.com/Y15BeTa), an MSc Computer Science student at City University of Hong Kong. When I study for an open-book exam, I want to start with a Chinese term I remember and find the English explanation, the conditions I might miss and the original slide number in the same column. I built OpenBook Aqua around that habit.
