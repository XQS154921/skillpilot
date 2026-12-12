# Third-Party Notices

本仓库的 `skills/` 目录整理自以下公开仓库。所有第三方技能的版权归原作者所有，按各自许可证使用；本仓库只做筛选、目录扁平化和删除，**未修改任何上游技能正文**。

## 本仓库自身的许可范围

- 根目录 [LICENSE](./LICENSE) 为 **MIT**，仅覆盖本仓库原创内容：`README.md`、`install.ps1`、`install.sh`、`mcp/`、`skills/windows-control/`。
- `skills/` 下的第三方技能**不适用**根目录 MIT 许可，各自保留上游许可。
- 每个技能目录内都放有 `LICENSE` 或 `LICENSE.txt`，单独复制某个技能时也不会丢失版权声明。

## 上游仓库与锁定版本

| 上游仓库 | 版本（commit / 分支） | 提交日期 | 许可证 | 本仓库收录 |
| --- | --- | --- | --- | --- |
| [heygen-com/hyperframes](https://github.com/heygen-com/hyperframes/tree/b2b2d15ad3724c6d1def0ac0f5070cfb15d1277f/skills/hyperframes) | b2b2d15ad3724c6d1def0ac0f5070cfb15d1277f | 2026-12-12 | Apache-2.0 | hyperframes |
| [mattpocock/skills](https://github.com/mattpocock/skills) | `de544d8daf3a6da0c6e55fee8b0c136bef0b1b8e` | 2026-12-10 | MIT | `engineering/` 9 个 + `productivity/` 2 个。仅保留可自动触发的技能；已剔除 16 个需要手动调用（`disable-model-invocation: true`）的技能，以及上游的 `misc`、`in-progress`、`deprecated` 目录 |
| [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail) | `14f133a35df6c6e629faaec19135c0aa79d05665` | 2026-12-11 | MIT | `skills/` 下 6 个技能（不含插件清单与其它目录） |
| [anthropics/skills](https://github.com/anthropics/skills) | `c82f95bc9d46711013adb11f692bcd915f559ce0` | 2026-12-04 | Apache-2.0（各技能目录内 `LICENSE.txt`） | 仅 `docx`、`pdf`、`pptx`、`xlsx`、`skill-creator` 5 个 |
| [nextlevelbuilder/ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) | `main` 分支快照，HEAD `95b29e8302d486bb41278b3e0d3602637d7e059a` | 2026-12-10 | MIT | 仅 `.claude/skills/ui-ux-pro-max` 主技能（未收录 `banner-design`、`brand`、`design`、`design-system`、`slides`、`ui-styling`） |
| [CursorTouch/Windows-MCP](https://github.com/CursorTouch/Windows-MCP) | PyPI 包 `windows-mcp` 4.2.8（运行时依赖） | 2026-12-02 | MIT | 未复制其代码；`skills/windows-control` 通过 MCP 调用，配置示例见 `mcp/windows-mcp.example.jsonc` |

## 各技能目录的许可对应关系

| 技能目录 | 许可证 | 版权 |
| --- | --- | --- |
| `code-review`、`codebase-design`、`diagnosing-bugs`、`domain-modeling`、`tdd`、`prototype`、`research`、`pr`、`wizard`、`grilling`、`writing-for-agents` | MIT | © 2026 Matt Pocock |
| `ponytail`、`ponytail-audit`、`ponytail-debt`、`ponytail-gain`、`ponytail-help`、`ponytail-review` | MIT | © 2026 DietrichGebert |
| `ui-ux-pro-max` | MIT | © 2024 Next Level Builder |
| `docx`、`pdf`、`pptx`、`xlsx`、`skill-creator` | Apache-2.0 | Anthropic（见各目录 `LICENSE.txt`） |
| `windows-control` | MIT | © 2026 XQS154921（本仓库原创） |

## 改动说明

1. **目录扁平化**：上游的多级目录统一改为 `skills/<skill-id>/`，技能 ID 取目录名，未修改任何 `SKILL.md` 内容。
2. **按需裁剪**：只保留上表列出的技能；同时刻意剔除了所有需要手动触发（`disable-model-invocation: true`）的技能，使整套技能都能被 Agent 自动发现。未收录上游的插件配置、示例项目、基准测试、图库和 CI 配置。
3. **新增许可文件**：为每个 MIT 技能目录补充了 `LICENSE` 副本，确保单独复制技能时仍满足 MIT 的“随副本提供版权声明”要求。
4. **NOTICE 随附**：Anthropic 上游仓库根目录的 `THIRD_PARTY_NOTICES.md` 原文已收录于 `LICENSES/anthropic-THIRD_PARTY_NOTICES.md`，按 Apache-2.0 §4(d) 一并提供。
5. **未做修改**：没有修改任何上游技能正文、脚本或数据文件；仅改变目录布局与收录范围。
6. **自建内容**：`skills/windows-control` 与 `mcp/windows-mcp.example.jsonc` 为本仓库原创（MIT），不属于上述任何上游仓库；它只包含操作纪律、故障排查和诊断脚本，实际桌面能力由运行时安装的 Windows-MCP 提供。
7. **数据类内容**：`skills/ui-ux-pro-max/data/` 中的字体、图标与 UX 规范为元数据或衍生数据，来源包括 [google/fonts](https://github.com/google/fonts)（OFL）、[Phosphor Icons](https://github.com/phosphor-icons)（MIT）以及 Baymard、GOV.UK、W3C 等公开资料；仓库内**不包含**字体或图标二进制文件。

## 许可证原文

- MIT（mattpocock/skills）：`LICENSES/mattpocock-skills-MIT.txt`
- MIT（ponytail）：`LICENSES/ponytail-MIT.txt`
- MIT（ui-ux-pro-max）：`LICENSES/ui-ux-pro-max-MIT.txt`
- Apache-2.0（anthropics/skills）：`LICENSES/anthropic-skills-Apache-2.0.txt`
- Anthropic 第三方声明：`LICENSES/anthropic-THIRD_PARTY_NOTICES.md`

## 非官方声明

本仓库是非官方的个人技能整理，与 Anthropic、Matt Pocock、DietrichGebert、Next Level Builder 等作者**无隶属、赞助或背书关系**。仓库名称、README、提交信息均不代表上游项目的立场；“Claude”“Anthropic”等名称仅用于说明技能来源。

## 免责声明

技能内容可能指示 AI Agent 执行命令、读写文件或控制桌面，请在使用前自行审阅，并自行承担使用风险。本仓库不对上游技能的行为或由此造成的损失负责。

若你是版权方并认为本仓库的收录方式不妥，请在本仓库开 issue，我们会在核实后尽快删除相关文件。
