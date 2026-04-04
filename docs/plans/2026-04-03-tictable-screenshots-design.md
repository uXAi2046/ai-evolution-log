# Tictable Screenshots Design

**Goal:** Add visual evidence to the first Tictable insight card so the written analysis is supported by dated screenshots of key product messaging.

## Context

The first Tictable card already exists and captures product positioning, performance framing, and reusable product lessons.

The next improvement is to add screenshots as a lightweight evidence layer rather than turning the card into a visual archive.

## Decision

Store screenshots under:

`06-AI-Products/assets/tictable/`

And add a new section to the card:

`### 截图观察`

## Screenshot Scope

The user chose a multi-screenshot approach. The first version should therefore include the most insight-dense sections:
- homepage hero
- `Visualize your data. In 120 FPS`
- `Automatic reports`

## Why This Scope

This set captures three complementary product signals:
- brand positioning
- performance as product value
- continuity of value through reporting

Together they support a better product judgment than a single homepage screenshot.

## Writing Direction

Each screenshot should be followed by one short observation:
- what the image proves
- why that matters for the product thesis

The commentary should stay concise and avoid repeating the whole card.

## Success Criteria

The change is successful if:
- screenshots are stored inside the repository
- the card remains readable
- each image has one useful observation
- the screenshots strengthen, rather than distract from, the product insight
