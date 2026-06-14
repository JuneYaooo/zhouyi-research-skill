# 周易研究 Skill 结构图

本文件用于把当前已蒸馏的资料组织成一个可研究、可检索、可溯源的周易 Skill。它不替代原典、注本或课程笔记，只规定资料分层、查询顺序和证据边界。

## 总体定位

这个 Skill 适合作为“周易研究助手”，而不是单一课程复读器。当前资料应分成两条主线：

1. **原典与六十四卦卡片层**：以公有领域《易经》文本为底本，保存 64 卦原文、卦辞、爻辞和第一轮学习卡片。
2. **传统注疏层**：以王弼、朱熹、孔颖达、李鼎祚等公有领域注疏建立解释史依据。
3. **现代课程导读层**：以林义正《易经》解读课程为已深蒸馏课程，提供成书史、结构术语、筮占方法史、诠释问题、乾坤卦解和综合要义。

两层不要合并成一个无来源的解释。回答时先判断问题属于原典、术语结构、课程解释、视觉证据、学习规划还是研究比较，再进入对应材料。

## 推荐 Skill 目录结构

```text
references/
├── zhouyi_research_map.md                         # 本文件：研究导航与资料分层
├── hexagram_query_traceability_guide.md           # 问卦/动爻/变卦回答路由
├── hexagram_query_traceability_audit.md/json      # 64 卦问卦溯源覆盖审计
├── course_digest.md                               # 多课程打包摘要
├── course_package.json                            # 结构化课程包
├── lesson_index.json                              # 讲次/模块索引
├── evidence_map.json                              # 证据地图
└── source_courses/
    ├── zhouyi/                                    # 原典与六十四卦卡片层
    │   └── documents/
    │       ├── hexagram_index.json
    │       ├── hexagram_distillation_index.json
    │       ├── hexagrams_raw/
    │       ├── hexagrams_distilled/
    │       ├── commentaries/
    │       └── source_inventory.md
    └── lin-yizheng-yijing-jiedu/                  # 林义正课程导读层
        ├── index/
        │   ├── content_index.md
        │   ├── evidence_path_guide.md
        │   └── distillation_quality_audit.md
        ├── deep_distillation/
        ├── analysis/lesson_notes/
        ├── transcripts/
        ├── keyframe_selection/
        └── visual_analysis_filtered/
assets/
└── keyframes/
    └── lin-yizheng-yijing-jiedu/                  # 166 张模型精选关键帧
```

## 资料分层

### A. 原典层：六十四卦文本与卡片

用途：
- 查某一卦的卦辞、爻辞、基本义理和学习提示。
- 给课程中的乾、坤、坎、离、咸、恒等卦名提供原文锚点。
- 区分“原典文本”与“现代解释”。

入口：
- `source_courses/zhouyi/documents/hexagram_index.json`
- `source_courses/zhouyi/documents/hexagram_distillation_index.json`
- `source_courses/zhouyi/documents/hexagrams_raw/`
- `source_courses/zhouyi/documents/hexagrams_distilled/`
- `source_courses/zhouyi/documents/source_inventory.md`

使用规则：
- 回答卦辞、爻辞、卦名、卦序时，优先查原典层。
- 现代阐释必须标明来自课程、注本笔记或你的推论。
- 目前原典层主要是公有领域文本和第一轮学习卡片，不等同于完整学术注疏。

### B. 传统注疏层：王弼、朱熹、孔颖达、李鼎祚

定位：
- 这是连接“原典文本”和“现代课程解释”的解释史层。
- 它用于回答“某句为什么这样解”“不同注家怎么分歧”“义理、象数、经学注疏如何分层”等问题。

入口：
- `source_courses/zhouyi/documents/commentaries/commentary_source_inventory.md`
- `source_courses/zhouyi/documents/commentaries/commentary_research_guide.md`
- `source_courses/zhouyi/documents/commentaries/commentary_distillation_index.json`
- `source_courses/zhouyi/documents/commentaries/wang_bi_concept_index.md`
- `source_courses/zhouyi/documents/commentaries/wang_bi_concept_index.json`

当前状态：
- 已完成四种注疏的来源索引与研究指南。
- 王弼《周易注》已建立 69 章 CText 索引；001-064 卦与 65-69 传文已补入劝学网 raw HTML 与解析 Markdown，并在章节索引中标为 `raw-parsed`。
- 已建立 001-064 逐卦注疏对读入口卡；001-064 已补首轮王弼/朱熹人工精修对读段，并保留自动抽取的王弼注文索引用于回查 raw。
- 已建立 65-69 传文专题入口卡，并加入自动抽取的传文正文/注文索引和首轮人工主题精修，覆盖《系辞》上、下，《说卦》，《序卦》，《杂卦》。
- 已生成王弼术语快速索引，支持按义理、爻位、吉凶、乾坤生成、人事政治、传文结构等主题反查 69 章。
- 朱熹《原本周易本义》已从 Kanripo `KR1a0031` 抓取 15 卷 raw TXT 并解析为 Markdown；001-064 逐卦卡已接入朱熹经文注入口。
- 六十四卦已完成首轮王弼/朱熹人工精修对读，可直接回答两家异同的基础问题。
- 孔颖达《周易正义》已建立 64 卦 Wikisource 逐卦 URL 入口索引，并从 Kanripo `KR1a0007` 接入 14 个 raw TXT/Markdown 文件，64 个逐卦摘录和 580 个结构段索引已生成。
- 李鼎祚《周易集解》已建立 17 卷 Wikisource URL 索引、64 卦到卷页映射，并从 Kanripo `KR1a0008` 接入 18 个 raw TXT/Markdown 文件，64 个逐卦摘录和 580 个结构段索引已生成。
- 待继续：王弼 65-69 传文卡与 64 卦逐卦卡的反向链接和校勘；孔颖达、李鼎祚逐句精修、逐字校勘与四家异同对读。

优先级：
1. 王弼/韩康伯《周易注》：义理派解释层。
2. 朱熹《周易本义》：宋学解释层。
3. 孔颖达《周易正义》：经学注疏层。
4. 李鼎祚《周易集解》：诸家旧说与象数层。

### C. 课程导读层：林义正《易经》解读

定位：
- 这是当前已深蒸馏的视频课程，最适合作为“周易研究入门框架”和“经传合读/义理问题导读”。
- 它不应覆盖原典层，而应作为解释框架、术语地图和学习路线。

已整理内容：
- 14 讲音频转写与逐讲提取式讲义。
- 约 22.1 小时课程、约 31 万字 ASR 草稿。
- 课程深蒸馏：模块图谱、概念索引、讲次连接、卦卡连接。
- 视觉证据：166 张模型精选关键帧、594 张过滤证据帧、分讲视觉分析。
- 质量审计和证据路径指南。

课程模块：

| 模块 | 讲次 | 研究用途 |
| --- | --- | --- |
| 成书史 | p01-p03 | 区分广义/狭义《易经》《周易》，理解经、传、三易、数字卦、占筮背景 |
| 结构与术语 | p04 | 建立卦、爻、位、时、中正、经传结构、八卦方位等术语骨架 |
| 筮占方法史 | p05-p07 | 理解传统筮法和象数方法的历史位置；只作文化与方法史研究，不作确定性预测 |
| 诠释问题 | p08-p10 | 学习如何区分原文、传文、注释、现代解释和哲学化理解 |
| 乾坤卦解 | p11-p13 | 用乾坤两卦进入义理、人文理性、时位中正和生命/文化结构 |
| 综合要义 | p14 | 汇总课程对《易经》整体精神、学习方法和现代意义的理解 |

入口：
- `source_courses/lin-yizheng-yijing-jiedu/index/evidence_path_guide.md`
- `source_courses/lin-yizheng-yijing-jiedu/index/content_index.md`
- `source_courses/lin-yizheng-yijing-jiedu/deep_distillation/linyizheng_deep_distillation.md`
- `source_courses/lin-yizheng-yijing-jiedu/analysis/lesson_notes/`
- `source_courses/lin-yizheng-yijing-jiedu/transcripts/`

### D. 视觉证据层：关键帧与板书/PPT

用途：
- 回答涉及板书结构、PPT 页面、图示、八卦图、卦爻排列、课堂示意时使用。
- 给“课程里是否讲过某张图/某个结构”提供路径。

入口优先级：
1. `source_courses/lin-yizheng-yijing-jiedu/keyframe_selection/model_keyframe_summary.md`
2. `source_courses/lin-yizheng-yijing-jiedu/keyframe_selection/*_model_keyframes_manifest.json`
3. `assets/keyframes/lin-yizheng-yijing-jiedu/<lesson>/frame_XXXX.jpg`
4. `source_courses/lin-yizheng-yijing-jiedu/visual_analysis_filtered/`（文字分析；过滤帧图片不随运行包附带）
5. `source_courses/lin-yizheng-yijing-jiedu/documents/official_slide_material_index.md`，用于确认官方讲义/PPT file_id、手动下载落位和 slide/page 级索引状态。

引用规则：
- 视觉断言必须尽量给出讲次、时间戳、图片路径和 manifest。
- 模型精选关键帧优先于等间隔候选帧。
- 本运行包不附带候选帧、过滤帧图片或筛选 sheet；需要看图时只引用 `assets/keyframes/lin-yizheng-yijing-jiedu/`。
- 手写字、黑板细节、ASR 原话都视为草稿证据；重要结论应交叉核对。

### E. 研究任务层

按问题类型选择入口：

| 用户问题类型 | 第一入口 | 第二入口 |
| --- | --- | --- |
| “某卦怎么读？” | `hexagrams_distilled/<卦>.md` | 注疏层对读 + 林义正课程中的卦卡连接 |
| “我起到某卦某爻，怎么解？” | `hexagram_query_traceability_guide.md` | 本卦/变卦原文、蒸馏卡、注疏卡、孔/李逐段索引 |
| “乾/坤在这门课里怎么讲？” | `deep_distillation/linyizheng_deep_distillation.md` | p11-p13 讲义、关键帧 manifest、原典卦卡、注疏层 |
| “经和传怎么区分？” | p01-p04 讲义与深蒸馏 | 原典 source inventory |
| “筮占怎么理解？” | p05-p07 讲义 | 原典层与边界规则 |
| “王弼、朱熹、现代解释怎么分层？” | `commentaries/commentary_research_guide.md` | 逐卦卡中的王弼/朱熹入口 + p08-p10 讲义 |
| “王弼怎么讲某个术语/主题？” | `commentaries/wang_bi_concept_index.md` | 逐卦卡、传文卡、raw Markdown |
| “课程里有没有这张图/板书？” | keyframe summary | filtered visual analysis |
| “给我学习计划” | study_paths.md | 课程模块表 + 六十四卦卡片 |

## 回答格式建议

研究型回答优先使用这个结构：

1. **结论**：先给简明判断。
2. **证据层级**：说明来自原典、林义正课程、视觉证据、课程综合还是推论。
3. **来源路径**：给文件路径、讲次、时间戳或图片路径。
4. **解释**：展开概念、脉络和必要比较。
5. **边界**：说明 ASR、视觉识别、现代阐释或资料缺口。

## 当前缺口

- 现代出版物只适合做索引、摘要和短摘录，不应整书入库。
- 问卦路由已建：`hexagram_query_traceability_guide.md` 和审计表覆盖 64/64 卦；它能保证文本和注疏溯源，不保证每卦都有课程专图或现实预测能力。
- 王弼《周易注》当前已完成 001-069 raw HTML 与解析 Markdown、001-064 逐卦入口卡、003-064 自动注文索引、65-69 传文专题入口卡、自动传文索引和首轮人工主题精修，并已生成术语快速索引；001-064 已完成王弼/朱熹首轮精修，仍待交叉校勘。
- 朱熹已完成 Kanripo 15 卷 raw/Markdown 与 64 卦自动入口；孔颖达、李鼎祚已完成 URL/卷页入口索引、Kanripo local raw/Markdown、64 个逐卦摘录和各 580 个卦/爻/经传结构段索引，仍待逐句精修、校勘和四家对读。
- 正式课程讲义/PPT 已建立 15 个官方材料 file_id 的手动下载和 slide/page 入库索引；原文件尚未完整入库，当前视频图像证据仍来自模型精选关键帧与过滤帧分析。
- ASR 转写是草稿，不适合当逐字精确引文。
