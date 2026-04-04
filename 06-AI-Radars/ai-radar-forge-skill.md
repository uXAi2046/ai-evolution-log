---
name: "ai-radar-forge"
description: "Creates AI insight cards from a public URL. Supports products, articles, papers, and repos. Archives raw content automatically. Invoke when the user wants to track a new AI signal."
---

# AI Radar Forge

Turn a public URL into a repository-ready insight card under `06-AI-Radars`. This skill automatically archives the raw content and chooses the best template based on the URL type.

## When To Invoke

Invoke this skill when the user:
- gives a URL (product, article, paper, or repo) and wants a structured card.
- wants to track or learn a new AI signal using the repository format.
- explicitly mentions "ai-radar-forge" or adding something to the radar.

## Default Behavior

- output language: Chinese (technical terms preserved in English)
- archiving: MUST save the raw content snapshot first.
- template selection: dynamically choose between Product (Template A) and Method/Paper (Template B).
- screenshots: include them for products if they provide clear visual evidence.
- file naming: `YYYY-MM-DD-<slug>-<类型>.md` (e.g., `-产品洞察.md`, `-方法笔记.md`, `-论文拆解.md`).

## Required Inputs

- Target URL

## Output Contract

Primary outputs (MUST generate both):
1. **Raw Archive**: `06-AI-Radars/raw/YYYY-MM-DD-<slug>-raw.md`
2. **Structured Card**: `06-AI-Radars/YYYY-MM-DD-<slug>-<类型>.md`

Optional outputs:
- Screenshot assets: `06-AI-Radars/assets/<slug>/...`

## Workflow

1. **Read `06-AI-Radars/README.md`** to understand the latest templates and conventions.
2. **Fetch Content**: Read the provided URL.
3. **Archive Raw**: Save the full text (or a highly detailed summary if too large) to the `raw/` directory immediately.
4. **Determine Type**: Is this a SaaS/Tool (Product) or an Article/Paper/Repo (Method/Note)?
5. **Draft Card**: Use the corresponding template (A or B) from the README.
6. **Extract & Synthesize**:
   - For Template B (Methods/Papers), ensure the `Raw Highlights` are exact quotes, and `My Insights` are purely analytical extensions.
   - For Template A (Products), keep claims grounded in visible evidence.
7. **Link Archiving**: Ensure the "参考与归档" section of the card correctly links to the `raw/` file created in Step 3.
8. **Screenshots (Optional)**: If it's a product and visuals add value, capture and embed them.
9. **Save & Validate**: Write the final card to disk and check Markdown links.

## Quality Bar

- The `raw/` file must exist before the card is considered complete.
- The card must strictly separate "what the source says" (Highlights/Arguments) from "what I think" (Insights/Judgments).
- Do not fabricate capabilities or over-extrapolate without evidence.
