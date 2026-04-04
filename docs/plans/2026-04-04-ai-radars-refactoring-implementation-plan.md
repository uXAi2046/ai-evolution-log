# 06-AI-Radars Implementation Plan

> **For Claude:** REQUIRED SUB-SKILL: Use superpowers:executing-plans to implement this plan task-by-task.

**Goal:** Refactor the existing AI product cards into an `06-AI-Radars` directory, implement `raw/` archiving, introduce multi-format templates, and update the Skill.

**Architecture:** We are shifting from a strict product-teardown structure to a more flexible "signal processing" structure capable of handling articles, papers, tools, and repositories, with raw content snapshots.

**Tech Stack:** Markdown, Git, Trae Tools

---

### Task 1: Rename Directory and Update Root

**Files:**
- Move: `06-AI-Products/` to `06-AI-Radars/`
- Modify: `README.md`

**Step 1: Execute the rename**
Run:
```bash
mv 06-AI-Products 06-AI-Radars
```
Expected: Directory is renamed successfully.

**Step 2: Update the root README.md**
Edit the root `README.md` to change `06-AI-Products` to `06-AI-Radars` and adjust its description to include "技术文章 有意思的产品 论文 代码仓库或者 数据集 等等".

---

### Task 2: Create Raw Directory and Update AI-Radars README

**Files:**
- Create: `06-AI-Radars/raw/`
- Modify: `06-AI-Radars/README.md`

**Step 1: Create the directory**
Run:
```bash
mkdir -p 06-AI-Radars/raw
```
Expected: The directory is created.

**Step 2: Update the directory README.md**
Rewrite `06-AI-Radars/README.md` to:
- Explain the new scope (products, articles, papers).
- Define the `raw/` archiving mechanism.
- Present the two templates: Template A (Product) and Template B (Method/Paper).
- Update the Skill reference from `ai-product-card-forge` to `ai-radar-forge`.

---

### Task 3: Refactor the Tictable Card

**Files:**
- Move/Rename: `06-AI-Radars/2026-04-03-tictable-产品提炼说明.md` to `06-AI-Radars/2026-04-03-tictable-产品洞察.md` (or keep original naming convention but update links). Let's use `2026-04-03-tictable-产品洞察.md` for cleaner naming.
- Create: `06-AI-Radars/raw/2026-04-03-tictable-raw.md`

**Step 1: Rename the file and create the raw placeholder**
Run:
```bash
mv 06-AI-Radars/2026-04-03-tictable-产品提炼说明.md 06-AI-Radars/2026-04-03-tictable-产品洞察.md
echo "Raw content from https://www.tictable.com/?ref=producthunt" > 06-AI-Radars/raw/2026-04-03-tictable-raw.md
```
Expected: The files are prepared.

**Step 2: Update the Tictable Card Content**
Edit the card to include the new "参考与归档" section, pointing to the `raw/` file and the original URL. Update image paths if necessary (they should still be relative to the file).

---

### Task 4: Refactor the HumanLayer CLAUDE.md Card

**Files:**
- Move/Rename: `06-AI-Radars/2026-04-04-humanlayer-claude-md-方法洞察说明.md` to `06-AI-Radars/2026-04-04-humanlayer-claude-方法笔记.md`
- Create: `06-AI-Radars/raw/2026-04-04-humanlayer-claude-raw.md`

**Step 1: Save the raw content**
Write the raw text of the article (or a representative summary if too long) into `06-AI-Radars/raw/2026-04-04-humanlayer-claude-raw.md`.

**Step 2: Rewrite the HumanLayer Card**
Edit the card to match Template B (Method/Paper Note):
- TL;DR
- 核心论点 (Key Arguments)
- 原文金句/关键片段 (Raw Highlights)
- 我的洞察与延展 (My Insights)
- 行动项 (Action Items)
- 参考与归档 (Links & Raw path)

This addresses the user's feedback: "缺少了对原文核心内容的摘录和洞察".

---

### Task 5: Upgrade the Skill

**Files:**
- Move: `.trae/skills/ai-product-card-forge/` to `.trae/skills/ai-radar-forge/`
- Modify: `.trae/skills/ai-radar-forge/SKILL.md`
- Rename/Modify: `06-AI-Radars/ai-product-card-forge-skill.md` to `06-AI-Radars/ai-radar-forge-skill.md`

**Step 1: Rename the directories and files**
Run:
```bash
mv .trae/skills/ai-product-card-forge .trae/skills/ai-radar-forge
mv 06-AI-Radars/ai-product-card-forge-skill.md 06-AI-Radars/ai-radar-forge-skill.md
```
Expected: The files are in place.

**Step 2: Rewrite the Skill Definitions**
Update both files to:
- Rename the skill to `ai-radar-forge`.
- Instruct the skill to first save the fetched content to `06-AI-Radars/raw/YYYY-MM-DD-<slug>-raw.md`.
- Instruct the skill to choose the appropriate template (Product vs Method/Paper) based on the URL content.
- Ensure the "参考与归档" section correctly links to the raw file.

---

### Task 6: Cleanup and Verification

**Files:**
- All changed files

**Step 1: Verify Markdown and Links**
Run diagnostics or manually check that all relative links (especially the `assets/` for Tictable and the `raw/` paths) are correct.

**Step 2: Commit**
```bash
git add .
git commit -m "refactor: upgrade AI-Products to AI-Radars with multi-template support and raw archiving"
```
Expected: A clean, well-structured commit containing the new architecture.
