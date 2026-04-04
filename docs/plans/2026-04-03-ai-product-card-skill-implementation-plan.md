# AI Product Card Skill Implementation Plan

> **For Claude:** REQUIRED SUB-SKILL: Use superpowers:executing-plans to implement this plan task-by-task.

**Goal:** Add a reusable skill that can generate AI product cards from a URL, while also documenting the same workflow in `06-AI-Products`.

**Architecture:** Create one formal workspace skill under `.trae/skills`, then create one mirror Markdown document in `06-AI-Products` that explains the process in repository terms. Reuse the current card conventions instead of inventing a second format.

**Tech Stack:** Markdown, Git

---

### Task 1: Create The Formal Skill

**Files:**
- Create: `.trae/skills/ai-product-card-forge/SKILL.md`

**Step 1: Create the skill directory**

Run:

```bash
mkdir -p .trae/skills/ai-product-card-forge
```

Expected: skill directory exists.

**Step 2: Write `SKILL.md`**

The file must include:
- valid frontmatter
- concise description including when to invoke
- workflow instructions for URL -> product card generation

Expected: the workspace can discover the skill.

---

### Task 2: Create The Mirror Repository Doc

**Files:**
- Create: `06-AI-Products/ai-product-card-forge-skill.md`

**Step 1: Explain the skill in repository language**

Document:
- what the skill does
- required input
- output file pattern
- screenshot behavior
- quality boundaries

Expected: future readers can understand the workflow even without opening `.trae/skills`.

---

### Task 3: Align With Existing Conventions

**Files:**
- Read: `06-AI-Products/README.md`
- Read: existing Tictable card and screenshot asset conventions

**Step 1: Reuse the naming convention**

Ensure the skill explicitly follows:

```text
06-AI-Products/YYYY-MM-DD-<product-name>-产品提炼说明.md
```

**Step 2: Reuse the screenshot asset convention**

Ensure the skill explicitly follows:

```text
06-AI-Products/assets/<product-name>/
```

Expected: generated output remains consistent with the current repository.

---

### Task 4: Validate And Review

**Files:**
- Check: `.trae/skills/ai-product-card-forge/SKILL.md`
- Check: `06-AI-Products/ai-product-card-forge-skill.md`

**Step 1: Validate Markdown**

Open both files and verify:
- frontmatter is valid
- wording is clear
- instructions are actionable

Expected: files are readable and consistent.

**Step 2: Check git status**

Run:

```bash
git status --short
```

Expected: shows the new skill files plus existing changes.
