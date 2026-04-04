# AI Products Directory Implementation Plan

> **For Claude:** REQUIRED SUB-SKILL: Use superpowers:executing-plans to implement this plan task-by-task.

**Goal:** Create a new top-level `06-AI-Products` directory with a README that defines purpose, merge criteria, and a product card template.

**Architecture:** Keep the repository flat and low-friction. Add only a new numbered directory and its README, plus optionally link it from the root README.

**Tech Stack:** Markdown, Git

---

### Task 1: Create Directory Skeleton

**Files:**
- Create: `06-AI-Products/`

**Step 1: Create the directory**

Run:

```bash
mkdir -p 06-AI-Products
```

Expected: directory exists.

**Step 2: Verify git sees it (via README in next task)**

Note: Git does not track empty directories, so the next task adds a README.

---

### Task 2: Add `06-AI-Products/README.md`

**Files:**
- Create: `06-AI-Products/README.md`

**Step 1: Create the README with purpose + merge criteria + template**

Create the file with the following content:

```markdown
# 🧭 06-AI-Products (AI 产品卡片)

本目录用于沉淀“以学习拆解为主”的 AI 产品卡片：记录产品定位、核心能力、典型场景与我的判断，方便长期复盘与对比。

## 🚪 准入标准 (Merge Criteria)
* **值得持续学习**：产品本身有较强的通用价值/行业影响力，或对我的工作流有明确帮助。
* **结构化表达**：不是简单收藏链接，必须包含自己的总结与判断。
* **可复用收获**：至少有 1 条可借鉴的方法、交互、能力边界或产品机制。

## 🗂️ 卡片模板 (Card Template)
> 建议文件名：`<product-name>.md`（全小写，短横线分隔）

### TL;DR
一句话总结这个产品的定位与价值。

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
- Link:
```

**Step 2: Sanity check formatting**

Open the README and confirm headings and bullet formatting render correctly.

---

### Task 3: (Optional) Link From Root `README.md`

**Files:**
- Modify: `README.md`

**Step 1: Add the new directory to the core architecture list**

Add one line similar to existing items:

```markdown
* [`/06-AI-Products`](./06-AI-Products) - 以学习拆解为主的 AI 产品卡片（定位、能力、场景与个人判断）。
```

**Step 2: Verify links**

Click the link locally (or ensure relative path is correct).

---

### Task 4: Validate And Commit

**Files:**
- Commit: new directory + README (+ root README change if applied)

**Step 1: Check git status**

Run:

```bash
git status
```

Expected: shows new files.

**Step 2: Commit**

Run:

```bash
git add 06-AI-Products README.md
git add docs/plans/2026-04-03-ai-products-design.md docs/plans/2026-04-03-ai-products-implementation-plan.md
git commit -m "feat: add AI product cards directory"
```

Expected: commit created successfully.
