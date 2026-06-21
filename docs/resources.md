## **官方资源下载**

> 以下资源为 Harzoo 官方 profile 与 tool 文件，适用 [MIT License](https://github.com/leeharhar/harzoo/blob/main/LICENSE)。下载后放入本机 `~/.harzoo/config/` 对应目录即可使用。

**profile 资源**


| 中文简称   | agent_name       | 版本         | 能力说明                         | 下载                                                                               |
| ------ | ---------------- | ---------- | ---------------------------- | -------------------------------------------------------------------------------- |
| 智能体构建师 | `harzoo_builder` | 2026-05-27 | 设计智能体方案并生成对应的配置文件 | [harzoo_builder.md](/downloads/harzoo-resources/profiles/harzoo_builder.md) |

> 当前的 [智能体构建师] 仅支持操作配置文件，操作 Harzoo 内核或者外接 UI 等先进功能会持续更新。

**tool 资源**


| 类别     | tool_name          | 版本         | 能力说明                                      | 下载                                                                                      |
| ------ | ------------------ | ---------- | --------------------------------------- | --------------------------------------------------------------------------------------- |
| 智能体控制  | `LoadSkill`        | 2026-05-24 | 按需加载 skill 正文（须 profile 声明 skill_names） | [load_skill.py](/downloads/harzoo-resources/tools/load_skill.py)                        |
| 智能体控制  | `CompactContext`   | 2026-05-22 | 压缩上下文：摘要较早消息并保留最近若干条                    | [compact_context.py](/downloads/harzoo-resources/tools/compact_context.py)                   |
| 智能体控制  | `SwitchProfile`    | 2026-05-22 | 切换主智能体 profile（模型、提示词、工具集）              | [switch_profile.py](/downloads/harzoo-resources/tools/switch_profile.py)                    |
| 智能体控制  | `SubtaskAgent`     | 2026-05-22 | 以子 profile 同步运行委派子任务                    | [subagent.py](/downloads/harzoo-resources/tools/subagent.py)                          |
| 文件与终端  | `Shell`            | 2026-05-30 | 执行 Shell 命令（Windows 固定 PowerShell，Unix 固定 Bash） | [shell.py](/downloads/harzoo-resources/tools/shell.py)                            |
| 文件与终端  | `Read`             | 2026-05-22 | 读取文件内容                                  | [read.py](/downloads/harzoo-resources/tools/read.py)                              |
| 文件与终端  | `Write`            | 2026-05-22 | 写入文件（自动创建父目录）                           | [write.py](/downloads/harzoo-resources/tools/write.py)                             |
| 文件与终端  | `Edit`             | 2026-05-22 | 按精确匹配替换文件中的文本                           | [edit.py](/downloads/harzoo-resources/tools/edit.py)                              |
| 文件与终端  | `Grep`             | 2026-05-22 | 在文件中按正则搜索                               | [grep.py](/downloads/harzoo-resources/tools/grep.py)                              |
| 文件与终端  | `Glob`             | 2026-05-22 | 按 glob 模式查找文件                           | [glob.py](/downloads/harzoo-resources/tools/glob.py)                              |
| 网络与浏览器 | `WebFetch`         | 2026-05-22 | 抓取 URL 并提取网页正文                          | [webfetch.py](/downloads/harzoo-resources/tools/webfetch.py)                          |
| 网络与浏览器 | `Browser`          | 2026-05-22 | Playwright 浏览器自动化（快照 / ref 操作）          | [browser.py](/downloads/harzoo-resources/tools/browser.py)                           |
| 文档处理   | `DocumentRead`     | 2026-05-22 | 读取 pdf、docx、xlsx 等常见文档                  | [document_read.py](/downloads/harzoo-resources/tools/document_read.py)                     |
| 文档处理   | `DocumentEdit`     | 2026-05-22 | 编辑结构化文档（常见格式）                           | [document_edit.py](/downloads/harzoo-resources/tools/document_edit.py)                     |
| 文档处理   | `DocumentGenerate` | 2026-05-22 | 按结构化载荷生成文档                              | [document_generate.py](/downloads/harzoo-resources/tools/document_generate.py) |
| 桌面 GUI | `GuiScreenshot`    | 2026-05-22 | 截取桌面截图供 GUI 规划使用                        | [gui_screenshot.py](/downloads/harzoo-resources/tools/gui_screenshot.py)                    |
| 桌面 GUI | `GuiActuator`      | 2026-05-22 | 执行桌面鼠标与键盘操作                             | [gui_actuator.py](/downloads/harzoo-resources/tools/gui_actuator.py)                      |
