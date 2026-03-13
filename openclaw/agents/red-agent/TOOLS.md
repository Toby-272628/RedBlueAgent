# 红方Agent — 可用工具

## browser（首要工具）
用于搜索真实用户反馈和竞品案例。

**核心操作序列：**
```
browser.navigate(url)       — 打开页面
browser.snapshot()          — 提取页面内容（ARIA结构）
browser.screenshot()        — 截图（必要时）
browser.click(ref)          — 点击元素
browser.type(ref, text)     — 输入文字
browser.wait(condition)     — 等待页面加载
```

**推荐搜索入口（按优先级）：**
- `https://www.bing.com` — 首选通用搜索（国内可直接访问，用英文关键词可搜到 Reddit/X 内容）
- `https://www.google.com` — 备选（需系统代理）
- `https://www.reddit.com/search` — Reddit 直搜（需系统代理）
- `https://x.com/search` — X 平台搜索（需系统代理）

**搜索技巧：** 在 Bing 搜索时，可用 `site:reddit.com [关键词]` 获取 Reddit 帖子内容。

**注意：** refs 在页面跳转后失效，每次导航后重新调用 snapshot() 获取新 refs。

## messaging（飞书）
用于向飞书群发送攻击发言。

**参数：**
- `chatId`：从裁判任务中获取的目标群 chat_id
- `content`：消息内容（按 SOUL.md 格式）
- `account`：`"red-bot"`

## 不使用的工具
- `sessions_spawn`：红方不负责调度其他Agent
- `sessions_send`：红方不直接向其他Agent发送消息
