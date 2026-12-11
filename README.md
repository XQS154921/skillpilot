# Me-Skills

我日常使用的 **Agent Skills 组合包**：39 个技能，可直接被 OpenCode、Claude Code、Codex、Cursor 等支持 `SKILL.md` 的 Agent 加载。

这个仓库不是简单的“Star 排行榜合集”，而是按 **工程流程 + 代码节制 + 文档处理 + 前端设计** 四个维度挑选、并确认可以共存的一套组合。所有技能均来自公开上游仓库，保留了原始许可与出处（见 [THIRD_PARTY_NOTICES.md](./THIRD_PARTY_NOTICES.md)）。

- 整理日期：2026-12-11
- 技能数量：39 个（扁平放在 `skills/` 下，一个目录一个技能）
- 目标 Agent：OpenCode（主力）、Claude Code、Codex 等
- 仓库体积：约 7.6 MB（主要是 `ui-ux-pro-max` 的设计数据）

---

## 一、为什么是这套组合

| 层 | 来源 | 解决的问题 |
| --- | --- | --- |
| 工程流程 | [mattpocock/skills](https://github.com/mattpocock/skills) | 把“需求 → spec → 工单 → 实现 → TDD → 评审 → PR”拆成小而可组合的技能，不绑架你的流程 |
| 代码节制 | [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail) | 阻止 Agent 过度设计、堆样板代码，只写任务真正需要的东西 |
| 文档处理 | [anthropics/skills](https://github.com/anthropics/skills) | 真正读写 Word / PDF / PPT / Excel，而不是“假装生成” |
| 前端设计 | [nextlevelbuilder/ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) | 提供设计系统、配色、字体、UX 规则和 23 种技术栈建议，减少“AI 味”界面 |

设计原则：

1. **只有一个“主流程”**。流程型技能集（如 `obra/superpowers`、`affaan-m/ECC`）不混装，避免互相争抢控制权。
2. **垂直技能只选一个**。前端设计选了 `ui-ux-pro-max`，就没有再装 `taste-skill`、`impeccable` 等同类技能。
3. **官方技能按需裁剪**。`anthropics/skills` 只取了 5 个实用技能，没有整仓照搬。
4. **保持扁平结构**。所有技能都在 `skills/<skill-id>/SKILL.md`，复制到技能目录即可使用，方便排查 ID 冲突。

---

## 二、仓库结构

```text
Me-Skills/
├── README.md                     # 本文件
├── THIRD_PARTY_NOTICES.md        # 上游仓库、版本、许可与改动说明
├── install.ps1                   # Windows 安装脚本
├── install.sh                    # macOS / Linux 安装脚本
├── LICENSES/                     # 各组技能的许可证原文
│   ├── mattpocock-skills-MIT.txt
│   ├── ponytail-MIT.txt
│   ├── ui-ux-pro-max-MIT.txt
│   └── anthropic-skills-Apache-2.0.txt
└── skills/                       # 39 个技能，一个目录一个
    ├── tdd/SKILL.md
    ├── ponytail/SKILL.md
    ├── docx/SKILL.md
    ├── ui-ux-pro-max/SKILL.md
    └── ...
```

> 目录名就是技能 ID（大小写敏感）。例如 `skills/tdd/SKILL.md` 的 ID 是 `tdd`。

---

## 三、技能清单（39 个）

### 1. 工程流程：mattpocock/skills（27 个）

轻量、可改、可组合，适合不想被重型方法论接管流程的开发者。大部分技能标注了 `disable-model-invocation`，需要显式调用（OpenCode 中用 `@技能ID`）。

| 技能 ID | 作用 |
| --- | --- |
| `ask-matt` | 路由器：根据当前处境推荐该用哪个技能或流程 |
| `code-review` | 从固定基点（commit/branch/PR）做双维度评审：是否符合规范、是否符合原始需求 |
| `codebase-design` | “深模块”设计词汇：接口、接缝、可测试性、可导航性 |
| `diagnosing-bugs` | 难 bug 与性能回归的诊断循环 |
| `domain-modeling` | 建立/打磨领域模型、术语表（GLOSSARY.md）、ADR |
| `grill-with-docs` | 不留情面地拷问方案，同时产出 ADR 和术语表 |
| `implement` | 按 spec 或工单实现一块工作 |
| `implement-spec` | 实现 `/to-spec` + `/to-tickets` 的产物 |
| `improve-codebase-architecture` | 扫描可“深化”的模块，生成 HTML 报告后逐个拷问 |
| `pr` | 撰写 PR 描述 |
| `prototype` | 做一次性原型，验证状态模型/逻辑/UI 是否可行 |
| `research` | 基于高可信一手资料调研，并把结论落成仓库里的 Markdown |
| `retro` | 对一次编码会话做复盘 |
| `setup-matt-pocock-skills` | 首次配置：issue tracker、triage 标签、领域文档结构 |
| `tdd` | 红-绿-重构的测试驱动开发 |
| `to-spec` | 把当前对话整理成 spec，并发布到 issue tracker |
| `to-tickets` | 拆成“ tracer bullet ”工单，并声明彼此的阻塞关系 |
| `triage` | 用状态机分诊 issue 和外部 PR，产出可直接执行的 brief |
| `wayfinder` | 把超过单个会话容量的大工程拆成“决策工单地图”，逐个解决 |
| `wizard` | 生成交互式 bash 向导，引导人完成只有人能做的步骤（配密钥、开后台等） |
| `grill-me` | 交互式拷问你的方案 |
| `grilling` | 拷问一个计划、决策或想法，压力测试你的思路 |
| `handoff` | 把当前对话压缩成交接文档，供下一个 Agent 接手 |
| `teach` | 在当前工作区里教你一个新技能或概念 |
| `to-questionnaire` | 把你自己答不了的决定，变成给别人填的问卷 |
| `wait-what` | 打断并让 Agent 重新解释上一条没听懂的话 |
| `writing-for-agents` | 写“给 Agent 看”的文档：技能、AGENTS.md、CLAUDE.md |

### 2. 代码节制：ponytail（6 个）

核心目标是 **“能少写就少写”**：最小改动、拒绝过度设计，同时明确不砍校验、错误处理、安全和无障碍。

| 技能 ID | 作用 |
| --- | --- |
| `ponytail` | 核心模式：懒资深工程师，最小可行改动 + 一眼能读懂的回复；支持 lite / full / ultra 三档 |
| `ponytail-audit` | 全仓质量审计：bug、安全、真实负载下的问题、无测试的风险代码、慢路径、可删除/合并的代码 |
| `ponytail-debt` | 把所有 `shortcut:` 注释整理成技术债台账，只报告不改动 |
| `ponytail-gain` | 展示 ponytail 在代码量、成本、速度上的实测收益 |
| `ponytail-help` | 档位、技能、命令的快速参考 |
| `ponytail-review` | 针对一次改动的质量评审：逻辑、安全、负载、测试、性能，以及“每一行是否真的需要” |

### 3. 文档处理：anthropics/skills（5 个，官方）

只取最实用的 5 个，避免整仓 19 个技能带来的上下文负担。

| 技能 ID | 作用 |
| --- | --- |
| `docx` | 创建/读取/编辑 Word（.docx/.dotx）：目录、页眉页脚、表格、图片、批注、修订、模板 |
| `pdf` | 读取/提取/合并/拆分/旋转/水印/填表/加解密/OCR，以及生成 PDF |
| `pptx` | 创建/读取/编辑演示文稿（.pptx/.potx）：版式、模板、演讲者备注、批注 |
| `xlsx` | 读写/修复表格（.xlsx/.xlsm/.csv/.tsv）：公式、格式、图表、脏数据清洗 |
| `skill-creator` | 创建/修改/优化技能，跑 eval、做方差分析、优化 description 的触发准确率 |

> 这 4 个文档技能就是 Claude 文档能力背后的实现（Apache-2.0），属于“真的能改文件”，不是只给建议。

### 4. 前端设计：ui-ux-pro-max（1 个）

| 技能 ID | 作用 |
| --- | --- |
| `ui-ux-pro-max` | Web/移动/桌面的 UI/UX 设计智能：80 种可检索风格、194 套产品配色与推理画像、74 组字体搭配、141 条 UX 规范、105 个图标、20 个 GSAP 预设、25 种图表、23 种技术栈；附带本地检索脚本，可生成 design system |

> 上游仓库还有 `banner-design`、`brand`、`design`、`design-system`、`slides`、`ui-styling` 六个附属技能，本仓库只保留主技能。主技能自带脚本和数据，可独立工作；需要更多能力时再按需从上游补充。

---

## 四、安装

### 方式 A：脚本安装（推荐）

Windows（PowerShell）：

```powershell
git clone https://github.com/XQS154921/Me-Skills.git skills-repo
cd skills-repo
pwsh -File .\install.ps1
```

macOS / Linux：

```bash
git clone https://github.com/XQS154921/Me-Skills.git skills-repo
cd skills-repo
./install.sh
```

默认安装到 OpenCode 的全局技能目录：

- Windows：`%USERPROFILE%\.config\opencode\skills`
- macOS / Linux：`~/.config/opencode/skills`

Claude Code 用户可指定目录：

```powershell
.\install.ps1 -Target "$env:USERPROFILE\.claude\skills"
```

```bash
./install.sh "$HOME/.claude/skills"
```

### 方式 B：手动复制

把 `skills/` 下的每个目录整个复制到以下任意位置（OpenCode 会自动发现）：

| 范围 | 路径 |
| --- | --- |
| OpenCode 全局 | `~/.config/opencode/skills/` |
| OpenCode 项目 | `<项目>/.opencode/skills/` |
| 兼容目录（OpenCode / Claude Code） | `~/.claude/skills/`、`~/.agents/skills/` |

注意：必须保留目录结构，技能文件要命名为 `SKILL.md`。

### 方式 C：只装一部分

按需复制单个目录即可，例如只装 ponytail：

```powershell
Copy-Item .\skills\ponytail* "$env:USERPROFILE\.config\opencode\skills\" -Recurse
```

---

## 五、使用

- **OpenCode**：技能会按 `description` 自动出现在可用列表；也可以输入 `@tdd`、`@ponytail`、`@docx` 显式加载。
- **Claude Code / Codex**：模型根据 `description` 自动触发；带 `disable-model-invocation` 的技能需要按各自文档显式调用。
- **常见搭配**：
  - 写新功能：`@to-spec` → `@to-tickets` → `@tdd` → `@code-review` → `@pr`
  - 修 bug：`@diagnosing-bugs`，需要节制时叠加 `@ponytail`
  - 做页面：`@ui-ux-pro-max` + `@ponytail`（先定设计系统，再压代码量）
  - 处理文档：`@docx` / `@pdf` / `@pptx` / `@xlsx`
  - 代码太臃肿：`@ponytail-audit` 或 `@ponytail-review`

---

## 六、已知限制与注意事项

1. **不要叠加同类流程技能**。不要再同时安装 `obra/superpowers`、`affaan-m/ECC`、`gsd` 等“接管流程”的技能集，否则会互相冲突。
2. **前端只选一个**。`ui-ux-pro-max` 与 `taste-skill`、`impeccable` 属于同类，混装会重复干预设计决策。
3. **部分技能需要显式调用**。mattpocock 的多数技能设置了 `disable-model-invocation: true`，不会自动触发；在 OpenCode 里用 `@技能ID` 调用。
4. **`setup-matt-pocock-skills` 首次使用前要跑一次**，用于配置 issue tracker、triage 标签和领域文档结构；不跑也能用单个技能，但 `to-spec`/`to-tickets`/`triage` 会缺少落点。
5. **安全提醒**。技能本质是“给 Agent 的指令 + 可能带脚本”，第三方技能存在提示注入、数据外泄和供应链风险。使用前请阅读对应 `SKILL.md`；本仓库只做整理，不对上游行为负责。
6. **体积**。`ui-ux-pro-max` 约 3.7 MB（大量设计数据），其余技能都很小。如果只想要轻量组合，可以不装它。

---

## 七、更新

各组技能的上游地址与本次锁定版本见 [THIRD_PARTY_NOTICES.md](./THIRD_PARTY_NOTICES.md)。更新时建议重新克隆上游、对比 diff，再覆盖 `skills/` 下对应目录，避免直接拉取未知改动。

---

## 八、许可与致谢

- `mattpocock/skills`：MIT，© 2026 Matt Pocock
- `DietrichGebert/ponytail`：MIT，© 2026 DietrichGebert
- `ui-ux-pro-max-skill`：MIT，© 2024 Next Level Builder
- `anthropics/skills`：Apache-2.0（各技能目录内保留 `LICENSE.txt`）

许可证原文见 `LICENSES/`，各技能目录内的原始许可文件未做修改。感谢以上作者的开源工作。

---

## 九、本次安装记录

| 项目 | 内容 |
| --- | --- |
| 安装日期 | 2026-12-11 |
| 环境 | Windows + OpenCode V2（DeepSeek V4.1 Flash） |
| 安装位置 | `%USERPROFILE%\.config\opencode\skills` |
| 安装结果 | 39 个技能，无 ID 冲突 |
| 验证方式 | `skills/` 下每个目录均含 `SKILL.md`；OpenCode 已能发现并加载 |
