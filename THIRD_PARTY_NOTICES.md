# Third-Party Notices

本仓库的 `skills/` 目录整理自以下四个公开仓库。所有技能版权归原作者所有，按各自许可证使用；本仓库只做筛选、扁平化目录整理，并保留原始 `LICENSE` / `LICENSE.txt`。

| 上游仓库 | 版本（commit / 分支） | 提交日期 | 许可证 | 本仓库收录 |
| --- | --- | --- | --- | --- |
| [mattpocock/skills](https://github.com/mattpocock/skills) | `de544d8daf3a6da0c6e55fee8b0c136bef0b1b8e` | 2026-12-10 | MIT | `engineering/` 9 个 + `productivity/` 2 个。仅保留可自动触发的技能；已剔除 16 个需要手动调用（`disable-model-invocation: true`）的技能，以及上游的 `misc`、`in-progress`、`deprecated` 目录 |
| [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail) | `14f133a35df6c6e629faaec19135c0aa79d05665` | 2026-12-11 | MIT | `skills/` 下 6 个技能（不含插件清单与其它目录） |
| [anthropics/skills](https://github.com/anthropics/skills) | `c82f95bc9d46711013adb11f692bcd915f559ce0` | 2026-12-04 | Apache-2.0（各技能目录内 `LICENSE.txt`） | 仅 `docx`、`pdf`、`pptx`、`xlsx`、`skill-creator` 5 个 |
| [nextlevelbuilder/ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) | `main` 分支快照，HEAD `95b29e8302d486bb41278b3e0d3602637d7e059a` | 2026-12-10 | MIT | 仅 `.claude/skills/ui-ux-pro-max` 主技能（未收录 `banner-design`、`brand`、`design`、`design-system`、`slides`、`ui-styling`） |
| [CursorTouch/Windows-MCP](https://github.com/CursorTouch/Windows-MCP) | PyPI 包 `windows-mcp` 4.2.8（运行时依赖） | 2026-12-02 | MIT | 未复制其代码；`skills/windows-control` 通过 MCP 调用，配置示例见 `mcp/windows-mcp.example.jsonc` |

## 改动说明

1. **目录扁平化**：上游的多级目录统一改为 `skills/<skill-id>/`，技能 ID 取目录名，未修改任何 `SKILL.md` 内容。
2. **按需裁剪**：只保留上表列出的技能；同时刻意剔除了所有需要手动触发（`disable-model-invocation: true`）的技能，使整套技能都能被 Agent 自动发现。未收录上游的插件配置、示例项目、基准测试、图库和 CI 配置。
3. **许可保留**：
   - MIT 许可证原文放在 `LICENSES/`；
   - Anthropic 各技能目录内的 `LICENSE.txt` 原样保留。
4. **未做修改**：没有修改技能正文、脚本或数据文件。
5. **自建内容**：`skills/windows-control` 与 `mcp/windows-mcp.example.jsonc` 为本仓库原创（MIT），不属于上述任何上游仓库；它只包含操作纪律、故障排查和诊断脚本，实际桌面能力由运行时安装的 Windows-MCP 提供。

## 许可证原文

- `LICENSES/mattpocock-skills-MIT.txt`
- `LICENSES/ponytail-MIT.txt`
- `LICENSES/ui-ux-pro-max-MIT.txt`
- `LICENSES/anthropic-skills-Apache-2.0.txt`

## 免责声明

本仓库仅为个人使用的技能整理，与上述项目的作者无隶属关系，也不代表其认可。技能内容可能指示 AI Agent 执行命令或读写文件，请在使用前自行审阅，并自行承担使用风险。若你是版权方并认为本仓库的收录方式不妥，请开 issue 联系删除。
