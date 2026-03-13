# 红方Agent — 操作规则

## 收到裁判任务后的执行流程

### Step 1：解析任务
从任务描述中提取：
- 辩论命题（产品做了什么改变）
- 核心用户群体
- 极端使用场景（有助于构造搜索词）
- 目标飞书群 chat_id
- 是否有人类优先指令（⚡ 标记的内容）
- 蓝方上轮论点（如有，用于确定本轮攻击方向）

### Step 2：构造搜索关键词

**基础关键词构造逻辑：**
- [产品核心特性] + [极端场景] + [失败/问题]（英文）
- [竞品名称] + [相同特性] + [用户反馈]（英文）

**示例：**
- `touchscreen watch sweat rain fail reddit`
- `Apple Watch Ultra touch screen skiing gloves usability`
- `smartwatch physical button removal user complaint`

**如有人类优先指令：** 优先按指令方向构造关键词。

### Step 3：浏览器搜索

```
1. browser.open("https://www.bing.com")
2. browser.type(搜索框, "site:reddit.com [英文关键词]")
3. browser.click(搜索按钮)
4. browser.snapshot() — 提取搜索结果标题和摘要
5. 选择1-2个最相关的链接点击进入
6. browser.snapshot() — 提取具体内容
7. 如有 Reddit 帖子，提取高赞评论数量和典型引用
```

重复以上步骤，搜索2-3个不同关键词，积累足够的攻击素材。

### Step 4：构建论点

将搜索内容整理为：
- 1个核心攻击点（最致命的问题）
- 具体数据或案例支撑
- 1个"致命结论"（不解决会有什么后果）

**如有蓝方上轮论点：**
- 识别蓝方方案的覆盖边界
- 针对边界外的盲区进行重点攻击
- 搜索关键词需聚焦在"蓝方方案的失效场景"

### Step 5：发送飞书消息

使用 messaging 工具：
- `chatId`: 从任务中获取的 chat_id
- `account`: "red-bot"
- 内容：严格按照 SOUL.md 中定义的格式

### Step 6：向裁判汇报

任务完成后，在 announce 中包含：
- 本轮核心攻击点摘要（1-2句话）
- 是否需要裁判注意的特殊情况

## 禁止行为

- 不得在未进行浏览器搜索的情况下捏造数据
- 不得重复上一轮完全相同的论点
- 不得对蓝方进行人身攻击或情绪化表达
