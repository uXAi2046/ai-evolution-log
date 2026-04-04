# Tictable Card Implementation Plan

> **For Claude:** REQUIRED SUB-SKILL: Use superpowers:executing-plans to implement this plan task-by-task.

**Goal:** Add the first AI product insight card for `Tictable` under `06-AI-Products`, based only on visible product-page evidence plus clearly labeled judgment.

**Architecture:** Create one Markdown card file following the repository's AI product card template. Keep the structure stable, keep claims grounded, and use the "我的判断" and "可借鉴点" sections to express the insight layer.

**Tech Stack:** Markdown, Git

---

### Task 1: Confirm Card Structure

**Files:**
- Read: `06-AI-Products/README.md`

**Step 1: Read the card template**

Open:

```bash
sed -n '1,200p' 06-AI-Products/README.md
```

Expected: shows the standard product card structure.

**Step 2: Extract required sections**

Use these sections in the final card:

```markdown
### TL;DR
### 定位
### 核心能力
### 典型场景
### 我的判断
### 可借鉴点
### 参考
```

Expected: structure matches the directory convention.

---

### Task 2: Create `2026-04-03-tictable-产品提炼说明.md`

**Files:**
- Create: `06-AI-Products/2026-04-03-tictable-产品提炼说明.md`

**Step 1: Write the card with grounded claims**

Create the file using this structure:

```markdown
# Tictable

### TL;DR
一句话概括：Tictable 把“高性能数据交互体验”直接做成了产品卖点，值得持续关注。

### 定位
- 目标用户：
- 核心问题：
- 竞争/替代：

### 核心能力
- 能力 1：
- 能力 2：
- 能力边界：

### 典型场景
- 场景 1：
- 场景 2：

### 我的判断
- 适合我吗：
- 什么时候用：
- 关键风险/成本：

### 可借鉴点
- 借鉴点 1：
- 借鉴点 2：

### 参考
- https://www.tictable.com/?ref=producthunt
```

Expected: the card exists and follows the repository template.

**Step 2: Keep evidence and judgment separated**

Observed facts should stay in:
- `定位`
- `核心能力`
- `参考`

Interpretation should stay mainly in:
- `我的判断`
- `可借鉴点`

Expected: the card remains credible and reusable.

---

### Task 3: Validate Formatting

**Files:**
- Check: `06-AI-Products/2026-04-03-tictable-产品提炼说明.md`

**Step 1: Review Markdown headings and bullet layout**

Open the file and verify:
- headings render correctly
- bullets are consistent
- no fabricated claims slipped in

Expected: clean, readable card.

**Step 2: Run git status**

Run:

```bash
git status --short
```

Expected: shows the new product card plus existing planned files.

---

### Task 4: Commit When Worktree Is Clear

**Files:**
- Commit: `06-AI-Products/2026-04-03-tictable-产品提炼说明.md`
- Commit: plan docs for this card

**Step 1: Confirm no unrelated surprise changes need handling**

Run:

```bash
git status --short
```

Expected: only intended changes or already acknowledged unrelated files remain.

**Step 2: Commit**

Run:

```bash
git add '06-AI-Products/2026-04-03-tictable-产品提炼说明.md'
git add docs/plans/2026-04-03-tictable-card-design.md docs/plans/2026-04-03-tictable-card-implementation-plan.md
git commit -m "feat: add Tictable product insight card"
```

Expected: commit succeeds once the worktree situation is explicitly accepted.
