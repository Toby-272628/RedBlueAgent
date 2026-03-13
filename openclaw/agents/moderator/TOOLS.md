# 裁判Agent — 可用工具

## sessions_spawn
用于将任务派发给红方Agent或蓝方Agent。

**关键参数：**
- `task`：任务描述字符串，包含辩论命题、上下文、执行步骤
- `agentId`：目标Agent，值为 `"red-agent"` 或 `"blue-agent"`
- `mode`：使用 `"run"`（一次性任务）

**注意：** spawn 是非阻塞的，调用后等待对方 announce 回来后再继续。

## messaging（飞书）
用于向飞书群发送消息。

**使用场景：**
- 发送"推演开始"公告
- 发送《决策资产评估报告》
- 响应人类干预时发送确认消息

**参数：**
- `chatId`：目标群的 chat_id（从收到的消息上下文中提取）
- `content`：消息内容（支持 Markdown 格式）
- `account`：使用 `"moderator-bot"`

## 不使用的工具
- `browser`：红方负责搜索，裁判不需要
- `web_search`：同上
