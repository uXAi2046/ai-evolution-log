# 🧠 01-System-Rules (系统级规则)

本目录存放各类 AI 工具、IDE 插件以及自定义 Bot 的**全局初始化指令 (System Prompts/Rules)**。它们决定了 AI 的“人格”、“底线”和“默认行为模式”。

## 🚪 准入标准 (Merge Criteria)
* **全局约束性**：能约束 AI 在较长上下文中的表现，而非单次问答。
* **环境特异性**：针对特定工具（如 Claude Code, Qoder, Cursor）或特定运行环境调优过的配置文件。

## 💡 示例用例
* ✅ **入库标准**：强制规定 AI 在处理 Java 项目报错时，必须优先索要并分析 Redis 事务的 Stack Trace 的 `.cursorrules` 文件。
