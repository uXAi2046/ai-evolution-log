---
name: "ai-product-card-forge"
description: "Creates AI product insight cards from a public URL. Invoke when the user wants a product card, teardown, or ongoing product observation note from a website."
---

# AI Product Card Forge

Turn a public product URL into a repository-ready AI product card under `06-AI-Products`.

## When To Invoke

Invoke this skill when the user:
- gives a product website URL and wants a product card
- wants an AI product teardown or insight note
- wants to track or learn a new AI product using the repository format
- wants screenshots added as evidence for a product card

Do not invoke this skill for:
- deep technical code review of a codebase
- products that require private login before any public information is visible
- requests that are only about market research without producing a card file

## Default Behavior

Unless the user specifies otherwise, follow these defaults:
- output language: Chinese
- technical terms: preserve English terminology where appropriate
- card style: insight-heavy but evidence-grounded
- screenshots: include them when the page has clear visual evidence and tooling is available
- file naming: `YYYY-MM-DD-<product-name>-产品提炼说明.md`

## Required Inputs

- product URL

Optional inputs:
- preferred skill invocation name in the conversation
- whether to include screenshots
- tone preference (`standard` or `insight-heavy`)
- custom filename hint

## Output Contract

Primary output:
- `06-AI-Products/YYYY-MM-DD-<product-name>-产品提炼说明.md`

Optional screenshot assets:
- `06-AI-Products/assets/<product-name>/...`

If screenshots are added, embed them in the card with short observation bullets.

## Repository Conventions

Before writing, inspect:
- `06-AI-Products/README.md`
- one existing card in `06-AI-Products/`

Follow these conventions:
- keep facts and judgments separated
- avoid unsupported claims
- prefer structured sections over long prose
- use relative image paths for screenshots

## Standard Card Structure

Use this structure unless the repository convention changes:

```markdown
# <Product Name>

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

### 截图观察
- Optional

### 参考
- <URL>
```

## Workflow

1. Read the product page from the provided URL.
2. Extract only visible and supportable product signals.
3. Ask at most one high-value clarification question if a decision meaningfully affects output.
4. Decide a product slug for filenames.
5. Draft an insight-heavy card that stays grounded in evidence.
6. If screenshots are requested or clearly valuable:
   - capture 1-3 high-signal screenshots
   - save them under `06-AI-Products/assets/<product-name>/`
   - embed them in `### 截图观察`
7. Save the final card using the dated filename convention.
8. Validate Markdown formatting and image paths.

## Screenshot Guidance

Prefer screenshots that prove one of these:
- positioning
- product value proposition
- notable UI/workflow
- differentiating capability

Avoid:
- too many repetitive screenshots
- screenshots with little analytical value
- fabricating interpretations beyond what the image shows

## Quality Bar

The final card must:
- be concise and structured
- clearly separate observed facts from personal judgment
- avoid fabricated product capabilities
- explain why the product is worth learning or tracking
- match the repository naming and asset conventions

## Example Invocation

User:

```text
Use ai-product-card-forge for https://example.com
```

Expected outcome:
- inspect `06-AI-Products` conventions
- read the page
- generate a dated product card
- optionally add screenshots if they materially improve the card
