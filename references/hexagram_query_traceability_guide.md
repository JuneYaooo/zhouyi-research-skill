# 问卦解读与溯源指南

本指南用于用户已经起卦，或要求 Skill 代为排卦、解卦时。它规定如何把本卦、动爻、变卦连接到原文、注疏、课程和图片证据。

## 能做到什么

- 64 卦均可定位原文、卦辞、爻辞、彖传、象传。
- 64 卦均有学习型蒸馏卡，可给出核心处境、六爻节奏和义理提醒。
- 64 卦均有注疏对读卡，包含王弼/朱熹首轮精修对读。
- 孔颖达、李鼎祚已切到卦辞、彖、象、六爻、用九/用六、文言等结构段，可精确查动爻证据。
- 课程图片可支持卦爻结构、动爻、变卦、时位中正、乾坤专题等视觉证据。

## 不能承诺什么

- 不能把占筮解读说成确定预测。
- 林义正课程不是 64 卦逐卦详讲；除乾坤和通用方法外，多数卦没有专门课堂图片。
- 自动切分的孔/李结构段是检索层，不是最终校勘本；逐字引用前仍需校对。

## 标准回答顺序

1. 排盘：说明本卦、动爻、变卦和采用的起卦规则。
2. 原文：列本卦卦辞、动爻爻辞；必要时列变卦卦辞。
3. 卦义：用蒸馏卡说明核心处境和六爻节奏。
4. 注疏：按问题需要引用王弼/朱熹对读；精确动爻查孔/李逐段索引。
5. 课程：若问题涉及方法，引用课程笔记和图片；若无该卦专图，应明说只引用通用方法图。
6. 综合：把解读标为象征分析、决策反思或文化占筮练习。

## 最小溯源格式

```text
本卦：034 大壮；动爻：六五；变卦：043 夬。
原文：`source_courses/zhouyi/documents/hexagrams_raw/034_大壯.md`。
蒸馏：`source_courses/zhouyi/documents/hexagrams_distilled/034_大壯.md`。
注疏：`source_courses/zhouyi/documents/commentaries/by_hexagram/034_大壯.md`。
动爻证据：`source_courses/zhouyi/documents/commentaries/raw/kong-yingda-zhouyi-zhengyi/line_sections/034_大壯.md` 中 `yao_5`；李鼎祚同卦 `line_sections/034_大壯.md` 中 `yao_5`。
图片：若只讲动爻/变卦方法，用 p04-p06 通用卦爻结构/变卦关键帧；若无该卦专图，明确说明。
```

## 审计入口

- Markdown：`hexagram_query_traceability_audit.md`
- JSON：`hexagram_query_traceability_audit.json`
