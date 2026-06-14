# 周易注疏层研究指南

## 为什么要加注疏层

当前周易 Skill 已有两层：

1. 原典与六十四卦卡片层。
2. 林义正《易经》解读课程导读层。

但如果要真正“可研究、可比较、可追溯”，还需要传统注疏层。否则回答容易停留在现代课程总结，缺少解释史依据。

## 四种注本的分工

| 注本 | 主要作用 | 适合回答的问题 |
| --- | --- | --- |
| 王弼《周易注》 | 义理派核心解释 | “这一卦背后的理是什么？”“为什么王弼这样解释？” |
| 朱熹《周易本义》 | 宋代理学与象占关系 | “朱子如何读这一卦？”“义理和象占怎么结合？” |
| 孔颖达《周易正义》 | 经学注疏与训诂依据 | “传统经学怎么疏解这句话？”“某词义有没有注疏依据？” |
| 李鼎祚《周易集解》 | 多家旧说、汉易象数 | “不同家怎么解释？”“象数系统有哪些说法？” |

## 回答时的证据层级

建议按以下顺序给出：

1. **原典**：卦辞、爻辞、彖传、象传。
2. **王弼/韩康伯**：义理派解释。
3. **朱熹**：宋学、象占和义理的处理。
4. **孔颖达**：经学疏解。
5. **李鼎祚**：诸家异说和象数补充。
6. **现代课程**：林义正课程或其他课程如何组织学习。
7. **学习者可用解释**：明确标为综合归纳或应用类比。

## 王弼层快速检索

王弼/韩康伯《周易注》已补一个自动术语索引：

- Markdown：`documents/commentaries/wang_bi_concept_index.md`
- JSON：`documents/commentaries/wang_bi_concept_index.json`

使用它回答概念型问题，例如“王弼怎么处理象和意”“无咎在哪些卦里密集出现”“太极/大衍主要在哪篇传文”。先用术语索引定位高频章节和例句线索，再回到逐卦卡、传文卡和 raw Markdown。索引只用于定位，不等同于校勘本或最终义理摘要。

## 朱熹层快速入口

朱熹《原本周易本义》已从 Kanripo `KR1a0031` 建立本地 raw 层：

- 卷索引：`documents/commentaries/raw/zhu-xi-zhouyi-benyi/volume_index.md`
- 卷索引 JSON：`documents/commentaries/raw/zhu-xi-zhouyi-benyi/volume_index.json`
- 抓取状态：`documents/commentaries/raw/zhu-xi-zhouyi-benyi/fetch_status.md`
- 逐卦入口：`documents/commentaries/by_hexagram/001_乾.md` 至 `064_未濟.md`

回答朱熹与王弼异同时，先读逐卦卡中的王弼入口和朱熹入口。朱熹层重点关注“筮得此卦”“其占”“象”“位”“变爻”等表达；王弼层重点关注义理、时位、乘承比应和本体化解释。两者逐字引用前都需要校对。

当前 001-064 六十四卦已补首轮王弼/朱熹人工精修对读段，回答两家异同时优先读取对应 `by_hexagram/` 卡片中的 `王弼 / 朱熹首轮精修对读`。

## 孔颖达、李鼎祚入口状态

孔颖达《周易正义》已建立 64 卦 Wikisource 逐卦 URL 索引，并从 Kanripo `KR1a0007` 接入 local raw：

- Markdown：`documents/commentaries/raw/kong-yingda-zhouyi-zhengyi/hexagram_map.md`
- JSON：`documents/commentaries/raw/kong-yingda-zhouyi-zhengyi/hexagram_map.json`
- 卷索引：`documents/commentaries/raw/kong-yingda-zhouyi-zhengyi/volume_index.md`
- 逐卦摘录索引：`documents/commentaries/raw/kong-yingda-zhouyi-zhengyi/hexagram_excerpt_index.md`
- 逐段索引：`documents/commentaries/raw/kong-yingda-zhouyi-zhengyi/line_section_index.md`
- 抓取状态：`documents/commentaries/raw/kong-yingda-zhouyi-zhengyi/fetch_status.md`

李鼎祚《周易集解》已建立 17 卷 URL 索引和 64 卦到卷页的入口映射，并从 Kanripo `KR1a0008` 接入 local raw：

- 卷页索引：`documents/commentaries/raw/li-dingzuo-zhouyi-jijie/page_index.md`
- 逐卦卷页映射：`documents/commentaries/raw/li-dingzuo-zhouyi-jijie/hexagram_map.md`
- Kanripo 卷索引：`documents/commentaries/raw/li-dingzuo-zhouyi-jijie/volume_index.md`
- 逐卦摘录索引：`documents/commentaries/raw/li-dingzuo-zhouyi-jijie/hexagram_excerpt_index.md`
- 逐段索引：`documents/commentaries/raw/li-dingzuo-zhouyi-jijie/line_section_index.md`
- 抓取状态：`documents/commentaries/raw/li-dingzuo-zhouyi-jijie/fetch_status.md`

当前本机直连 Wikisource 仍出现 SSL 握手超时，因此 Wikisource 只作为外部页面入口；本地 raw 改用 Kanripo 公开文本。孔、李两家都已切到逐卦摘录层，并生成卦辞、彖、象、六爻、用九/用六、文言等结构段索引；逐句精修和逐字校勘仍需继续。

## 重要边界

- 注疏不是原典本身，不可把注疏解释说成经文直接意思。
- 不同注本出现分歧时，保留分歧，不强行合并。
- 涉及占筮时，优先解释为传统方法史、象征系统和文本理解，不输出确定性预测。
- 现代课程解释要和传统注疏分开标注。

## 逐卦对读模板

```md
# <卦序> <卦名> 注疏对读

## 原典锚点
- 卦辞：
- 关键爻：
- 彖传：
- 象传：

## 王弼/韩康伯
- 解释要点：
- 关键词：
- 与原文连接：

## 朱熹
- 解释要点：
- 关键词：
- 与王弼异同：

## 孔颖达
- 疏解要点：
- 训诂/章句：
- 与前注关系：

## 李鼎祚
- 汇集诸说：
- 象数线索：
- 可比较点：

## 林义正课程连接
- 相关讲次：
- 课程解释：
- 视觉/板书证据：

## 学习归纳
- 稳定共识：
- 主要分歧：
- 应用边界：
```
