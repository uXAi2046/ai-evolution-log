# AI Products Directory Design

**Goal:** Add a dedicated top-level directory for learning-oriented AI product cards, distinct from macro insights and technical assets.

## Context

The repository currently uses a flat, numbered top-level structure:
- `01-System-Rules`
- `02-Agent-Skills`
- `03-Prompt-Engineering`
- `04-Snippets-and-Scripts`
- `05-Insights`

Each directory has a focused scope and its own `README.md` that defines purpose and merge criteria.

## Decision

Create a new top-level directory:

`06-AI-Products`

This directory is for learning and structured product understanding, not for ongoing news tracking.

## Why This Option

Compared with placing product notes under `05-Insights`, a dedicated directory keeps two different knowledge layers separate:
- `05-Insights`: trend analysis, strategy, business models, capability boundaries
- `06-AI-Products`: product-focused learning cards

Compared with a heavier name such as `06-Product-Teardowns`, `06-AI-Products` better fits lightweight product cards and preserves room for later expansion.

## Initial Scope

The first version should stay intentionally small:
- Create `06-AI-Products/`
- Add `06-AI-Products/README.md`

No extra subdirectories are required yet.

## Content Model

Primary unit: one product card per AI product.

Recommended card content:
- Product positioning
- Core capabilities
- Typical use cases
- Personal judgment
- Borrowable ideas

## Naming Guidance

Keep filenames simple and low-friction, for example:
- `chatgpt.md`
- `cursor.md`
- `perplexity.md`

## Merge Criteria

Entries should meet these standards:
- Product relevance: the product is worth sustained learning or observation
- Structured takeaway: the card records reusable understanding, not just raw links
- Personal value: the note contains personal judgment or lessons worth revisiting

## Non-Goals

This directory does not initially aim to:
- track all product release news
- store random bookmarks without synthesis
- duplicate macro-level insight documents already better suited for `05-Insights`

## Success Criteria

The change is successful if:
- the repository gains a clear place for AI product learning cards
- the new directory is consistent with existing naming and README conventions
- future product notes can be added with minimal friction
