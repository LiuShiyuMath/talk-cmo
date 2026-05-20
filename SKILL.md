---
name: talk-cmo
description: By-hand trigger only. When the user types /talk-cmo, walk through a 10-item marketing/CMO prep checklist (问题/痛点 → 目标用户 → 使用场景 → 价值主张 → 主次功能 → 核心路径 → 差异化 → 市场 → 商业模式 → 增长杠杆) before the user meets with their marketing teammate, then render a Simplified-Chinese HTML one-pager and publish to a GitHub gist so the teammate can open one link. Do NOT auto-trigger on phrases like "marketing", "CMO", "ask my marketer", "营销", "运营" — this skill only runs when the user explicitly invokes /talk-cmo.
---

```
                                    ___
              .---.                .'   `.
             /     \              /  .-.  \    talk-cmo
            |  o o  |            |  ( o ) |    ┌──────────────────────────┐
            |   ^   |            |   `-'  |    │ 10-item CMO prep         │
            |  '-'  |   ===>     |  \___/ |    │ ──────────────────────── │
             \_____/              \_______/    │ 01 问题/痛点              │
              | |                  | |         │ 02 目标用户 (+运营分层)    │
             _|_|_                _|_|_        │ 03 使用场景               │
            (creator)           (CMO/营销)     │ 04 价值主张               │
                                               │ 05 主/次功能 (+Aha)       │
        user fills the 10 items                │ 06 核心路径 (+漏斗)        │
                ↓                              │ 07 差异化 / 竞品          │
        render HTML one-pager                  │ 08 市场                   │
                ↓                              │ 09 商业模式               │
        publish.sh → gh gist                   │ 10 增长杠杆 (+供需)        │
                ↓                              └──────────────────────────┘
        ONE shareable URL → CMO opens, reads, asks sharper questions
```

# talk-cmo

帮用户在跟营销/运营伙伴 (后文统称「CMO」) 开会前，把 10 个项目梳清楚，输出一份可分享的 HTML 一页纸。
**只在用户手动输入 `/talk-cmo` 时触发；任何关键词式自动触发都视为误触发。**
**输出语言：简体中文。**

## 触发约束 / Trigger discipline

- 触发条件 **唯一**：用户在当前 turn 显式输入 `/talk-cmo` 或 `talk-cmo` 作为命令式短语。
- **不要**因为对话里出现「营销」「marketing」「CMO」「运营」「增长」「跟 X 聊聊」等关键词就自动启动这个 skill。
- 如果用户只是在闲聊营销话题，而没敲 `/talk-cmo`，正常回应即可，**不要**把 10 项清单硬塞过去。
- 多个 skill 同时被考虑时，本 skill 的优先级是「最低」：只有用户明确点名才动。

## 整体工作流

```
1. 启动确认 → 2. 收集 10 项 → 3. 生成 HTML 一页纸 → 4. 发布 gist → 5. 记忆 index.jsonl
```

### 1. 启动确认

用户敲 `/talk-cmo` 时，先用一句话报到，列出本次将走的 10 项 + 当前会话已经能推断到的项目（如果有上下文）。然后问用户：

- 想跟 **谁** 聊（CMO 姓名 / 内部代称）
- 这是 **第几次** 跟她聊这个产品（首次 vs 复盘 vs 阶段汇报）
- 有没有 **指定要重点准备** 的项目编号

如果用户没有具体偏好，按默认顺序 01→10 走。

### 2. 收集 10 项（核心交互）

完整问题清单见 [`references/checklist.md`](references/checklist.md)。SKILL.md 这里只列骨架：

| 编号 | 项目 | 核心检查问题 | 运营补充（必问） |
|------|------|------------|-----------------|
| 01 | 问题 / 痛点 | 用户在什么场景下遇到什么麻烦，现在是怎么凑合解决的 | — |
| 02 | 目标用户 | 不是宽泛画像，而是具体身份、行为、付费能力 | 再往下拆 **新 / 活跃 / 沉默 / 流失 · 付费 / 免费** |
| 03 | 使用场景 | 什么时间、什么环境、什么设备、和谁一起用 | — |
| 04 | 价值主张 | 一句话说清用户得到什么，区别于功能本身 | — |
| 05 | 主要 / 次要功能 | 主功能撑起价值主张，次功能补全体验闭环 | 识别 **Aha Moment** — 用户「get 到」价值的那一刻 |
| 06 | 核心使用路径 | 用户从进入到完成核心动作的链路 | 看清 **关键转化漏斗** 和 **用户生命周期节点** |
| 07 | 差异化与竞品 | 市面替代方案、根本区别在哪 | — |
| 08 | 市场 | 盘子多大、增速、所处阶段 | — |
| 09 | 商业模式 | 谁付费、付什么、付多少、为什么持续付 | — |
| 10 | 增长杠杆 | 内容、社交、激励、还是供给侧 | 双边产品要看 **供需关系** |

**采集姿势**：

- **一次问一项**，不要把 10 个问题一次性砸过去。用户一旦累，剩下几项就会糊。
- 用户答完一项，**立刻复述要点**（≤2 句），让她确认；不准确就重问，准确就进入下一项。
- 用户说「不知道」「待定」时，**写下「待定」 + 一行可执行的「下次确认动作」**，不要假装回答出来。
- 02、05、06、10 这 4 项有运营补充，必须**单独追问**，不要把运营补充与主问题合并提问，否则用户会只答主问题。
- 整轮结束前，做一次「漏项扫描」：把还是空 / 还是「待定」的项目逐条点出，问用户是否要现场补、要标 [待 CMO 补充]、还是直接发。

### 3. 生成 HTML 一页纸

使用 [`templates/prep.html.tpl`](templates/prep.html.tpl) 渲染。模板里每一项都是一个 `<section>` 卡片，留有 `{{item_XX_main}}` 和 `{{item_XX_ops}}` 两类占位符（02/05/06/10 有 ops 槽位）。

- **文件命名**：`talk-cmo-{slug}-{YYYY-MM-DD}.html`，其中 `slug` 是从用户回答里抽出的 3–5 词 kebab-case（例：`payment-onboarding-h2`）。
- **存放位置**：`~/.claude/talk-cmo/pages/` 下，先存本地，再发布。
- **HTML 内嵌一段 meta 注释**（供 publish.sh 和 recall.sh 解析）：

```html
<!-- talk-cmo-meta {"slug":"...","cmo":"...","round":"...","prompt_summary":"..."} -->
```

`prompt_summary` ≤ 200 字符，写明「跟谁聊、聊什么、希望对方反馈什么」。

**视觉规范**：

- 顶部一行：产品名 + 日期 + 「与 {CMO} 的准备稿」
- 10 个 section 用 01..10 序号 + 项目名 + 核心问题 + 用户回答 + 运营补充（如有）
- 任何「待定」字段在卡片上用淡灰色 `待 CMO 补充` 标签呈现，便于她一眼看到要她回答的地方
- 页面底部一行：`一页准备稿 · 不是结论 · CMO 反馈后再迭代`
- 字体用系统中文字体，最大宽度 720px，可打印 / 可截屏

### 4. 发布 gist

```bash
bash ~/.claude/skills/talk-cmo/publish.sh <生成的 html 路径>
```

`publish.sh` 会：

1. 校验 `gh` 已登录
2. `gh gist create --secret` (默认私密，链接共享)
3. 解析返回 URL，写入 `~/.claude/talk-cmo/index.jsonl`
4. 输出 4 行：本地路径、gist 页面、raw URL、htmlpreview 渲染 URL

把 **htmlpreview 渲染 URL** 发给用户，她直接转给 CMO 即可。

如果要让 gist 出现在用户公开 profile，附 `--public`。

### 5. 记忆 index.jsonl

`~/.claude/talk-cmo/index.jsonl` 每行一条 JSON，字段：

```
slug, local, gist_id, gist_url, raw_url, rendered_url, created_at, meta:{cmo, round, prompt_summary}
```

之后用户问「上次我给 CMO 发的是哪一版」「找我跟 Alice 聊 onboarding 那次的准备稿」，跑：

```bash
bash ~/.claude/skills/talk-cmo/recall.sh                # 最新 20 条
bash ~/.claude/skills/talk-cmo/recall.sh alice          # 模糊匹配 slug / meta
bash ~/.claude/skills/talk-cmo/recall.sh --all          # 全部
```

`recall.sh` 命中后会 `open` 渲染 URL，让用户和 CMO 都能一键点开。

## 一些不写代码也容易跑偏的细节

- **不要**把这 10 项做成「营销模板填空题」。每一项要逼用户给具体、可证伪的回答（具体公司名、具体路径、具体数字），抽象答案直接退回追问。
- **不要**自己脑补市场数据或竞品。第 07 项和第 08 项里，如果用户也不知道，就把项目标「待调研」+ 备一行建议调研动作（例：「问 CMO 是否能给出现有获客渠道分布」），让 CMO 来填，不要让 LLM 编。
- **不要**让 HTML 看起来像 pitch deck。它是给 CMO 阅读 + 评注 + 反馈的工作稿，不是路演稿；视觉密度要够，留白要克制。
- **不要**反复确认是否要发布。当用户跑完 10 项，给一句话总结后直接发；用户不满意再 patch 重发，不要在「要不要发」上反复绕。
- **不要**因为对话上下文里出现「营销」就静默开跑。**只在用户明确敲 `/talk-cmo` 时才启动**。

## 文件结构

```
~/.claude/skills/talk-cmo/
├── SKILL.md                  ← 本文件
├── publish.sh                ← 推到 gh gist + 写 index
├── recall.sh                 ← 列 / 模糊搜历史准备稿
├── templates/
│   └── prep.html.tpl         ← 10 项 HTML 模板
└── references/
    └── checklist.md          ← 每一项的深挖问题 + 运营补充细节
```

会话外的状态目录：

```
~/.claude/talk-cmo/
├── index.jsonl               ← 每次发布一条
└── pages/                    ← 本地 HTML 副本
```
