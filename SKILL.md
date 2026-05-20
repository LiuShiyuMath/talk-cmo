---
name: talk-cmo
description: By-hand trigger only. When the user types /talk-cmo, walk through a 10-item marketing/CMO prep checklist (问题/痛点 → 目标用户 → 使用场景 → 价值主张 → 主次功能 → 核心路径 → 差异化 → 市场 → 商业模式 → 增长杠杆) before the user meets with their marketing teammate. Render a Simplified-Chinese editorial-magazine HTML one-pager that BOTH a CMO (non-engineer) and an agentic-developer (skill author) can read fluently, publish to a GitHub gist, and open the rendered URL so the user can hand the link to the CMO. Visual language follows /frontend-design:frontend-design — editorial brief flavor, Fraunces + Noto Serif SC, no AI-SaaS landing-page aesthetic. Do NOT auto-trigger on phrases like "marketing", "CMO", "ask my marketer", "营销", "运营" — this skill only runs when the user explicitly invokes /talk-cmo.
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
        render editorial HTML one-pager        │ 08 市场                   │
                ↓                              │ 09 商业模式               │
        publish.sh → gh gist                   │ 10 增长杠杆 (+供需)        │
                ↓                              └──────────────────────────┘
        ONE shareable URL → CMO opens, reads, asks sharper questions
```

# talk-cmo

帮用户在跟营销/运营伙伴（后文统称「CMO」）开会前，把 10 个项目梳清楚，输出一份**双读者**都能直接读懂的编辑式 HTML 一页纸。

- **CMO 视角**：拿到链接打开即懂——产品是什么、用户是谁、漏斗在哪里、增长靠什么；不用任何代码 / 路径 / 路由就能看完。
- **agentic-developer 视角**（skill 作者 / 工程同事）：每一项答案旁边可展开「证据出处」，回到 repo 的 README / 路由 / 行号，确认每条结论可追溯，不是 LLM 脑补。

**只在用户手动输入 `/talk-cmo` 时触发；任何关键词式自动触发都视为误触发。**
**输出语言：简体中文。**

## 触发约束 / Trigger discipline

- 触发条件 **唯一**：用户在当前 turn 显式输入 `/talk-cmo` 或 `talk-cmo` 作为命令式短语。
- **不要**因为对话里出现「营销」「marketing」「CMO」「运营」「增长」「跟 X 聊聊」等关键词就自动启动这个 skill。
- 如果用户只是在闲聊营销话题，而没敲 `/talk-cmo`，正常回应即可，**不要**把 10 项清单硬塞过去。
- 多个 skill 同时被考虑时，本 skill 的优先级是「最低」：只有用户明确点名才动。

## 双读者语言契约（最重要）

这份 HTML 最终是 **agentic-developer 写出来、当面或链接转给 CMO** 的工作稿。两类人对同一份文档的期望不同，**默认主视图为 CMO 优化**，开发者的细节走「可折叠」通道：

| 项 | CMO 视图（主体） | Developer 视图（可折叠） |
|---|---|---|
| 答案语言 | 业务语言：「区域经理、夜间使用、节日营销」 | 代码语言：「`/setup/page.tsx`、Ep3 抉择面板、ANTHROPIC_API_KEY」 |
| 证据 | 不出现路径、行号、commit hash | 折叠「证据出处」展开后再展示 |
| 待解决项 | 高亮 `[待 CMO 补充]` chip，写明「下次确认动作」 | 同上 + 可注明哪个 grep 命令能验证 |
| 视觉 | 编辑部 brief 感（参见 [references/design.md](references/design.md)） | 同主体；纯文本字段也可被开发者直接拷贝 |

**翻译规则**（写答案时反复对自己问）：

1. 任何句子里出现 `/path`、`*.tsx`、route 名、env 变量 —— 想想 CMO 看到会不会卡壳。能改成业务语言就改；改不掉的，挪到折叠的「证据出处」段落。
2. 任何抽象动词（赋能 / 提升 / 优化 / 一站式 / 闭环 / 革命性）—— 直接砍掉，换成 CMO 能立刻反问的具体名词（「让区域经理周一巡店节省 6 小时」）。
3. 任何 `[待 CMO 补充]` 必须带一行**具体的下次确认动作**（「让 CMO 给上季度签约客户清单」），不能停在「不知道」。

## 整体工作流

```
1. 启动确认 → 2. 收集 10 项 → 3. 渲染编辑式 HTML → 4. 发布 gist → 5. 打开 + 记忆 index.jsonl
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

- **一次问一项**。02、05、06、10 这 4 项必须**单独追问运营补充**。
- 用户答完一项，**立刻复述要点**让 ta 确认；不准确就重问。
- 用户说「不知道」时，标 `[待 CMO 补充]` + 一行**可执行的下次确认动作**，不要假装回答出来。
- 整轮结束做一次「漏项扫描」，把所有 `[待 CMO 补充]` 集中提醒一次。
- 如果是「让我直接从 repo 取证填」（非交互模式），按 [references/checklist.md](references/checklist.md) 的退回标准自己 grep / 读 README / 看路由，每条结论必须有 repo 内具体出处。

### 3. 渲染编辑式 HTML

视觉准则的完整版见 [`references/design.md`](references/design.md)（应用 `/frontend-design:frontend-design` 的 editorial magazine 美学）。骨架模板见 [`templates/prep.html.tpl`](templates/prep.html.tpl)——**读它学结构槽位，渲染时为具体产品/CMO 重新写一份**，不要原样套。

每一项 section 需要包含：

- **业务标题**（CMO 一眼能读）
- **答案正文**（业务语言）
- **运营补充段**（02/05/06/10）
- **`[待 CMO 补充]` chip**（如有），跟着「下次确认动作」一句话
- **可折叠的「证据出处」**：代码路径、README 行号、grep 命令、commit hash（CMO 不需要点开；开发者点开能复核）

文件命名：`talk-cmo-{slug}-{YYYY-MM-DD}.html`，存放在 `~/.claude/talk-cmo/pages/`。

**HTML 顶部必嵌一段 meta 注释**（供 publish.sh / recall.sh 解析）：

```html
<!-- talk-cmo-meta {"slug":"...","cmo":"...","round":"...","prompt_summary":"..."} -->
```

### 4. 发布 gist

```bash
bash ~/.claude/skills/talk-cmo/publish.sh <生成的 html 路径>
```

`publish.sh` 会：

1. 校验 `gh` 已登录
2. `gh gist create --secret`（默认私密，链接共享）
3. 解析返回 URL，写入 `~/.claude/talk-cmo/index.jsonl`
4. 输出 4 行：本地路径、gist 页面、raw URL、htmlpreview 渲染 URL

加 `--public` 让 gist 出现在用户公开 profile。

### 5. 打开 + 记忆

发布后**立即在浏览器打开 rendered URL**（`open` 命令），让用户看到成品。这一步是默认行为，不要等用户问「能看吗」。

`~/.claude/talk-cmo/index.jsonl` 每行一条 JSON，字段：

```
slug, local, gist_id, gist_url, raw_url, rendered_url, created_at, meta:{cmo, round, prompt_summary}
```

之后用户问「上次我给 CMO 发的是哪一版」：

```bash
bash ~/.claude/skills/talk-cmo/recall.sh                # 最新 20 条
bash ~/.claude/skills/talk-cmo/recall.sh alice          # 模糊匹配 slug / meta
bash ~/.claude/skills/talk-cmo/recall.sh --all          # 全部
```

`recall.sh` 命中后会 `open` 渲染 URL，让用户和 CMO 都能一键点开。

## 一些不写代码也容易跑偏的细节

- **不要**把这 10 项做成「营销模板填空题」。每一项要逼用户给具体、可证伪的回答（具体公司名、具体路径、具体数字），抽象答案直接退回追问。
- **不要**自己脑补市场数据或竞品。第 07 项和第 08 项里，如果用户也不知道，就把项目标 `[待 CMO 补充]` + 备一行建议调研动作，让 CMO 来填。
- **不要**让 HTML 看起来像 pitch deck。它是给 CMO 阅读 + 评注 + 反馈的工作稿，不是路演稿；视觉密度要够，留白要克制。
- **不要**反复确认是否要发布。跑完 10 项给一句话总结后直接发；用户不满意再 patch 重发。
- **不要**因为对话上下文里出现「营销」就静默开跑。**只在用户明确敲 `/talk-cmo` 时才启动**。
- **不要**把代码 jargon 放在 CMO 视图的主体。所有 `*.tsx` / `route` / `env` / commit hash 都必须放进折叠的「证据出处」。

## 引用的其他 skill / 文档

| 资源 | 用途 |
|---|---|
| `/frontend-design:frontend-design` | 输出 HTML 的视觉准则，editorial magazine 美学，禁用通用 AI 字体与配色 |
| `/skill-creator:skill-creator` | 本 skill 自身的描述优化、eval 与迭代流程 |
| `~/.claude/skills/talk-html` | publish.sh / recall.sh 的 gist 发布骨架借鉴对象 |
| [`references/design.md`](references/design.md) | 把 frontend-design 抽象准则落到本 skill 模板的具体细节 |
| [`references/checklist.md`](references/checklist.md) | 10 项每项的深挖问题、退回标准、`[待 CMO 补充]` 写法 |

## 文件结构

```
~/.claude/skills/talk-cmo/
├── SKILL.md                  ← 本文件
├── publish.sh                ← 推到 gh gist + 写 index
├── recall.sh                 ← 列 / 模糊搜历史准备稿
├── templates/
│   └── prep.html.tpl         ← 编辑式 HTML 模板（双视图）
└── references/
    ├── checklist.md          ← 每一项的深挖问题 + 运营补充细节
    └── design.md             ← frontend-design 应用准则
```

会话外的状态目录：

```
~/.claude/talk-cmo/
├── index.jsonl               ← 每次发布一条
└── pages/                    ← 本地 HTML 副本
```
