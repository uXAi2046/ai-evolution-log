# Tictable Screenshots Implementation Plan

> **For Claude:** REQUIRED SUB-SKILL: Use superpowers:executing-plans to implement this plan task-by-task.

**Goal:** Add repository-backed screenshots and a `截图观察` section to the Tictable product card.

**Architecture:** Capture a small set of screenshots from the public Tictable site, copy them into a stable repository asset directory, and embed them in the Markdown card with short observation bullets.

**Tech Stack:** Markdown, browser MCP tools, Git

---

### Task 1: Prepare Asset Directory

**Files:**
- Create: `06-AI-Products/assets/tictable/`

**Step 1: Create the directory**

Run:

```bash
mkdir -p 06-AI-Products/assets/tictable
```

Expected: asset directory exists.

---

### Task 2: Capture Website Screenshots

**Files:**
- Create: `06-AI-Products/assets/tictable/2026-04-03-tictable-hero.png`
- Create: `06-AI-Products/assets/tictable/2026-04-03-tictable-120fps.png`
- Create: `06-AI-Products/assets/tictable/2026-04-03-tictable-auto-reports.png`

**Step 1: Open the product page**

Use browser tooling to open:

```text
https://www.tictable.com/?ref=producthunt
```

Expected: public marketing page is visible.

**Step 2: Capture the hero**

Take a screenshot of the initial viewport.

Expected: captures positioning and top-level product promise.

**Step 3: Capture the `120 FPS` section**

Scroll until the performance section is visible and take a screenshot.

Expected: captures the performance messaging and technical framing.

**Step 4: Capture the `Automatic reports` section**

Scroll until the reporting section is visible and take a screenshot.

Expected: captures the product's continuity / recurring-value message.

---

### Task 3: Embed Screenshots In The Card

**Files:**
- Modify: `06-AI-Products/2026-04-03-tictable-产品提炼说明.md`

**Step 1: Add a `截图观察` section**

Insert a new section before `### 参考`.

Expected: screenshots live in the card body, not as detached assets.

**Step 2: Add image links and one observation per screenshot**

Use relative image links and concise bullets.

Expected: each image supports one insight instead of repeating the full article.

---

### Task 4: Validate Output

**Files:**
- Check: `06-AI-Products/2026-04-03-tictable-产品提炼说明.md`

**Step 1: Confirm Markdown and image paths**

Open the card and verify:
- headings render correctly
- image links are relative and correct
- prose remains concise

Expected: card is readable and self-contained.

**Step 2: Check git status**

Run:

```bash
git status --short
```

Expected: shows the new asset files, updated card, and plan docs.
