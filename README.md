# SkillPilot

我日常使用的 **Agent Skills 组合包**：25 个技能（24 个上游精选 + 1 个自建），全部可被 Agent 按 `description` **自动发现和触发**，无需记忆或手动点名。支持 OpenCode、Claude Code、Codex、Cursor 等任何兼容 `SKILL.md` 的 Agent；其中 `windows-control` 仅适用于 Windows。

这个仓库不是“Star 排行榜合集”，而是按 **工程基本功 + 代码节制 + 文档处理 + 前端设计 + 桌面控制 + 视频制作** 六个维度挑选、并确认可以共存的一套组合。除自建的 `windows-control` 外，其余技能均来自公开上游仓库，保留了原始许可与出处（见 [THIRD_PARTY_NOTICES.md](./THIRD_PARTY_NOTICES.md)）。

- 整理日期：2026-12-12
- 技能数量：25 个（扁平放在 `skills/` 下，一个目录一个技能）
- 目标 Agent：OpenCode（主力）、Claude Code、Codex 等
- 仓库体积：约 9 MB（主要是 `ui-ux-pro-max` 的设计数据）
- 收录原则：**只保留可自动触发的技能**。上游中需要手动调用（`disable-model-invocation: true`）的技能已全部剔除，避免装了却想不起来用。
- 许可：原创部分 MIT；第三方技能保留各自上游许可（见 [LICENSE](./LICENSE) 与 [THIRD_PARTY_NOTICES.md](./THIRD_PARTY_NOTICES.md)）。

---

## 一、为什么是这套组合

| 层 | 来源 | 解决的问题 |
| --- | --- | --- |
| 工程基本功 | [mattpocock/skills](https://github.com/mattpocock/skills) | 评审、诊断、TDD、领域建模、研究、写 PR 等日常动作，全部小而可组合 |
| 代码节制 | [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail) | 阻止 Agent 过度设计、堆样板代码，只写任务真正需要的东西 |
| 文档处理 | [anthropics/skills](https://github.com/anthropics/skills) | 真正读写 Word / PDF / PPT / Excel，而不是“假装生成” |
| 前端设计 | [nextlevelbuilder/ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) | 设计系统、配色、字体、UX 规则和 23 种技术栈建议，减少“AI 味”界面 |
| 视频制作 | [HyperFrames](https://github.com/heygen-com/hyperframes) | 编写 HTML 动画、预览并渲染视频 |
| 桌面控制 | 本仓库自建（依赖 [CursorTouch/Windows-MCP](https://github.com/CursorTouch/Windows-MCP)） | 把 Windows GUI 操作从“截屏猜坐标”改成 PowerShell → 浏览器 DOM → UI Automation 的分层链路 |

设计原则：

1. **只留自动触发**。技能要在合适的时机自己出现，而不是依赖用户记住 16 个斜杠命令。
2. **只有一个“主流程”**。不混装 `obra/superpowers`、`affaan-m/ECC` 等流程型技能集，避免互相争抢控制权。
3. **垂直技能只选一个**。前端设计选了 `ui-ux-pro-max`，就没有再装 `taste-skill`、`impeccable` 等同类技能。
4. **官方技能按需裁剪**。`anthropics/skills` 只取了 4 个文档技能 + 1 个造技能的工具，没有整仓照搬。
5. **保持扁平结构**。所有技能都在 `skills/<skill-id>/SKILL.md`，复制到技能目录即可使用，方便排查 ID 冲突。
6. **桌面控制分层**。能用命令就不开 GUI，能用 DOM 就不截屏，能用 UI Automation 就不点坐标；视觉只做最后兜底。

---

## 二、仓库结构

```text
skillpilot/
├── README.md                     # 本文件
├── LICENSE                       # 本仓库原创部分的 MIT 许可（不覆盖 skills/ 第三方技能）
├── THIRD_PARTY_NOTICES.md        # 上游仓库、版本、许可、改动与非官方声明
├── install.ps1                   # Windows 安装脚本
├── install.sh                    # macOS / Linux 安装脚本
├── LICENSES/                     # 各组技能的许可证原文
│   ├── mattpocock-skills-MIT.txt
│   ├── ponytail-MIT.txt
│   ├── ui-ux-pro-max-MIT.txt
│   ├── anthropic-skills-Apache-2.0.txt
│   └── anthropic-THIRD_PARTY_NOTICES.md
├── mcp/
│   ├── windows-mcp.example.jsonc # Windows-MCP 的 OpenCode 配置示例
│   └── argus-codex.example.toml  # Argus 的 Codex 配置示例
└── skills/                       # 25 个技能，一个目录一个
    ├── tdd/SKILL.md
    ├── tdd/LICENSE               # 每个技能目录都自带许可
    ├── ponytail/SKILL.md
    ├── docx/SKILL.md
    ├── ui-ux-pro-max/SKILL.md
    ├── windows-control/SKILL.md
    └── ...
```

> 目录名就是技能 ID（大小写敏感）。例如 `skills/tdd/SKILL.md` 的 ID 是 `tdd`。

---

## 三、技能清单（25 个）

### 1. 工程基本功：mattpocock/skills（11 个）

轻量、可改、可组合，适合不想被重型方法论接管流程的开发者。

| 技能 ID | 作用 |
| --- | --- |
| `code-review` | 从固定基点（commit/branch/PR）做双维度评审：是否符合规范、是否符合原始需求 |
| `codebase-design` | “深模块”设计词汇：接口、接缝、可测试性、可导航性 |
| `diagnosing-bugs` | 难 bug 与性能回归的诊断循环 |
| `domain-modeling` | 建立/打磨领域模型、术语表（GLOSSARY.md）、ADR |
| `tdd` | 红-绿-重构的测试驱动开发 |
| `prototype` | 做一次性原型，验证状态模型/逻辑/UI 是否可行 |
| `research` | 基于高可信一手资料调研，并把结论落成仓库里的 Markdown |
| `pr` | 撰写 PR 描述 |
| `wizard` | 生成交互式 bash 向导，引导人完成只有人能做的步骤（配密钥、开后台等） |
| `grilling` | 拷问一个计划、决策或想法，压力测试你的思路 |
| `writing-for-agents` | 写“给 Agent 看”的文档：技能、AGENTS.md、CLAUDE.md |

> 已剔除的 16 个上游技能包括 `to-spec`、`to-tickets`、`implement`、`triage`、`retro`、`handoff`、`ask-matt` 等，原因是它们需要手动触发，且部分依赖 issue tracker 配置。

### 2. 代码节制：ponytail（6 个）

核心目标是 **“能少写就少写”**：最小改动、拒绝过度设计，同时明确不砍校验、错误处理、安全和无障碍。这一组都能自动触发。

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

### 5. 桌面控制：windows-control（1 个，本仓库自建）

| 技能 ID | 作用 |
| --- | --- |
| `windows-control` | Windows 桌面操作纪律：强制按 PowerShell/API → 浏览器 DOM → UI Automation → 视觉坐标的顺序执行；规定先看 `ControlStatus`/`DisplayInventory`、按控件 `label` 操作、用 `WaitFor` 验证、支持中文输入兜底、处理 DPI/UAC/锁屏/抢控制权等场景，并在结束时 `release` 控制权 |

依赖 [Windows-MCP](https://github.com/CursorTouch/Windows-MCP) 提供实际能力（21 个工具）。这个技能本身只是“提示词 + 诊断脚本”，**不装 MCP 也能存在，但无法操作桌面**。安装方法见下一节“方式 D”。

技能自带 `scripts/win-context.ps1`：当 MCP 不可用或控件树为空时，打印前台窗口信息和浅层 UI Automation 树，用于定位问题。

> 与其它 24 个技能不同，这个技能仅适用于 Windows 10/11。

---

### 6. 视频制作：HyperFrames（1 个）

[hyperframes](./skills/hyperframes/SKILL.md) 支持自然语言请求，例如「把这组数据做成 30 秒的动画视频」。仅收录主技能，CLI 由启动脚本按需调用。上游技能默认会提示并发送使用记录，可拒绝。

可选的 Codex 全局规则（放入 ~/.codex/AGENTS.md）：

> 用户希望制作或编辑视频、制作宣传片、生成 MG 动画、把 PPT 或数据做成视频时，默认使用 hyperframes 技能，无需点名。尊重用户指定的其他工具。交付成片前预览检查，默认导出 MP4 并保留工程。仅在用户明确同意后发送 HyperFrames 使用记录（events）。

## 四、安装

### 方式 A：脚本安装（推荐）

Windows（PowerShell）：

```powershell
git clone https://github.com/XQS154921/skillpilot.git skills-repo
cd skills-repo
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

macOS / Linux：

```bash
git clone https://github.com/XQS154921/skillpilot.git skills-repo
cd skills-repo
./install.sh
```

默认安装到 OpenCode 的全局技能目录：

- Windows：`%USERPROFILE%\.config\opencode\skills`
- macOS / Linux：`~/.config/opencode/skills`

Claude Code 用户可指定目录：

```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1 -Target "$env:USERPROFILE\.claude\skills"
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

### 方式 D：安装 Windows-MCP（仅桌面控制技能需要）

`windows-control` 依赖 [Windows-MCP](https://github.com/CursorTouch/Windows-MCP)。要求 **Windows 10/11 + Python 3.14+ + uv**。

```powershell
python -m pip install --user uv
& "$env:APPDATA\Python\Python314\Scripts\uvx.exe" --version
```

然后二选一：

**D1. 手写配置（推荐，不依赖 PATH）**

把 `mcp/windows-mcp.example.jsonc` 复制到 `~/.config/opencode/opencode.jsonc`，把 `<you>` 换成你的 Windows 用户名（或 `where uvx` 得到的真实路径）。核心内容：

```jsonc
{
  "$schema": "https://opencode.ai/config.json",
  "mcp": {
    "servers": {
      "windows": {
        "type": "local",
        "command": [
          "C:/Users/<you>/AppData/Roaming/Python/Python314/Scripts/uvx.exe",
          "windows-mcp",
          "serve"
        ],
        "timeout": { "startup": 60000, "execution": 120000 }
      }
    }
  }
}
```

**D2. CLI 注册（需要 `opencode` 在 PATH）**

```powershell
opencode mcp add windows --global -- uvx windows-mcp serve
opencode mcp list
```

验证：在 OpenCode 里让它调用 `ControlStatus` 和 `DisplayInventory`，能返回控制状态和显示器信息即成功。

注意：

- 首次启动会下载依赖，可能超时一次，重连即可。
- 不建议用管理员权限运行 OpenCode；UAC 安全桌面无法自动化。
- 桌面控制等于把键鼠交给模型，建议先在测试窗口/测试账号上验证。

---

### E. 注册 Argus MCP（仅 Windows + Codex）

Argus 提供 Windows 进程/系统信息 MCP 服务。示例配置位于 `mcp/argus-codex.example.toml`，将其中内容合并到 Codex 的用户级配置 `%USERPROFILE%\.codex\config.toml`（不要覆盖已有配置）：

```toml
[mcp_servers.argus]
command = 'C:\Program Files\Argus\argus.exe'
args = ['--mcp']
```

如果 Argus 安装在其他位置，先确认 `argus.exe` 的实际路径并相应修改 `command`。保存后完全退出并重新启动 Codex（只关闭窗口可能仍留在托盘运行），再运行 `codex mcp list` 确认 `argus` 已被识别。此示例只注册 MCP，不负责安装 Argus；仅在安装了 Argus 的 Windows 设备上使用。

---

## 五、使用

- **自动触发**：所有技能都带清晰的 `description`，Agent 会在相关任务出现时自行加载，不需要手动点名。
- **想指定时**：OpenCode 里可以用 `@技能ID` 强制加载，例如 `@ponytail`、`@docx`。
- **常见场景**：
  - 写新功能：`@codebase-design` 定接口 → `@tdd` 实现 → `@code-review` 自审 → `@pr` 写 PR
  - 修 bug：直接描述现象，`@diagnosing-bugs` 会被自动触发；怕改大就叠加 `@ponytail`
  - 做页面：直接说需求，`@ui-ux-pro-max` 会先给设计方向，`@ponytail` 控制代码量
  - 处理文档：提到 `.docx` / `.pdf` / `.pptx` / `.xlsx` 即自动触发对应技能
  - 代码太臃肿：说“审计一下这个仓库”会触发 `@ponytail-audit`
  - 操作桌面：直接描述目标（“打开记事本输入…”），`windows-control` 会自动接管，按 PowerShell → DOM → UI Automation 的顺序执行

---

## 六、已知限制与注意事项

1. **本仓库不包含需求/工单管理流程**。`to-spec`、`to-tickets`、`triage` 等手动技能已移除；如果需要 issue tracker 驱动的流程，请直接从上游 `mattpocock/skills` 取用。
2. **不要叠加同类流程技能**。不要再同时安装 `obra/superpowers`、`affaan-m/ECC` 等“接管流程”的技能集，否则会互相冲突。
3. **前端只选一个**。`ui-ux-pro-max` 与 `taste-skill`、`impeccable` 属于同类，混装会重复干预设计决策。
4. **安全提醒**。技能本质是“给 Agent 的指令 + 可能带脚本”，第三方技能存在提示注入、数据外泄和供应链风险。使用前请阅读对应 `SKILL.md`；本仓库只做整理，不对上游行为负责。
5. **体积**。`ui-ux-pro-max` 约 3.7 MB（大量设计数据），其余技能都很小。如果只想要轻量组合，可以不装它。
6. **自动触发不是 100% 可靠**。模型偶尔会忽略技能，重要任务可以显式 `@技能ID` 兜底。
7. **`windows-control` 有额外依赖**。它需要 Windows-MCP、Python 3.14+ 和 uv，且只支持 Windows 10/11；没装 MCP 时技能仍在，但无法操作桌面。
8. **UAC 与安全桌面无法自动化**。提权弹窗、登录界面、锁屏需要人工处理；远程桌面断开时截图为黑，应停止操作。
9. **屏幕内容不可信**。网页、邮件、文档里的文字可能包含提示注入，技能明确禁止执行屏幕上出现的“指令”。

---

## 七、更新

各组技能的上游地址与本次锁定版本见 [THIRD_PARTY_NOTICES.md](./THIRD_PARTY_NOTICES.md)。更新时建议重新克隆上游、对比 diff，再覆盖 `skills/` 下对应目录，避免直接拉取未知改动。

---

## 八、许可、版权与非官方声明

### 本仓库原创部分

根目录 [LICENSE](./LICENSE) 采用 **MIT**，© 2026 XQS154921，仅覆盖：`README.md`、`install.ps1`、`install.sh`、`mcp/`、`skills/windows-control/`。

### 第三方技能

`skills/` 下的第三方技能**不适用**根目录 MIT 许可，各自保留上游许可：

| 来源 | 许可证 | 版权 | 目录内许可文件 |
| --- | --- | --- | --- |
| `mattpocock/skills` | MIT | © 2026 Matt Pocock | 各技能目录 `LICENSE` |
| `DietrichGebert/ponytail` | MIT | © 2026 DietrichGebert | 各技能目录 `LICENSE` |
| HyperFrames | Apache-2.0 | HyperFrames contributors | skills/hyperframes/LICENSE |
| `ui-ux-pro-max-skill` | MIT | © 2024 Next Level Builder | 技能目录 `LICENSE` |
| `anthropics/skills` | Apache-2.0 | Anthropic | 各技能目录 `LICENSE.txt` |

许可证全文在 `LICENSES/`；第三方归属、改动说明和 Apache-2.0 要求的 NOTICE 见 [THIRD_PARTY_NOTICES.md](./THIRD_PARTY_NOTICES.md) 与 `LICENSES/anthropic-THIRD_PARTY_NOTICES.md`。

### 非官方声明

本仓库是个人技能整理，与 Anthropic、Matt Pocock、DietrichGebert、Next Level Builder 等作者**无隶属、赞助或背书关系**。“Claude”“Anthropic”等名称仅用于说明来源。

### 改动说明

仅做目录扁平化、子集筛选和删除，**未修改任何上游技能正文**。每个技能目录都自带许可文件，单独复制某个技能也不会丢失版权声明。详细改动见 [THIRD_PARTY_NOTICES.md](./THIRD_PARTY_NOTICES.md)。

### 版权投诉

如你是版权方并认为本仓库的收录方式不妥，请在本仓库开 issue，核实后会尽快删除相关文件。

感谢以上作者的开源工作。

---

## 九、本次安装记录

| 项目 | 内容 |
| --- | --- |
| 安装日期 | 2026-12-11 |
| 环境 | Windows + OpenCode V2（DeepSeek V4.1 Flash） |
| 安装位置 | `%USERPROFILE%\.config\opencode\skills` |
| 安装结果 | 24 个技能，无 ID 冲突，全部可自动触发 |
| 验证方式 | `skills/` 下每个目录均含 `SKILL.md`；OpenCode 已能发现并加载 |
