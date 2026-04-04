# Agent Skills 实战指南：从想法到 PoC 的全流程攻略

本指南旨在帮助开发者利用 **Agent Skills（技能）** 体系，高效完成从**需求分析**、**产品设计**到**代码落地**的全过程。

---

## 📚 一、Skill 体系概览

Agent Skills 覆盖了软件开发的各个环节。为了高效协作，我们将核心 Skill 按功能领域分类：

| 分类 | 核心 Skill | 适用场景 |
| :--- | :--- | :--- |
| **🧠 规划与分析** | **`brainstorming`** | 需求澄清、功能构思、产品骨架设计（必用） |
| | `writing-plans` | 将设计转化为具体的实施步骤计划 |
| **🎨 设计与原型** | **`artifacts-builder`** | 快速生成高保真、可交互的 HTML/React 原型（Demo 神器） |
| | `ui-ux-pro-max` | 查询 UI/UX 最佳实践、设计灵感 |
| | `web-design-guidelines` | 检查设计规范（响应式、无障碍、视觉层级） |
| **💻 开发与落地** | **`frontend-design`** | 编写生产级前端代码，注重设计美感 |
| | `javascript-typescript` | 处理复杂的 JS/TS 逻辑、后端接口定义 |
| | `llm-application-dev` | 集成 AI 模型、Prompt 工程、RAG 功能 |
| **✅ 验证与交付** | **`verification-before-completion`** | 任务提交前的自动化运行检查与验证 |

---

## 🚀 二、实战教程：打造一个“AI 个人目标助手” PoC

本节演示如何通过**组合拳**，在极短时间内完成一个概念验证（PoC）。

**案例目标**：开发一个简单的 Web 应用，用户输入年度目标，AI 自动拆解为季度关键结果（Key Results）。

### 🟢 阶段 1：骨架与定义 (Idea -> Structure)

**目标**：明确产品功能架构，产出设计大纲。
**核心 Skill**：`brainstorming`

> **User 指令**：
> "调用 `brainstorming`，我想做一个 AI 个人目标助手，帮我梳理一下核心功能和信息架构。"

**Skill 交互流**：
1.  **AI 提问**：目标用户是谁？是简单的 To-Do 还是复杂的 OKR 体系？
2.  **User 回答**：面向个人开发者，采用轻量级 OKR。
3.  **AI 建议**：推荐包含三个模块：目标设定（Objective）、AI 拆解（Key Results Generation）、进度追踪（Dashboard）。
4.  **产出**：生成一份 `design.md`，包含功能列表和数据结构定义。

### 🟡 阶段 2：原型与交互 (Structure -> Prototype)

**目标**：将文字骨架转化为可视化的、可交互的高保真原型。
**核心 Skill**：`artifacts-builder`

> **User 指令**：
> "基于刚才确定的架构，调用 `artifacts-builder` 生成一个高保真的交互原型。
> 包含：
> 1. 首页：展示当前 OKR 的仪表盘。
> 2. 创建页：输入目标，点击按钮后模拟 AI 拆解出 3 个关键结果。
> 风格要求：现代简约，使用 Tailwind CSS。"

**Skill 动作**：
*   AI 会生成一个单页应用（SPA）的 Artifact。
*   它会自动使用 React + shadcn/ui 组件库构建界面。
*   它会模拟“AI 拆解”的过程（前端 Mock 数据），让您能点击体验完整流程。

*(💡 Tip: 此时如果对布局不满意，可以调用 `web-design-guidelines` 让 AI 优化间距和排版。)*

### 🔵 阶段 3：落地与智能化 (Prototype -> PoC)

**目标**：接入真实逻辑，让应用“活”过来。
**核心 Skill**：`llm-application-dev` + `frontend-design`

> **User 指令**：
> "原型体验不错。现在调用 `llm-application-dev`，将模拟的拆解功能替换为真实的 OpenAI API 调用。请帮我写好 Prompt，让它能根据目标生成 SMART 原则的关键结果。"

**Skill 动作**：
*   AI 配置 LLM 环境。
*   编写 Prompt 模板（例如："作为 OKR 专家，请将目标 '{input}' 拆解为..."）。
*   修改前端代码，对接真实的流式接口。

### 🟣 阶段 4：验证与演示 (The Final Check)

**目标**：确保演示时不翻车。
**核心 Skill**：`verification-before-completion`

> **User 指令**：
> "准备演示了，调用 `verification-before-completion` 检查一下代码是否有 Lint 错误，并确认 build 能通过。"

**Skill 动作**：
*   运行 `npm run lint` / `npm run build`。
*   报告潜在问题并自动修复。

---

## 💡 三、最佳实践 Tips

1.  **不要跳过 Brainstorming**：即使是 Demo，花 5 分钟厘清结构也能避免后续 1 小时的返工。
2.  **区分 Artifacts 与 Production**：
    *   做 **演示/一次性原型** -> 用 `artifacts-builder`（快，视觉效果好，但代码可能耦合）。
    *   做 **长期项目/正式功能** -> 用 `frontend-design` + `javascript-typescript`（结构更清晰，利于维护）。
3.  **善用 Skill 组合**：不要试图用一个 Skill 做完所有事。让“设计专家”做设计，让“测试专家”做验证。
4.  **保持上下文**：在同一个 Session 中连续调用不同 Skill，它们会共享之前的上下文（如 PRD 文档、文件结构），无需重复输入。

---

## 📝 附录一：标准产品开发流程的 Skill 映射

如果您处于正规的团队开发流程中，请参考以下映射表：

1.  **产品骨架/架构**：`brainstorming` (主导) + `ui-ux-pro-max` (参考)
2.  **交互/UI 设计**：`artifacts-builder` (原型) + `web-design-guidelines` (规范)
3.  **PRD/技术评审**：`writing-plans` (写文档) + `brainstorming` (技术预审)
4.  **正式编码**：`frontend-design` (前端) + `javascript-typescript` (后端/逻辑)
5.  **测试验收**：`verification-before-completion` (自测) + `requesting-code-review` (提审)

---

## 🔍 附录二：全量 Skills 清单与同质化分析

为了帮助您更全面地了解 Agent Skills 的能力边界，以下是对当前已安装的所有 Skill 的深度解析与对比。

### 1. Skill 全景分类

| 领域 | Skill 名称 | 核心能力 |
| :--- | :--- | :--- |
| **🛠️ 开发工作流** | `verification-before-completion` | 提交前的最后一道防线（Lint/Test/Build） |
| | `requesting-code-review` | 提交代码审查 |
| | `receiving-code-review` | 处理审查反馈 |
| | `finishing-a-development-branch` | 分支合并与收尾 |
| | `using-git-worktrees` | 多任务并行开发的环境隔离 |
| | `dispatching-parallel-agents` | 并行分发独立任务 |
| | `test-driven-development` | TDD 开发模式支持 |
| **🎨 前端与设计** | `artifacts-builder` | **[Demo 神器]** 生成独立、复杂的 HTML 原型 |
| | `frontend-design` | **[生产主力]** 生成高质量、工程化的前端组件代码 |
| | `ui-ux-pro-max` | 设计数据库与灵感检索 |
| | `web-design-guidelines` | 设计规范检查（无障碍、响应式） |
| **📋 规划与架构** | `brainstorming` | **[起点]** 需求分析与方案推导 |
| | `writing-plans` | 编写详细实施计划 |
| | `executing-plans` | 按步骤执行计划 |
| | `subagent-driven-development` | 基于子 Agent 的任务拆解与执行 |
| **🧠 专项能力** | `javascript-typescript` | JS/TS 深度开发支持 |
| | `llm-application-dev` | AI 应用开发（RAG/Prompt） |
| | `code-documentation` | 编写技术文档 |
| **⚙️ Meta/管理** | `skill-creator` | 创建新 Skill |
| | `writing-skills` | 编辑与维护 Skill |
| | `using-superpowers` | Skill 使用引导 |

### 2. 同质化 Skill 辨析与选择指南

部分 Skill 在功能上存在交集，以下是基于场景的**选择建议**：

#### 🆚 `artifacts-builder` vs `frontend-design`
*   **重叠点**：都生成前端代码。
*   **关键区别**：
    *   `artifacts-builder` 生成的是**独立的演示文件 (Artifacts)**，适合做 Demo、原型、一次性展示。它像一个“3D 打印机”，快速出成品。
    *   `frontend-design` 生成的是**项目代码**，适合集成到现有工程中，注重代码复用和维护性。它像一个“建筑师”，构建大厦的一部分。
*   **如何选**：**做 Demo 选 Artifacts，做产品选 Frontend Design。**

#### 🆚 `skill-creator` vs `writing-skills`
*   **重叠点**：都涉及 Skill 的创建。
*   **关键区别**：
    *   `skill-creator` 是专用的**创建向导**，引导性强。
    *   `writing-skills` 是通用的**编辑器**，适合修改、调试现有 Skill。
*   **如何选**：**从零新建用 Creator，修改维护用 Writing。**

#### 🆚 `executing-plans` vs `subagent-driven-development`
*   **重叠点**：都用于执行计划。
*   **关键区别**：
    *   `executing-plans` 适合线性、强依赖的任务。
    *   `subagent-driven-development` 适合可以并行、模块化拆解的复杂任务。
*   **如何选**：**简单任务流用 Executing，复杂/并行任务用 Subagent。**
