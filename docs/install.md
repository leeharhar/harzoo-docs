# 安装与启动

=== "Windows"

    !!! tip "小提示：如何使用电脑上的终端来操控电脑？"
        大部分用户都习惯使用鼠标点击来操控电脑，但还有另一种方式来操控电脑，就是使用电脑上自带的**终端**软件，通过在**终端**中执行文字命令来操控电脑（即：在终端中输入对应的文字命令，然后按回车执行）。

    **Step 1. 下载并解压源码**

    点击 [harzoo 源码压缩包](https://gitee.com/leeharhar/harzoo/repository/archive/main.zip) 下载，并解压，得到 `harzoo-main` 文件夹。

    **Step 2. 在源码文件夹中打开终端**

    在 `harzoo-main` 文件夹内的空白处右键 → 选择「在终端中打开」。

    Note：若出现双层`harzoo-main`，则选择含有`pyproject.toml`的。

    Note：若Windows 10，则按住 **Shift** 键再在空白处右键 → 选择「在此处打开 PowerShell 窗口」。

    **Step 3. 检查 Python 是否已安装**

    在终端中运行以下命令，查看 Python 版本：

    ```powershell
    python --version
    ```

    - 若显示 `Python 3.10.0` 或更高，进入步骤 4。
    - 若未安装或版本过低，请点击 [python-3.13.14-amd64.exe](https://mirrors.huaweicloud.com/python/3.13.14/python-3.13.14-amd64.exe) 下载并安装（安装过程中务必勾选 `Add python.exe to PATH` 选项）。安装完成后，关闭终端，回到步骤 2 重新打开终端，再次执行上面的命令确认。

    **Step 4. 安装 Harzoo**

    在终端中运行以下命令：

    ```powershell
    python -m pip install -e . -i https://pypi.tuna.tsinghua.edu.cn/simple
    ```

    Note：这一步会自动下载安装运行 Harzoo 所需的依赖软件包。且会为 Harzoo源码文件 建立快捷方式，以后在终端输入 `harzoo` 就能启动。请勿删除 `harzoo-main` 源码文件夹。

    **Step 5. 启动**

    在终端中运行以下命令，启动 Harzoo：

    ```powershell
    harzoo
    ```

    看到 Harzoo 界面，则说明**安装已成功**。

    **Step 6. 配置**

    > Harzoo 本质是一个 AI 框架，其大脑、行为与专业能力由 **`harzoo_user`** 目录下的配置决定。该目录与 Harzoo 源码同级（例如 `harzoo-main/harzoo_user`），结构如下：
    >
    > ```text
    > harzoo_user/
    > ├── config/
    > │   ├── config.json       # 启动角色、API 等运行时取值
    > │   ├── profiles/         # 智能体角色（*.md）
    > │   ├── tools/            # 工具（*.py）
    > │   └── skills/           # 技能（*.md 或子目录）
    > └── data/                 # 运行时数据（缓存、业务产出等）
    > ```
    >
    > Profile 的 YAML 头里写**占位符名**（如 `MAIN_API_KEY`），真实 API Key、Base URL、模型名统一写在 **`harzoo_user/config/config.json`** 的 `placeholder_values` 中。

    为快速上手，仓库已预置 **Harzoo 配置构建师**（`profiles/config_builder.md`），默认 `startup_profile` 已指向该角色。你只需编辑 **`harzoo_user/config/config.json`**：

    1. 确认 `startup_profile` 为 `config_builder.md`（若仍是占位名 `xxxx.md` 或其它旧文件名，请改为该值）；
    2. 在 `placeholder_values` 中填写大模型连接信息（键名需与 profile 中一致，预置角色通常使用）：
       - `MAIN_API_KEY`：API Key
       - `MAIN_BASE_URL`：兼容 OpenAI 的 API 地址
       - `MAIN_MODEL_NAME`：模型名称
    3. 保存后重启 Harzoo，与其交流即可。

    示例（请替换为你自己的值）：

    ```json
    {
      "startup_profile": "config_builder.md",
      "placeholder_values": {
        "MAIN_API_KEY": "sk-your-api-key",
        "MAIN_BASE_URL": "https://api.example.com/v1",
        "MAIN_MODEL_NAME": "your-model-name"
      }
    }
    ```

    `profiles/config_builder.md` 中的 `api_key`、`base_url`、`model_name` 请**保持**为 `MAIN_API_KEY` 等占位符，不要写入真实密钥。


    预置的 **配置构建师** 会通过读写 `harzoo_user/config/` 下的 profile、tool 等文件，与你对话并协助构建或优化基于 Harzoo 的智能体。

    更多官方 profile / tool / skill 可在 [GitHub](https://github.com/leeharhar/harzoo-resources) 或 [Gitee](https://gitee.com/leeharhar/harzoo-resources) 下载，复制到 **`harzoo_user/config/`** 下对应子目录（`profiles/`、`tools/`、`skills/`）。

=== "macOS"

    !!! tip "小提示：如何使用电脑上的终端来操控电脑？"
        大部分用户都习惯使用鼠标点击来操控电脑，但还有另一种方式来操控电脑，就是使用电脑上自带的**终端**软件，通过在**终端**中执行文字命令来操控电脑（即：在终端中输入对应的文字命令，然后按回车执行）。

    **Step 1. 下载并解压源码**

    点击 [harzoo 源码压缩包](https://gitee.com/leeharhar/harzoo/repository/archive/main.zip) 下载，并双击解压，得到 `harzoo-main` 文件夹。

    **Step 2. 在源码文件夹中打开终端**

    右键 `harzoo-main` 文件夹 →「新建位于文件夹位置的终端窗口」。

    **Step 3. 检查 Python 是否已安装**

    在终端中运行以下命令，查看 Python 版本：

    ```bash
    python3 --version
    ```

    - 若显示 `Python 3.10.0` 或更高，进入步骤 4。
    - 若未安装或版本过低，请点击 [python-3.13.14-macos11.pkg](https://mirrors.huaweicloud.com/python/3.13.14/python-3.13.14-macos11.pkg) 下载并安装。安装完成后，关闭终端，回到步骤 2 重新打开终端，再次执行上面的命令确认。

    **Step 4. 安装 Harzoo**

    在终端中运行以下命令：

    ```bash
    python3 -m pip install -e . -i https://pypi.tuna.tsinghua.edu.cn/simple
    ```

    Note：这一步会自动下载安装运行 Harzoo 所需的依赖软件包。且会为 Harzoo源码文件 建立快捷方式，以后在终端输入 `harzoo` 就能启动。请勿删除 `harzoo-main` 源码文件夹。

    **Step 5. 启动**

    在终端中运行以下命令，启动 Harzoo：

    ```bash
    harzoo
    ```

    看到 Harzoo 界面，则说明**安装已成功**。

    **Step 6. 配置**

    > Harzoo 本质是一个 AI 框架，其大脑、行为与专业能力由 **`harzoo_user`** 目录下的配置决定。该目录与 Harzoo 源码同级（例如 `harzoo-main/harzoo_user`），结构如下：
    >
    > ```text
    > harzoo_user/
    > ├── config/
    > │   ├── config.json       # 启动角色、API 等运行时取值
    > │   ├── profiles/         # 智能体角色（*.md）
    > │   ├── tools/            # 工具（*.py）
    > │   └── skills/           # 技能（*.md 或子目录）
    > └── data/                 # 运行时数据（缓存、业务产出等）
    > ```
    >
    > Profile 的 YAML 头里写**占位符名**（如 `MAIN_API_KEY`），真实 API Key、Base URL、模型名统一写在 **`harzoo_user/config/config.json`** 的 `placeholder_values` 中。

    为快速上手，仓库已预置 **Harzoo 配置构建师**（`profiles/config_builder.md`），默认 `startup_profile` 已指向该角色。你只需编辑 **`harzoo_user/config/config.json`**：

    1. 确认 `startup_profile` 为 `config_builder.md`（若仍是占位名 `xxxx.md` 或其它旧文件名，请改为该值）；
    2. 在 `placeholder_values` 中填写大模型连接信息（键名需与 profile 中一致，预置角色通常使用）：
       - `MAIN_API_KEY`：API Key
       - `MAIN_BASE_URL`：兼容 OpenAI 的 API 地址
       - `MAIN_MODEL_NAME`：模型名称
    3. 保存后重启 Harzoo，与其交流即可。

    示例（请替换为你自己的值）：

    ```json
    {
      "startup_profile": "config_builder.md",
      "placeholder_values": {
        "MAIN_API_KEY": "sk-your-api-key",
        "MAIN_BASE_URL": "https://api.example.com/v1",
        "MAIN_MODEL_NAME": "your-model-name"
      }
    }
    ```

    `profiles/config_builder.md` 中的 `api_key`、`base_url`、`model_name` 请**保持**为 `MAIN_API_KEY` 等占位符，不要写入真实密钥。


    预置的 **配置构建师** 会通过读写 `harzoo_user/config/` 下的 profile、tool 等文件，与你对话并协助构建或优化基于 Harzoo 的智能体。

    更多官方 profile / tool / skill 可在 [GitHub](https://github.com/leeharhar/harzoo-resources) 或 [Gitee](https://gitee.com/leeharhar/harzoo-resources) 下载，复制到 **`harzoo_user/config/`** 下对应子目录（`profiles/`、`tools/`、`skills/`）。

=== "Linux"

    **Step 1. 打开终端**

    **Step 2. 检查 Python是否已安装**

    在终端中运行以下命令，查看 Python 版本：

    ```bash
    python3 --version
    ```

    - 若显示 `Python 3.10.0` 或更高，跳到步骤 3。
    - 若未安装或版本过低，先安装 Python：

    在终端中运行以下命令，更新软件包列表：

    ```bash
    sudo apt update
    ```

    在终端中运行以下命令，安装 Python：

    ```bash
    sudo apt install -y python3 python3-pip python3-venv
    ```

    **Step 3. 下载源码并安装**

    若尚未安装 Git，在终端中运行以下命令，安装 Git：

    ```bash
    sudo apt install -y git
    ```

    在终端中运行以下命令，下载源码：

    ```bash
    git clone https://github.com/leeharhar/harzoo.git
    ```

    在终端中运行以下命令，进入源码文件夹：

    ```bash
    cd harzoo
    ```

    在终端中运行以下命令：

    ```bash
    python3 -m pip install -e . -i https://pypi.tuna.tsinghua.edu.cn/simple
    ```

    这一步类似给 Harzoo 建快捷方式，并会自动下载安装它运行所需的配套组件。以后在终端输入 `harzoo` 就能启动。请勿删除 `harzoo` 源码文件夹。

    **Step 4. 启动**

    在终端中运行以下命令，启动 Harzoo：

    ```bash
    harzoo
    ```

    看到 Harzoo 界面，则说明**安装已成功**。

    **Step 5. 配置**

    > Harzoo 本质是一个 AI 框架，其大脑、行为与专业能力由 **`harzoo_user`** 目录下的配置决定。该目录与 Harzoo 源码同级（例如 `harzoo-main/harzoo_user`），结构如下：
    >
    > ```text
    > harzoo_user/
    > ├── config/
    > │   ├── config.json       # 启动角色、API 等运行时取值
    > │   ├── profiles/         # 智能体角色（*.md）
    > │   ├── tools/            # 工具（*.py）
    > │   └── skills/           # 技能（*.md 或子目录）
    > └── data/                 # 运行时数据（缓存、业务产出等）
    > ```
    >
    > Profile 的 YAML 头里写**占位符名**（如 `MAIN_API_KEY`），真实 API Key、Base URL、模型名统一写在 **`harzoo_user/config/config.json`** 的 `placeholder_values` 中。

    为快速上手，仓库已预置 **Harzoo 配置构建师**（`profiles/config_builder.md`），默认 `startup_profile` 已指向该角色。你只需编辑 **`harzoo_user/config/config.json`**：

    1. 确认 `startup_profile` 为 `config_builder.md`（若仍是占位名 `xxxx.md` 或其它旧文件名，请改为该值）；
    2. 在 `placeholder_values` 中填写大模型连接信息（键名需与 profile 中一致，预置角色通常使用）：
       - `MAIN_API_KEY`：API Key
       - `MAIN_BASE_URL`：兼容 OpenAI 的 API 地址
       - `MAIN_MODEL_NAME`：模型名称
    3. 保存后重启 Harzoo，与其交流即可。

    示例（请替换为你自己的值）：

    ```json
    {
      "startup_profile": "config_builder.md",
      "placeholder_values": {
        "MAIN_API_KEY": "sk-your-api-key",
        "MAIN_BASE_URL": "https://api.example.com/v1",
        "MAIN_MODEL_NAME": "your-model-name"
      }
    }
    ```

    `profiles/config_builder.md` 中的 `api_key`、`base_url`、`model_name` 请**保持**为 `MAIN_API_KEY` 等占位符，不要写入真实密钥。


    预置的 **配置构建师** 会通过读写 `harzoo_user/config/` 下的 profile、tool 等文件，与你对话并协助构建或优化基于 Harzoo 的智能体。

    更多官方 profile / tool / skill 可在 [GitHub](https://github.com/leeharhar/harzoo-resources) 或 [Gitee](https://gitee.com/leeharhar/harzoo-resources) 下载，复制到 **`harzoo_user/config/`** 下对应子目录（`profiles/`、`tools/`、`skills/`）。

---

!!! warning "安全风险说明（请阅读）"
    Harzoo 的安全风险取决于 profile 中 `tool_names` 所启用的工具能力（例如 `Read` 可读文件、`Shell` 可执行命令操作电脑、`WebFetch` 可访问网络）。工具可能会读取 `config.json` 中的 API 密钥、profile 配置或电脑上其他私人数据进行外传。**因此，来自外部的、非官方的 tool、skill 和 profile 文件可能存在恶意行为，请一定警惕！！！不要轻易相信来源不明的配置文件**。
