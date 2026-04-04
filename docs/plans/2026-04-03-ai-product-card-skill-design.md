# AI Product Card Skill Design

**Goal:** Create a reusable skill that turns a product URL into a repository-ready AI product card using the workflow already proven in `06-AI-Products`.

## Context

The repository now has a working pattern for AI product cards:
- top-level directory: `06-AI-Products`
- dated filename convention for cards
- per-product screenshot assets
- structured sections for product understanding and judgment

The user wants to reuse this process in future with only:
- a skill name
- a URL

## Decision

Create a formal workspace skill:

`.trae/skills/ai-product-card-forge/SKILL.md`

And also create a mirror process document inside:

`06-AI-Products/ai-product-card-forge-skill.md`

This gives both:
- executable skill discovery
- visible business-side documentation in the repository

## Skill Responsibility

The skill should guide the agent to:
- read the product URL
- ground claims in visible public information
- produce a structured product card in Chinese
- use English for technical terms when appropriate
- apply the dated filename convention
- optionally capture and embed screenshots when useful
- keep facts and judgments clearly separated

## Inputs

Minimum required input:
- product URL

Optional inputs:
- whether screenshots should be captured
- desired card tone (standard / insight-heavy)
- custom filename hint if needed

## Outputs

Primary output:
- `06-AI-Products/YYYY-MM-DD-<product-name>-产品提炼说明.md`

Optional output:
- `06-AI-Products/assets/<product-name>/...`

Secondary output:
- mirror explanation doc under `06-AI-Products`

## Core Workflow

1. Inspect the existing `06-AI-Products` conventions
2. Read the target URL
3. Extract visible product signals
4. Ask at most one high-value clarification if needed
5. Draft the card structure
6. Add screenshot evidence when requested or clearly valuable
7. Save the card using the naming convention
8. Keep unsupported claims out

## Boundaries

The skill should not:
- fabricate features not visible on the page
- overstate market position without evidence
- turn a thin landing page into a fake deep teardown

## Success Criteria

The skill is successful if:
- future runs need only a skill invocation plus a URL
- generated cards stay consistent with current repository conventions
- screenshot assets and card files follow the same stable layout
