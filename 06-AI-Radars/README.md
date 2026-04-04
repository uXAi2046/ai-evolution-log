# 06-AI-Radars (AI 雷达)

本目录用于沉淀“有价值的 AI 技术信号”，包含：技术文章、有趣的产品、论文、开源代码仓库或数据集。它通过结构化卡片与 Raw 内容归档机制，帮助我建立长期的知识与认知弹药库。

## 🚪 准入标准 (Merge Criteria)
* **值得持续学习**：内容本身有较强的通用价值、行业影响力，或对我的工作流有明确帮助。
* **结构化表达**：不是简单收藏链接，必须包含自己的洞察、总结与判断。
* **数据快照存档**：重要内容必须将原始文本（Raw）存入 `raw/` 目录，防丢失，并作为提炼卡片的底层依据。

## 🗂️ 卡片模板 (Card Templates)
根据收录对象不同，推荐使用以下两种模板。

### 模板 A：产品拆解卡 (Product Teardown)
> 适用：AI SaaS、工具、平台等
> 文件命名：`YYYY-MM-DD-<slug>-产品洞察.md`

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

### 截图观察 (Optional)
- 截图引用与一句话点评

### 参考与归档
- Link: <URL>
- 归档: [raw/YYYY-MM-DD-<slug>-raw.md](./raw/YYYY-MM-DD-<slug>-raw.md)
```

### 模板 B：方法/论文笔记 (Method / Paper Note)
> 适用：技术博客、论文、代码库核心逻辑等
> 文件命名：`YYYY-MM-DD-<slug>-方法笔记.md` 或 `...-论文拆解.md`

```markdown
# <Article/Paper/Repo Name>

### TL;DR
一句话总结这篇内容的绝对核心价值。

### 核心论点 (Key Arguments)
- 论点 1：原文讲了什么
- 论点 2：原文讲了什么
- 论点 3：原文讲了什么

### 原文金句/关键片段 (Raw Highlights)
- “直接摘录原文最能体现思路的一两句话。” —— 为什么摘这句（一句话点评）

### 我的洞察与延展 (My Insights)
- 洞察 1：这个观点如何影响我现有的认知或工作流？
- 洞察 2：它的局限性在哪里？
- 洞察 3：有没有其他类似理念的印证？

### 行动项 (Action Items)
- 我马上能用到哪里？（如：修改某个提示词、调整某个系统架构）

### 参考与归档
- Link: <URL>
- 归档: [raw/YYYY-MM-DD-<slug>-raw.md](./raw/YYYY-MM-DD-<slug>-raw.md)
```

## ⚡ Skill 调用
我配置了专用的自动化工具：`ai-radar-forge`。

你可以通过以下指令，一键把公开网页转化为本地归档与结构化卡片：
```text
ai-radar-forge + URL
```
或者：
```text
用 ai-radar-forge 读取这个 URL，并帮我生成洞察卡：https://example.com
```

*Skill 的详细实现与流程镜像见：[`ai-radar-forge-skill.md`](./ai-radar-forge-skill.md)*