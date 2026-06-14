# 周易传统注疏层资料清单

本目录用于补齐周易 Skill 的传统注疏层。当前先建立来源、研究用途、路径与蒸馏计划；逐卷全文和逐卦对读会在后续批次继续补齐。

## 入库原则

- 只入库公有领域或明确可公开使用的古籍文本。
- 现代出版社整理本只做书目信息、页码索引、短摘录和个人笔记，不录整章全文。
- 注疏解释必须和原典层分开，不能把后人解释写成经文原意。
- 每条解释尽量标注：注本、卷次、卦名、爻位、原文关键词、解释要点。

## 已选注疏

### 王弼、韩康伯《周易注》

- 本地代号：`wang-bi-zhouyi-zhu`
- 时代/类型：魏晋义理派核心注本；王弼注上下经，韩康伯注《系辞》《说卦》《序卦》《杂卦》等传文。
- 公开入口：`https://zh.wikisource.org/wiki/周易註_(四庫全書本)`
- 全览入口：`https://zh.wikisource.org/wiki/周易註_(四庫全書本)/全覽`
- 版权状态：维基文库页面标记为公有领域。
- 蒸馏用途：
  - 补“义理派解释层”。
  - 给每卦卡片增加“王弼义理解释”。
  - 与林义正课程中的“义理、象数、诠释问题”对读。
- 优先级：P0。

### 朱熹《原本周易本义》

- 本地代号：`zhu-xi-zhouyi-benyi`
- 时代/类型：宋代理学注本，强调象占与义理关系。
- 公开入口：`https://zh.wikisource.org/wiki/原本周易本義_(四庫全書本)`
- 本地 raw 来源：Kanripo `KR1a0031`，GitHub `https://github.com/kanripo/KR1a0031`。
- 本地卷索引：`raw/zhu-xi-zhouyi-benyi/volume_index.md` 与 `.json`。
- 版权状态：维基文库页面标记为公有领域。
- 蒸馏用途：
  - 补“宋代理学解释层”。
  - 和王弼注做“义理派 vs 理学/象占”对照。
  - 给学习者提供宋学系统中的读法。
- 优先级：P1。

### 孔颖达《周易正义》

- 本地代号：`kong-yingda-zhouyi-zhengyi`
- 时代/类型：唐代经学注疏系统，十三经注疏传统的重要入口。
- 公开入口：`https://zh.wikisource.org/wiki/周易正義`
- 本地入口索引：`raw/kong-yingda-zhouyi-zhengyi/hexagram_map.md` 与 `.json`。
- Kanripo raw 来源：`KR1a0007`，本地 `raw/kong-yingda-zhouyi-zhengyi/kanripo/` 与 `volumes/`。
- 当前状态：64 卦 Wikisource 逐卦页面 URL 已建索引；Kanripo raw TXT 14 个文件和 Markdown 转写已接入；64 个逐卦摘录与 580 个卦/爻/经传结构段索引已生成；逐句精修与逐字校勘待继续。
- 版权状态：古籍文本，维基文库收录。
- 蒸馏用途：
  - 补“经学注疏层”。
  - 查传统训诂、章句和疏解依据。
  - 用于重要概念的学术追溯。
- 优先级：P1。

### 李鼎祚《周易集解》

- 本地代号：`li-dingzuo-zhouyi-jijie`
- 时代/类型：唐代集解，汇集汉魏以来多家易说。
- 公开入口：`https://zh.wikisource.org/wiki/周易集解_(四庫全書本)`
- 本地入口索引：`raw/li-dingzuo-zhouyi-jijie/page_index.md` 与 `hexagram_map.md`。
- Kanripo raw 来源：`KR1a0008`，本地 `raw/li-dingzuo-zhouyi-jijie/kanripo/` 与 `volumes/`。
- 当前状态：17 卷 Wikisource URL 已建索引；Kanripo raw TXT 18 个文件和 Markdown 转写已接入；64 个逐卦摘录与 580 个卦/爻/经传结构段索引已生成；逐句精修与逐字校勘待继续。
- 版权状态：维基文库页面标记为公有领域。
- 蒸馏用途：
  - 补“汉易、象数、诸家异说索引层”。
  - 对某卦某爻有多家解释时，提供比较入口。
  - 与王弼“廓除象数”的路线形成对照。
- 优先级：P2。

## 注疏层目标结构

```text
documents/commentaries/
├── commentary_source_inventory.md
├── commentary_distillation_index.json
├── commentary_research_guide.md
├── wang_bi_concept_index.md
├── wang_bi_concept_index.json
├── raw/
│   ├── wang-bi-zhouyi-zhu/
│   ├── zhu-xi-zhouyi-benyi/
│   ├── kong-yingda-zhouyi-zhengyi/
│   └── li-dingzuo-zhouyi-jijie/
├── distilled/
│   ├── wang-bi-zhouyi-zhu.md
│   ├── zhu-xi-zhouyi-benyi.md
│   ├── kong-yingda-zhouyi-zhengyi.md
│   └── li-dingzuo-zhouyi-jijie.md
└── by_hexagram/
    ├── 001_乾.md
    ├── 002_坤.md
    ├── 003_屯.md
    ├── ...
    ├── 064_未濟.md
    └── ...
└── by_appendix/
    ├── 065_系辭上.md
    ├── 066_系辭下.md
    ├── 067_說卦.md
    ├── 068_序卦.md
    └── 069_雜卦.md
```

## 后续蒸馏步骤

1. 对王弼、朱熹现有 raw 做 Wikisource/CText/影印本交叉校勘。
2. 在已生成的孔颖达、李鼎祚逐段索引基础上做逐句精修、经文/注文/疏文拆分和校勘。
4. 生成每本注疏的“解释风格卡”。
5. 生成术语/主题反查索引，例如当前的 `wang_bi_concept_index.md` 与 `.json`。
6. 扩展 `by_hexagram/<卦>.md`，把原典、王弼、朱熹、孔疏、集解并列为可引用对读。
7. 更新周易研究 Skill 的 `zhouyi_research_map.md` 和 `SKILL.md`。
