# 周易 Skill 系统溯源指南

本文件是周易 Skill 的顶层导航。回答问题时先用它判断资料层级，再进入具体原典、注疏、课程或图片证据文件。

## 一次回答的证据层

| 层级 | 用途 | 首选入口 | 引用方式 |
| --- | --- | --- | --- |
| 原典层 | 卦辞、爻辞、卦序、经传文本锚点 | `source_courses/zhouyi/documents/hexagrams_distilled/` 与 `hexagrams_raw/` | 给出卦卡路径；必要时补原文卡路径 |
| 注疏层 | 王弼、朱熹、孔颖达、李鼎祚等解释史比较 | `source_courses/zhouyi/documents/commentaries/by_hexagram/` | 给出逐卦对读卡；追溯到 raw Markdown/HTML/TXT |
| 课程层 | 林义正课程的讲解脉络、术语框架、学习路线 | `source_courses/lin-yizheng-yijing-jiedu/analysis/lesson_notes/` 与 `deep_distillation/` | 给出讲次、笔记或深蒸馏路径；ASR 只作草稿证据 |
| 图片层 | 板书、PPT、卦画、图示、课堂结构 | `image_evidence_index.md` 与 `keyframe_selection/*_manifest.json` | 给出讲次、时间戳、精选图片路径、manifest 路径；候选帧不随运行包附带 |
| 包索引层 | 快速定位、覆盖状态、证据地图 | `zhouyi_research_map.md`、`course_package.json`、`evidence_map.json` | 用来选路，不替代原始证据 |
| 问卦路由层 | 起卦、动爻、变卦、象征解读的可溯源回答 | `hexagram_query_traceability_guide.md` 与 `hexagram_query_traceability_audit.md/json` | 先排盘，再分层给原文、注疏、课程、图片和推论 |

## 标准检索流程

1. 判断问题类型：原典、注疏、课程解释、图片证据、学习计划、研究比较。
2. 先打开本指南对应层级的入口文件，再查具体卡片或 manifest。
3. 如果结论跨层，按“原典 -> 注疏 -> 课程 -> 图片 -> 推论”的顺序组织。
4. 回答中明确标注来源层级。不要把课程综合、模型推论或 ASR 草稿写成原典结论。
5. 需要图片时必须给出可打开的图片路径；优先用模型精选关键帧，不够再用过滤帧视觉分析。

## 高频问题路由

| 用户问法 | 第一入口 | 追加证据 |
| --- | --- | --- |
| 某卦怎么读 | `source_courses/zhouyi/documents/hexagrams_distilled/<卦>.md` | `commentaries/by_hexagram/<卦>.md` |
| 已起卦/问卦怎么解 | `hexagram_query_traceability_guide.md` | 本卦与变卦 `hexagrams_raw/`、`hexagrams_distilled/`、`commentaries/by_hexagram/`、孔/李 `line_sections/` |
| 某爻/卦辞原文是什么 | `source_courses/zhouyi/documents/hexagrams_raw/<卦>.md` | 注疏 raw 文件 |
| 王弼怎么解释某卦 | `source_courses/zhouyi/documents/commentaries/by_hexagram/<卦>.md` | `raw/wang-bi-zhouyi-zhu/chapters/<编号>_<卦>_quanxue.md` |
| 王弼和朱熹有什么不同 | `commentaries/by_hexagram/<卦>.md` | 朱熹 `raw/zhu-xi-zhouyi-benyi/volume_index.md` 与对应卷 |
| 孔颖达正义怎么查 | `commentaries/by_hexagram/<卦>.md` | `raw/kong-yingda-zhouyi-zhengyi/line_section_index.md`、`hexagram_excerpt_index.md`、`hexagram_map.md` 与 `volume_index.md` |
| 李鼎祚集解怎么查 | `commentaries/by_hexagram/<卦>.md` | `raw/li-dingzuo-zhouyi-jijie/line_section_index.md`、`hexagram_excerpt_index.md`、`hexagram_map.md` 与 `volume_index.md` |
| 某术语如时、位、中、正、应 | `source_courses/zhouyi/documents/commentaries/wang_bi_concept_index.md` | p04、p06、p09、p11-p13 课程笔记与图片 |
| 课程里有没有某张图/板书 | `image_evidence_index.md` | `keyframe_selection/model_keyframe_summary.md` 与 per-lesson manifest |
| 官方 PPT/讲义是否入库 | `source_courses/lin-yizheng-yijing-jiedu/documents/official_slide_material_index.md` | `documents/material_download_attempts.md` 与 `manifests/official_course_manifest.json` |
| 乾坤卦课程怎么讲 | p11-p13 课程笔记 | 乾、坤原典卡，001/002 注疏对读卡，p11-p13 图片 |
| 经传结构、十翼 | p04 课程笔记 | p04 图片，原典 source inventory |
| 筮占方法史 | p05-p07 课程笔记 | p05-p07 图片；注意只作文化与方法史研究 |
| 学习计划 | `study_paths.md` | `zhouyi_research_map.md` 与课程模块表 |

## 图片引用规范

图片证据使用四件套：

- 讲次：如 `p11 乾坤卦解 (一)`
- 时间戳：如 `47:00`
- 图片路径：如 `source_courses/lin-yizheng-yijing-jiedu/keyframes_model_selected/p11/frame_0048.jpg`
- manifest：如 `source_courses/lin-yizheng-yijing-jiedu/keyframe_selection/p11_model_keyframes_manifest.json`

视觉断言只说明画面中可见的板书/PPT/图示；手写字、遮挡处、模型识别结果要标为“需核对”。若用户需要直接看图，优先列出 Markdown 链接。不要引用候选帧路径；本精简包只保留模型精选关键帧。

## 当前覆盖状态

- 原典层：64 卦原文卡与学习卡已完成。
- 问卦路由层：64 卦问卦检索审计已完成；64/64 可走原文、蒸馏、注疏卡、孔/李逐段索引的完整文本路径。
- 王弼《周易注》：69 章 raw HTML 与解析 Markdown 已接入；64 卦逐卦卡、65-69 传文卡已建；65-69 已补首轮人工主题精修；王弼术语索引已建。
- 朱熹《周易本义》：Kanripo `KR1a0031` 15 卷 raw TXT 与 Markdown 已接入；64 卦逐卦卡有朱熹入口。
- 人工精修对读：001-064 已完成王弼/朱熹首轮精修。
- 孔颖达《周易正义》：64 卦 Wikisource 逐卦 URL 入口已建；Kanripo `KR1a0007` raw TXT 14 个文件和 Markdown 转写已接入；64 个逐卦摘录与 580 个卦/爻/经传结构段索引已生成。
- 李鼎祚《周易集解》：17 卷 Wikisource URL 索引和 64 卦到卷页映射已建；Kanripo `KR1a0008` raw TXT 18 个文件和 Markdown 转写已接入；64 个逐卦摘录与 580 个卦/爻/经传结构段索引已生成。
- 林义正课程：14 讲课程笔记、ASR、深蒸馏、166 张模型精选关键帧、过滤帧视觉分析已接入。
- 官方讲义/PPT：15 个官方材料 file_id 已建手动下载与 slide/page 入库索引；原文件仍待浏览器手动下载。
- 尚缺：孔颖达、李鼎祚逐句精修、逐字校勘与四家精修对读；官方讲义/PPT 原文件和 slide/page 级图片索引完整入库。

## 回答时的最小溯源格式

简短回答也至少保留一行来源：

```text
来源：原典层 `.../hexagrams_raw/001_乾.md`；注疏层 `.../commentaries/by_hexagram/001_乾.md`；图片层 p11 47:00 `.../keyframes_model_selected/p11/frame_0048.jpg`。
```

如果没有材料支撑，直接说“当前包内未覆盖”，再说明下一步应补哪类材料。
