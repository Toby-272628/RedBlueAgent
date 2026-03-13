文档链接：

[OpenClaw - OpenClaw](https://docs.openclaw.ai/)

[Pi Integration Architecture - OpenClaw](https://docs.openclaw.ai/pi)

[Chat Channels - OpenClaw](https://docs.openclaw.ai/channels)

[Tools - OpenClaw](https://docs.openclaw.ai/tools)

[Gateway Runbook - OpenClaw](https://docs.openclaw.ai/gateway)

我的电脑已经安装了openclaw，使用Openclaw gateway就可以启动，但是非必要请不要运行。

### 1 准确定义

* OpenClaw 是一个  **AI 代理运行环境（Agent Runtime）** ，而不只是一个"框架"或"工具"
* 它是一个 **网关中心化系统** ：把大模型置于你和数据/应用之间，通过标准协议统一管理连接和工具调用
* 补充背景：OpenClaw 曾用名 Clawdbot、Moltbot，2025年底爆发式增长，数周内 GitHub star 数突破 21 万


## 3｜OpenClaw 架构解析（10 min）

### 3.1 三层架构总览

```
全局层（Global Layer）—— 网关与控制平面，管理所有连接和路由
└── Agent 层（Agent Layer）—— 每个 Agent 的"大脑"和工作区
    └── 会话层（Session Layer）—— 每次具体对话的状态与生命周期
```

### 3.2 全局层：网关与控制平面

* 核心是一个运行在本地 **18789 端口**的 WebSocket 网关，默认只绑定本地地址（127.0.0.1）
* 主配置文件路径：`~/.openclaw/openclaw.json`
* 四个核心模块：
  * **`auth`（身份认证）** ：存放大模型 API Key 等系统级凭证。注意：各 Agent 自己的账号凭证不在这里，而是隔离在 Agent 目录中，防止越权
  * **`agents`（已注册代理列表）** ：声明当前网关托管的所有 Agent，可同时运行几十个独立 Agent 实例
  * **`tools`（工具权限策略）** ：定义哪些底层能力（执行命令、浏览器、定时任务等）可以被调用。权限评估优先级：全局拒绝 → Agent 级拒绝 → 全局允许 → Agent 级允许 → 默认策略
  * **`bindings`（通道路由映射）** ：将外部通信渠道（飞书群、钉钉账号、邮件等）与具体 Agent 做路由绑定，遵循"最具体规则优先"原则。例如：飞书某个群的消息路由给"项目助手" Agent，个人私信路由给"日程管理" Agent
* 理解要点：全局层改动影响所有 Agent，一般不需要频繁修改

### 3.3 Agent 层：每个 Agent 的"数字大脑"

* 每个 Agent 在 `~/.openclaw/agents/<agentId>/` 下拥有独立目录
* **配置文件全貌** （均为 `.md` 格式）：

| 文件             | 作用                                                                              |
| ---------------- | --------------------------------------------------------------------------------- |
| `SOUL.md`      | Agent 的人格、基调、伦理边界——"它被允许成为什么样的存在"                        |
| `AGENTS.md`    | 操作规则：如何组织文件、如何调度记忆、在网络环境中的行事准则                      |
| `USER.md`      | 使用者的背景信息、偏好、工作节奏——帮助 Agent 判断哪些决策可自主处理，哪些需请示 |
| `IDENTITY.md`  | Agent 的外部标识：名字、角色定位                                                  |
| `TOOLS.md`     | 向大模型列出本 Agent 可用的工具及调用规范                                         |
| `HEARTBEAT.md` | 无用户输入时，Agent 定期自动执行的检查清单（如清理日志、检查新邮件）              |
| `BOOT.md`      | 网关重启时的初始化例程                                                            |
| `MEMORY.md`    | 长期记忆：经过验证的重要事实和核心规则                                            |

* **持久化记忆体系** ：日常操作记录在 `memory/YYYY-MM-DD.md` 滚动日志中；重要信息固化到 `MEMORY.md`；历史文档还可转为向量存储，支持语义检索
* 理解要点：不同 Agent 可以有完全不同的"人格"和能力边界，这是 OpenClaw 多 Agent 架构的基础

### 3.4 会话层：每次对话的生命周期

* 每次对话数据隔离存储在 `~/.openclaw/agents/<agentId>/sessions/` 下
* 支持多 Agent 之间互相读取会话状态，无需人工在中间传递信息
* 提供生命周期钩子（如消息写入前、上下文压缩前），企业可在此插入审计日志或敏感词过滤
* 会话结束后的数据清理 vs 持久化策略可配置

### 3.5 整体运行流程

```
用户输入（或定时心跳触发）
  → 网关接收，按 bindings 路由到对应 Agent
  → 大模型结合 SOUL/AGENTS/USER.md 理解意图
  → 按 TOOLS.md 声明选择并调用工具
  → 执行动作（读写文件 / 调用 API / 生成报告）
  → 结果写入会话层，返回给用户或主动推送
```
