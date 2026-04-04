# HumanLayer / Writing a good CLAUDE.md

### TL;DR
这篇文章最有价值的点，不是教你“怎么堆更多规则”，而是提醒你把 `CLAUDE.md / AGENTS.md` 当作高杠杆的 onboarding context 来设计：越短、越通用、越能指路，通常越有效。

### 核心论点 (Key Arguments)
- **论点 1：LLM 是无状态的，`CLAUDE.md` 是全局 Onboarding 入口**。Agent 对你的代码库一无所知，根级说明文件应该回答 `WHAT / WHY / HOW`，而不是作为零散规则的堆砌场。
- **论点 2：指令数量越长，遵循质量越差（Less is more）**。当前前沿模型能稳定遵循 150-200 条指令，而工具本身的 System Prompt 已经占了约 50 条。规则越多，模型忽略关键信息的概率越大。
- **论点 3：拥抱渐进式披露（Progressive Disclosure）**。不要把所有细节都写在根文件里。应该把测试、规范、架构拆分到子文件中，在 `CLAUDE.md` 里充当“路由目录”，让 Agent 按需读取。
- **论点 4：别把 LLM 当昂贵的 Linter**。不要把代码风格检查交给 LLM，这会消耗大量上下文。应该使用确定性的 Linter/Formatter 配合 Git Hook 解决。

### 原文金句/关键片段 (Raw Highlights)
- *“As instruction count increases, instruction-following quality decreases uniformly... it doesn't simply ignore the newer instructions - it begins to ignore all of them uniformly.”* 
  - **点评**：这是很多人踩坑的原因——以为加一条规则只会影响局部，其实是在污染全局的指令遵循质量。
- *“Prefer pointers to copies. Don't include code snippets in these files if possible - they will become out-of-date quickly. Instead, include file:line references to point Claude to the authoritative context.”*
  - **点评**：这一条直接指向了 Context Engineering 的核心：给指针，不给拷贝。这也是我们为什么要建 `raw` 归档的原因。
- *“Never send an LLM to do a linter's job. LLMs are comparably expensive and incredibly slow compared to traditional linters and formatters.”*
  - **点评**：把确定性的工作还给确定性的工具。

### 我的洞察与延展 (My Insights)
- **洞察 1：根文件的本质是 Routing Layer**。这篇文章的思路和我们构建 `ai_forge` 的理念完全一致。我们的 `01-System-Rules` 就是在做 Routing，而具体的行动逻辑则下放给了 `02-Agent-Skills`（这就对应了文章说的 Progressive Disclosure）。
- **洞察 2：从静态文本到动态工具**。文章建议把细分规则拆成 markdown 让 agent 读取。但更进一步，像 Trae 这样的现代 IDE，其实可以通过 `Skill` (MCP) 的形式，不仅提供文档，还能提供执行边界。这也是为什么我们一定要把流程封装成 Skill，而不是纯文本规范。
- **洞察 3：“Less is more” 的反直觉性**。很多开发者在被 AI 坑了一次后，第一反应就是往 `rules` 里加一条限制。这会导致规则集变成“防御性补丁库”。这篇文章给了很好的理论支撑：要定期清理和合并规则，保持系统精简。

### 行动项 (Action Items)
- 定期审查 `01-System-Rules`，确保里面的条目是全局通用的。
- 坚持把具体任务的执行规范拆解为独立的 `Skill` 或 `Prompt-Engineering` 模板，避免污染根上下文。

### 参考与归档
- Link: https://www.humanlayer.dev/blog/writing-a-good-claude-md
- 归档: [2026-04-04-humanlayer-claude-raw.md](./raw/2026-04-04-humanlayer-claude-raw.md)
