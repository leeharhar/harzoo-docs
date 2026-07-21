# 开发与扩展

Harzoo 是一个简单的、灵活的、开源的由大语言模型驱动的 AI 框架，由 Python 语言实现，你几乎可以对源代码进行任意想法的使用与改造。

## 用户目录（`harzoo_user`）

Harzoo 的运行时配置与数据与源码分离，默认使用与 `harzoo` 包同级目录下的 **`harzoo_user`**：

```text
harzoo_user/
├── config/
│   ├── config.json          # startup_profile + placeholder_values（API Key 等）
│   ├── profiles/            # 智能体 markdown（YAML 头 + 提示词正文）
│   ├── tools/               # 工具 Python 模块
│   └── skills/              # 技能 markdown
└── data/                    # 运行时写入的数据（勿与 config 混放）
```

- **`prepare_config_paths(user_root)`** / **`start(user_root)`** 接受的是 **`harzoo_user` 目录路径**（内含 `config/` 与 `data/`），不是单独的 `config/` 文件夹。
- Profile 中 `api_key`、`base_url`、`model_name` 等字段应使用占位符名（如 `MAIN_API_KEY`）；在 **`config.json`** 的 `placeholder_values` 里填写真实取值。
- 仓库自带的 **`config.json`** 默认 `startup_profile` 为 **`config_builder.md`**（Harzoo 配置构建师），并预置 `MAIN_API_KEY`、`MAIN_BASE_URL`、`MAIN_MODEL_NAME` 三个占位符键，需改为你自己的大模型连接信息。
- 仍支持旧版扁平布局：若传入的路径本身含有 `config.json`，会按该目录作为 `config_root` 解析（不推荐新部署使用）。

## 高级封装用法

```python
from harzoo import start
from harzoo.agent.components.paths import default_user_root
from harzoo.agent.kernel.message import user_message

# 默认：与 harzoo 源码同级的 harzoo_user/
user_root = default_user_root()
# 或自定义：user_root = "./my_harzoo_user"

queue_in, queue_out, _cancel = start(user_root)

queue_in.put(user_message([{"type": "text", "text": "你好"}]))

while True:
    print(queue_out.get())
```

```text
双队列架构：
                                    ┌──────────────┐                     
                --------->----------│   queue_in   │--------->------- 
               │                    └──────────────┘                 │        
               │                                                     │         
           tui/web ui/script等                                     agent                      
               │                                                     │
               │                    ┌──────────────┐                 │
                ---------<----------│  queue_out   │--------->-------                        
                                    └──────────────┘                         
```

## 低级封装用法

```python
from harzoo.agent import Agent
from harzoo.agent.components.paths import default_user_root, prepare_config_paths
from harzoo.agent.kernel.message import assistant_message, tool_message, user_message
from harzoo.agent.kernel.tool import Context

user_root = default_user_root()
paths = prepare_config_paths(user_root)

agent = Agent.from_profile(paths.startup_profile_path, paths)

state = []

state.append(user_message([{"type": "text", "text": "上海今天天气怎么样？"}]))

while state and state[-1].get("role") in ("user", "tool"):
    ctx = Context(state=state, agent=agent, config_paths=paths)

    content, tool_calls, _usage = agent.decide(state)

    state.append(assistant_message(content=content, tool_calls=tool_calls))

    if isinstance(tool_calls, list) and tool_calls:
        for tool_call in tool_calls:
            call_id, fn = str(tool_call["id"]), tool_call["function"]
            tool_name, args_str = str(fn["name"]), str(fn["arguments"])

            result = agent.execute_tool_call(tool_name, args_str, ctx)

            state.append(tool_message(call_id, result))

            if result.injected_user_input_segments:
                state.append(user_message(result.injected_user_input_segments))
```

```text
单步状态机循环架构：state ----> [llm + prompt] --> tool --> next state
```
