# 06-AI-Radars Refactoring Design

**Goal:** Evolve the `06-AI-Products` directory into `06-AI-Radars`, expanding its scope to handle products, articles, papers, and code repositories, while introducing a `raw/` archiving mechanism and multiple card templates.

## 1. Directory Evolution
- Rename `06-AI-Products` to `06-AI-Radars`.
- Update the root `README.md` to reflect this change.
- Create `06-AI-Radars/raw/` to store untouched, original source material before synthesis.

## 2. Card Templates Design
The `06-AI-Radars/README.md` will now define two distinct templates:

### Template A: Product Teardown (产品拆解卡)
For SaaS, tools, and platforms.
- TL;DR
- 定位 (Positioning)
- 核心能力 (Core Capabilities)
- 典型场景 (Use Cases)
- 我的判断 (My Judgments)
- 可借鉴点 (Borrowable Ideas)
- 截图观察 (Screenshots - optional)
- 参考与归档 (Links & Raw path)

### Template B: Method/Paper Note (方法/论文笔记)
For blog posts, papers, and methodology repositories.
- TL;DR
- 核心论点 (Key Arguments - what the text actually says)
- 原文金句/关键片段 (Raw Highlights - exact quotes + why they matter)
- 我的洞察与延展 (My Insights - subjective interpretation & connection to existing knowledge)
- 行动项 (Action Items - what to change right now)
- 参考与归档 (Links & Raw path)

## 3. Migration of Existing Cards
- **Tictable**: Moves to `06-AI-Radars`, stays as Template A (Product). Add a dummy/empty raw file reference for completeness.
- **HumanLayer CLAUDE.md**: Moves to `06-AI-Radars`, rewritten into Template B (Method). The text will be restructured to explicitly quote the source and separate the user's insights. Add the actual text content into the `raw/` directory.

## 4. Skill Upgrade
- Deprecate `ai-product-card-forge`.
- Create `ai-radar-forge` in `.trae/skills/`.
- The new skill MUST:
  1. Fetch the URL.
  2. Save the raw content to `06-AI-Radars/raw/YYYY-MM-DD-<slug>-raw.md`.
  3. Decide whether Template A or Template B fits best.
  4. Generate the structured card, linking to the `raw` file in the "参考与归档" section.
