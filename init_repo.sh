#!/bin/bash

echo "🚀 正在当前目录下初始化 AI-Evolution-Log 结构..."

# 1. 创建子目录
mkdir -p 01-System-Rules
mkdir -p 02-Agent-Skills
mkdir -p 03-Prompt-Engineering
mkdir -p 04-Snippets-and-Scripts
mkdir -p 05-Insights

# 2. 生成根目录 README.md
cat << 'EOF' > README.md
# 🛸 AI Evolution Log (AI 进化日志)

> 记录一个传统软件开发者向 AI Native 演进的真实轨迹。这里沉淀了经过实战检验的代码、规则与思考。

## 📖 定位与核心理念
本仓库是我的“数字工作台”与“弹药库”，用于记录在代码开发、系统运维、智能体构建及内容创作过程中的高优资产。

**维护原则 (The Evolution Philosophy)：**
1. **Rule Over Prompt:** 追求系统性的 Rule 与 Schema，而非碎片化的对话。
2. **Low Friction:** 保持扁平化目录，降低记录阻力，有 Bug 就修，过时就废弃 (Deprecate)。
3. **Tested Only:** 所有进入此仓库的资产，必须经过真实场景的“压力测试”并证明其稳定性。

## 📂 核心架构
* [`/01-System-Rules`](./01-System-Rules) - IDE 辅助与 Bot 的全局大脑设定。
* [`/02-Agent-Skills`](./02-Agent-Skills) - 赋予 AI 行动能力的工具接口定义（Function Calling / MCP）。
* [`/03-Prompt-Engineering`](./03-Prompt-Engineering) - 针对特定任务（代码重构、文学/艺术创作）的上下文指令。
* [`/04-Snippets-and-Scripts`](./04-Snippets-and-Scripts) - AI 辅助生成的底层运维脚本与高复用代码片段。
* [`/05-Insights`](./05-Insights) - 关于前沿技术（如 GEO）与商业模式的推演复盘。
EOF
echo "✅ 根目录 README.md 创建成功"

# 3. 生成 01-System-Rules README.md
cat << 'EOF' > 01-System-Rules/README.md
# 🧠 01-System-Rules (系统级规则)

本目录存放各类 AI 工具、IDE 插件以及自定义 Bot 的**全局初始化指令 (System Prompts/Rules)**。它们决定了 AI 的“人格”、“底线”和“默认行为模式”。

## 🚪 准入标准 (Merge Criteria)
* **全局约束性**：能约束 AI 在较长上下文中的表现，而非单次问答。
* **环境特异性**：针对特定工具（如 Claude Code, Qoder, Cursor）或特定运行环境调优过的配置文件。

## 💡 示例用例
* ✅ **入库标准**：强制规定 AI 在处理 Java 项目报错时，必须优先索要并分析 Redis 事务的 Stack Trace 的 `.cursorrules` 文件。
EOF

# 4. 生成 02-Agent-Skills README.md
cat << 'EOF' > 02-Agent-Skills/README.md
# 🛠️ 02-Agent-Skills (智能体技能与工具)

本目录存放赋予 AI 大模型“行动能力”的工具定义（Tools / Function Calling / MCP Server）。这里定义了 AI 与外部世界交互的接口契约。

## 🚪 准入标准 (Merge Criteria)
* **结构化契约**：必须包含清晰的 Schema 定义（JSON/YAML）以及对应的执行逻辑描述。
* **防御性编程**：必须包含权限边界控制和异常处理规则，防止 Agent 失控。

## 💡 示例用例
* ✅ **入库标准**：
  * **[强制规范]** YAML 工具配置文件模板：内部明确约定 `model_name` 参数必须修改为真实的具体版本，**绝对不要使用 `gpt*` 等泛指代词**，以防止运行时路由穿透。
EOF

# 5. 生成 03-Prompt-Engineering README.md
cat << 'EOF' > 03-Prompt-Engineering/README.md
# 💬 03-Prompt-Engineering (提示词工程)

本目录存放具体任务级别的 Prompt 模板和 Few-Shot 示例。这里的资产是解决某一类**特定输入到输出转化**的“函数”。

## 🚪 准入标准 (Merge Criteria)
* **参数化设计**：提示词必须留有清晰的变量位（如 `[输入代码]`、`[角色性格]`），具备高复用性。
* **稳定性验证**：必须能抵抗大模型的随机性，能够稳定输出预期格式和风格。

## 💡 示例用例
* ✅ **入库标准**：
  * 经过参数微调，能稳定生成“新文人画”风格或特定 Q 版表情包的绘画提示词库。
  * 包含详细世界观设定的长篇小说/爽文架构推演模板。
EOF

# 6. 生成 04-Snippets-and-Scripts README.md
cat << 'EOF' > 04-Snippets-and-Scripts/README.md
# ⚙️ 04-Snippets-and-Scripts (自动化与脚本)

本目录沉淀**传统软件工程资产**。主要存放由 AI 辅助生成、解释或优化的，且在真实环境跑通的脚本、配置和代码片段。

## 🚪 准入标准 (Merge Criteria)
* **独立可执行**：代码片段应尽量减少对庞大外部工程的依赖，能快速复制使用。
* **含 AI 协作上下文**：代码注释中建议保留“AI 提示思路”或“解决的核心 Bug 描述”。

## 💡 示例用例
* ✅ **入库标准**：
  * Linux 服务器上一键配置 Swap 分区的自动化 Bash 脚本。
  * 我的 VPN 客户端的配置页面备份与核心路由 YAML 模板。
EOF

# 7. 生成 05-Insights README.md
cat << 'EOF' > 05-Insights/README.md
# 🔬 05-Insights (观察与复盘)

本目录是关于技术演进、商业模式以及模型能力边界的“思考笔记”。

## 🚪 准入标准 (Merge Criteria)
* **深度与逻辑**：必须有明确的结论或结构化的分析框架。
* **时效性标记**：必须在文档头部标明时间，AI 发展极快，需注意结论的有效期。

## 💡 示例用例
* ✅ **入库标准**：针对 GEO（生成式引擎优化）的技术原理调研与流量截获策略分析。
EOF

echo "🎉 目录与 README 生成完毕！"

# 8. Git 初始化与推送到远端
echo "📦 正在初始化 Git 并推送到 GitHub..."
git init
git add .
git commit -m "feat: init AI-Evolution-Log structure and standard readmes"
git branch -M main
git remote add origin git@github.com:uXAi2046/ai-evolution-log.git
git push -f -u origin main
echo "🚀 全部完成！你的代码已成功推送到远端仓库。"
