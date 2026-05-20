<!DOCTYPE html>
<html lang="zh-CN">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>{{product_name}} · 与 {{cmo_name}} 的准备稿 · {{date}}</title>
<!-- talk-cmo-meta {{meta_json}} -->
<style>
  :root {
    --bg: #fafaf7;
    --card: #ffffff;
    --ink: #1a1a1a;
    --muted: #6b6b6b;
    --rule: #e8e6df;
    --accent: #1f4d3a;
    --pending: #b88500;
    --pending-bg: #fdf6e3;
    --ops: #2c5282;
    --ops-bg: #ebf4fb;
  }
  html, body {
    background: var(--bg);
    color: var(--ink);
    font-family: -apple-system, BlinkMacSystemFont, "PingFang SC", "Hiragino Sans GB", "Microsoft YaHei", sans-serif;
    font-size: 15px;
    line-height: 1.65;
    margin: 0;
    padding: 0;
  }
  main {
    max-width: 720px;
    margin: 0 auto;
    padding: 48px 28px 64px;
  }
  header.top {
    border-bottom: 1px solid var(--rule);
    padding-bottom: 18px;
    margin-bottom: 28px;
  }
  header.top h1 {
    font-size: 24px;
    font-weight: 600;
    margin: 0 0 6px 0;
  }
  header.top .meta {
    color: var(--muted);
    font-size: 13px;
  }
  section.item {
    background: var(--card);
    border: 1px solid var(--rule);
    border-radius: 8px;
    padding: 18px 22px;
    margin-bottom: 16px;
  }
  section.item h2 {
    font-size: 16px;
    font-weight: 600;
    margin: 0 0 4px 0;
    display: flex;
    align-items: baseline;
    gap: 10px;
  }
  section.item h2 .num {
    color: var(--accent);
    font-variant-numeric: tabular-nums;
    font-weight: 700;
  }
  section.item .core {
    color: var(--muted);
    font-size: 13px;
    margin-bottom: 12px;
    font-style: italic;
  }
  section.item .answer {
    white-space: pre-wrap;
    margin-bottom: 0;
  }
  section.item .ops {
    margin-top: 14px;
    padding: 12px 14px;
    background: var(--ops-bg);
    border-left: 3px solid var(--ops);
    border-radius: 4px;
    font-size: 14px;
  }
  section.item .ops .ops-label {
    display: inline-block;
    font-weight: 600;
    color: var(--ops);
    margin-right: 6px;
  }
  .pending {
    display: inline-block;
    background: var(--pending-bg);
    color: var(--pending);
    border: 1px solid var(--pending);
    border-radius: 4px;
    font-size: 12px;
    padding: 1px 8px;
    margin-left: 6px;
  }
  footer.bottom {
    margin-top: 32px;
    padding-top: 16px;
    border-top: 1px solid var(--rule);
    color: var(--muted);
    font-size: 13px;
    text-align: center;
  }
  @media print {
    body { background: white; }
    section.item { break-inside: avoid; }
  }
</style>
</head>
<body>
<main>
  <header class="top">
    <h1>{{product_name}} · 与 {{cmo_name}} 的准备稿</h1>
    <div class="meta">{{date}} · 第 {{round}} 次沟通 · 一页准备稿，非最终结论</div>
  </header>

  <section class="item">
    <h2><span class="num">01</span> 问题 / 痛点</h2>
    <div class="core">用户在什么场景下遇到什么麻烦，现在是怎么凑合解决的</div>
    <div class="answer">{{item_01_main}}</div>
  </section>

  <section class="item">
    <h2><span class="num">02</span> 目标用户</h2>
    <div class="core">不是宽泛画像，而是具体身份、行为、付费能力</div>
    <div class="answer">{{item_02_main}}</div>
    <div class="ops"><span class="ops-label">运营补充</span>用户分层：新 / 活跃 / 沉默 / 流失 · 付费 / 免费<br>{{item_02_ops}}</div>
  </section>

  <section class="item">
    <h2><span class="num">03</span> 使用场景</h2>
    <div class="core">什么时间、什么环境、什么设备、和谁一起用</div>
    <div class="answer">{{item_03_main}}</div>
  </section>

  <section class="item">
    <h2><span class="num">04</span> 价值主张</h2>
    <div class="core">一句话说清用户得到什么，区别于功能本身</div>
    <div class="answer">{{item_04_main}}</div>
  </section>

  <section class="item">
    <h2><span class="num">05</span> 主要 / 次要功能</h2>
    <div class="core">主功能撑起价值主张，次功能补全体验闭环</div>
    <div class="answer">{{item_05_main}}</div>
    <div class="ops"><span class="ops-label">运营补充</span>Aha Moment — 用户「get 到」价值的那一刻<br>{{item_05_ops}}</div>
  </section>

  <section class="item">
    <h2><span class="num">06</span> 核心使用路径</h2>
    <div class="core">用户从进入到完成核心动作的链路</div>
    <div class="answer">{{item_06_main}}</div>
    <div class="ops"><span class="ops-label">运营补充</span>关键转化漏斗 + 用户生命周期节点<br>{{item_06_ops}}</div>
  </section>

  <section class="item">
    <h2><span class="num">07</span> 差异化与竞品</h2>
    <div class="core">市面替代方案、根本区别在哪</div>
    <div class="answer">{{item_07_main}}</div>
  </section>

  <section class="item">
    <h2><span class="num">08</span> 市场</h2>
    <div class="core">盘子多大、增速、所处阶段</div>
    <div class="answer">{{item_08_main}}</div>
  </section>

  <section class="item">
    <h2><span class="num">09</span> 商业模式</h2>
    <div class="core">谁付费、付什么、付多少、为什么持续付</div>
    <div class="answer">{{item_09_main}}</div>
  </section>

  <section class="item">
    <h2><span class="num">10</span> 增长杠杆</h2>
    <div class="core">内容、社交、激励、还是供给侧</div>
    <div class="answer">{{item_10_main}}</div>
    <div class="ops"><span class="ops-label">运营补充</span>双边产品要看供需关系<br>{{item_10_ops}}</div>
  </section>

  <footer class="bottom">
    一页准备稿 · 不是结论 · {{cmo_name}} 反馈后再迭代
  </footer>
</main>
</body>
</html>
