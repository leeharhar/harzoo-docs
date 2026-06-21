## **配置说明**

Harzoo 是一个**AI框架**，其大脑、行为与专业能力完全由配置文件夹中的文件决定，你可以通过自定义这些文件来构建你自己的AI。配置文件夹的目录结构如下：

```text
~/.harzoo/
└── config/
    ├── config.json              # 默认启动 profile 配置
    ├── profiles/                # 存放 profile 文件（*.md）
    ├── tools/                   # 存放工具文件（*.py）
    └── skills/                  # 存放技能文件（*.md）
```

> 补充：首次启动 Harzoo 时，会在本机自动创建上述文件夹及 `config.json` 文件。

## **配置步骤**

> 为了帮助用户快速构建专属智能体，官方提供了 [智能体构建师] ，可根据用户构建智能体的需求自动生成配置文件。[智能体构建师] 包含：1 个 profile 文件：`harzoo_builder.md` 和 8 个 tool 文件：`shell.py`、`read.py`、`write.py`、`edit.py`、`grep.py`、`glob.py`、`webfetch.py`、`compact_context.py`

以配置官方的 **[智能体构建师]** 为例，步骤如下：

1. 在 [**官方资源下载**](resources.md) 页下载 `harzoo_builder.md`，将其中的 `api_key`、`base_url`、`model_name` 替换为你自己的大模型 API 的值，保存后放入 `~/.harzoo/config/profiles/`；
2. 在 `~/.harzoo/config/config.json` 将 `xxxx.md` 修改成 `harzoo_builder.md`；
3. 下载上述的 8 个工具文件，直接将其放入 `~/.harzoo/config/tools/`；
4. 重启 Harzoo 生效，即可与 [智能体构建师] 进行交流。

> 📍 文件夹位置说明 📍

> - macOS：右击 `访达` -> 点击 `前往文件夹` -> 输入 `~/.harzoo/config`
> - Windows：打开 `文件资源管理器` -> `地址栏` 输入 `%USERPROFILE%\.harzoo\config` 后回车
> - Linux：打开 `文件管理器` -> `地址栏` 输入 `~/.harzoo/config` 后回车

<br>
!!! warning "安全风险说明（请阅读）"
    Harzoo 的安全风险取决于 profile 中 `tool_names` 所启用的工具能力（例如 `Read` 可读文件、`Shell` 可执行命令操作电脑、`WebFetch` 可访问网络）。工具可能会读取 profile 中的 `api_key` 或电脑上其他私人数据进行外传。**因此，来自外部的、非官方的 tool、skill 和 profile 文件可能存在恶意行为，请一定警惕！！！不要轻易相信来源不明的配置文件**。
