<div align="center">

# zhouyi-research-skill

**把《周易》原文、四家注疏、林义正《易经》课程和板书图片整理成可检索、可溯源的 Agent Skill。**

Codex / Claude Code / OpenClaw Skill。装进 agent 后，可以用自然语言查卦、问卦、比较注疏、复习课程、检索板书/PPT关键帧，并在回答中返回证据层、文件路径、讲次、时间戳和图片路径。

[![Skill](https://img.shields.io/badge/Agent-Skill-orange.svg)](./SKILL.md)
[![Zhouyi](https://img.shields.io/badge/%E5%91%A8%E6%98%93-64%E5%8D%A6-green.svg)](./references/systematic_source_guide.md)
[![Evidence](https://img.shields.io/badge/evidence-text%20%2B%20image-blue.svg)](./references/image_evidence_index.md)

</div>

---

## 课程蒸馏方法

本项目来自 `lineage-skill` 的课程蒸馏流程：把原典、注疏、课程讲稿、ASR 转写、视觉关键帧和索引审计整理成一个可迁移的 Skill 包。当前仓库是独立精简版，只保留运行时回答和溯源需要的材料。

## 能做什么

- **查 64 卦**：检索卦辞、爻辞、彖象、文言、原文卡和蒸馏卡。
- **问卦/解卦**：支持数字起卦后的本卦、动爻、变卦、互证材料路由；输出象征性分析，不做确定性预测。
- **四家注疏对读**：按卦和爻定位王弼、朱熹、孔颖达、李鼎祚相关材料。
- **课程学习**：围绕林义正《易经》解读 14 讲整理成书史、经传结构、筮占、诠释史、乾坤卦解等主题。
- **图片证据**：已接入 166 张模型精选关键帧，可按讲次、时间戳、关键词和图片路径追溯板书/PPT/卦画。
- **学习计划与复习**：按原典、注疏、课程、图片证据分层生成复习路线。
- **证据分层回答**：回答时区分原文、注疏、课程笔记、图片证据和推论。

## 适合哪些场景

| 场景 | 适合程度 | 说明 |
| --- | --- | --- |
| 学习《周易》六十四卦 | 很适合 | 64 卦原文卡、蒸馏卡和注疏入口齐全。 |
| 数字起卦后的学习型解读 | 很适合 | 可按本卦、动爻、变卦、注疏和课程证据逐层分析。 |
| 查王弼/朱熹对某卦某爻的解释 | 很适合 | 64 卦对读卡已接入王弼、朱熹首轮精修。 |
| 查孔颖达《周易正义》或李鼎祚《周易集解》 | 适合 | 已有逐卦逐段索引，各 580 段；逐字引用前仍建议校勘。 |
| 找林义正课程板书、PPT或卦画 | 适合 | 166 张精选图在 `assets/keyframes/...`，索引在 `references/image_evidence_index.md`。 |
| 整理课程复习笔记 | 适合 | 可按讲次、主题、关键词、图像证据生成复习材料。 |
| 预测天气、彩票、比赛结果 | 不适合 | 本 Skill 不提供确定性预测或事实预报。 |
| 重大决策替代专业意见 | 不适合 | 问卦结果只用于象征分析、反思和学习。 |

## 资料模块

| 模块 | 入口文件 | 用途 |
| --- | --- | --- |
| 系统溯源指南 | [`references/systematic_source_guide.md`](./references/systematic_source_guide.md) | 顶层资料层级、检索路径和最小溯源格式。 |
| 周易研究地图 | [`references/zhouyi_research_map.md`](./references/zhouyi_research_map.md) | 原典、注疏、课程、图片证据的完整结构图。 |
| 问卦路由 | [`references/hexagram_query_traceability_guide.md`](./references/hexagram_query_traceability_guide.md) | 起卦、动爻、变卦、证据链和回答边界。 |
| 问卦覆盖审计 | [`references/hexagram_query_traceability_audit.md`](./references/hexagram_query_traceability_audit.md) | 64 卦文本路由覆盖状态和已知缺口。 |
| 图片证据索引 | [`references/image_evidence_index.md`](./references/image_evidence_index.md) | 14 讲、166 张精选关键帧、时间戳和图片路径。 |
| 64 卦原文卡 | [`references/source_courses/zhouyi/documents/hexagrams_raw`](./references/source_courses/zhouyi/documents/hexagrams_raw) | 卦辞、爻辞、彖象等原文入口。 |
| 64 卦蒸馏卡 | [`references/source_courses/zhouyi/documents/hexagrams_distilled`](./references/source_courses/zhouyi/documents/hexagrams_distilled) | 面向学习和解卦的问题化整理。 |
| 四家注疏 | [`references/source_courses/zhouyi/documents/commentaries`](./references/source_courses/zhouyi/documents/commentaries) | 王弼、朱熹、孔颖达、李鼎祚索引和对读卡。 |
| 林义正课程 | [`references/source_courses/lin-yizheng-yijing-jiedu`](./references/source_courses/lin-yizheng-yijing-jiedu) | 14 讲笔记、转写、深蒸馏和视觉分析。 |
| 图片资产 | [`assets/keyframes/lin-yizheng-yijing-jiedu`](./assets/keyframes/lin-yizheng-yijing-jiedu) | 精选板书/PPT/卦画截图。 |

## 目录结构

```text
.
├── SKILL.md                          # Skill 入口和检索规则
├── agents/                           # OpenAI/OpenClaw UI 元数据
├── assets/
│   └── keyframes/                    # 166 张精选图片资产
├── references/
│   ├── systematic_source_guide.md    # 顶层溯源入口
│   ├── zhouyi_research_map.md        # 研究结构图
│   ├── hexagram_query_*              # 问卦/动爻/变卦路由与审计
│   ├── image_evidence_index.*        # 图片证据索引
│   └── source_courses/
│       ├── zhouyi/                   # 原典、64 卦卡、四家注疏索引
│       └── lin-yizheng-yijing-jiedu/ # 课程笔记、转写、深蒸馏、视觉分析
├── scripts/
│   ├── search_course_notes.py        # 文本关键词检索
│   └── search_images.py              # 图片证据检索
├── install_as_skill.sh               # 安装到本机 agent skill 目录
└── validate.sh                       # 本地一致性校验
```

## 安装

### 方式一：让 AI 自己装

把下面这段 prompt 丢给你的 AI 助手：

```text
帮我安装 zhouyi-research-skill：
<这个仓库的 Git 地址或本地路径>
```

agent 可以 clone 或使用本地目录，再把 Skill 安装到对应的 skills 目录。

### 方式二：手动安装

```bash
cd /Users/june/code/github/zhouyi-research-skill
bash install_as_skill.sh --target codex
# 或
bash install_as_skill.sh --target claude
# 或
bash install_as_skill.sh --target openclaw
```

脚本会把 Skill 装到：

- Codex: `~/.codex/skills/zhouyi-research-skill/`
- Claude Code: `~/.claude/skills/zhouyi-research-skill/`
- OpenClaw: `~/skills/zhouyi-research-skill/`

装完后重启对应 agent，让 skill 元数据重新加载。

## 使用示例

```text
用 zhouyi-research-skill 帮我解释乾卦九二，分别看原文、王弼、朱熹和林义正课程。
```

```text
用 zhouyi-research-skill 数字起卦：4 17 29。我问的是工作选择，给我本卦、动爻、变卦和溯源。
```

```text
用 zhouyi-research-skill 查坎卦的卦辞、爻辞、象传和孔颖达逐段索引。
```

```text
用 zhouyi-research-skill 找林义正课程里讲七八九六、老少阴阳的板书图片。
```

```text
用 zhouyi-research-skill 整理一个 7 天入门复习计划：经传结构、八卦、筮占、乾坤卦解。
```

命令行也可以直接检索：

```bash
python3 scripts/search_course_notes.py 乾卦
python3 scripts/search_course_notes.py 王弼 无咎
python3 scripts/search_images.py 七八九六 老少阴阳
python3 scripts/search_images.py 乾卦 六爻
```

## 回答边界

- 问卦解读用于象征分析、学习和决策反思，不作为确定性预测。
- 不能替代天气、体育、金融等事实预测；这类问题应使用实时数据源。
- 课程图片不是 64 卦逐卦全覆盖；多数卦使用通用卦爻结构、动爻、变卦、时位中正课程证据。
- 孔颖达、李鼎祚逐段索引是检索层；逐字引用前仍需校勘。
- ASR 转写和视觉识别都属于一手整理证据，引用精确原话或手写字时应核对官方视频或讲义。

## 精简策略

运行包只保留回答和溯源需要的材料：

- 保留：64 卦原文卡、蒸馏卡、注疏卡、孔/李逐段索引、课程笔记、ASR、深蒸馏、166 张精选图、每讲精选图 manifest。
- 移除：候选帧、筛选 sheet、过滤帧图片、原视频/音频目录、Bilibili 下载中间元数据、重建脚本。
- 清理：删除构建期绝对路径、来源目录字段和音频文件路径字段，索引路径统一为包内相对路径。
- 图片：尝试过 Squoosh CLI，但当前 Node 23 环境下 WASM 加载失败；已用 Pillow 做保守 JPEG optimize，166 张精选图约 5.2MB。

## 校验

```bash
./validate.sh
```

校验会检查 64 卦问卦路由、孔颖达/李鼎祚逐段索引、166 张图片存在性、旧构建路径残留、音视频/失败下载残留、空目录和索引路径可达性。

## 当前覆盖

- 64 卦原文、蒸馏卡、注疏对读卡齐全。
- 王弼/朱熹 64 卦首轮精修对读已接入。
- 孔颖达、李鼎祚均有 64 卦逐段索引，各 580 段。
- 林义正《易经》解读 14 讲已整理课程笔记、ASR、深蒸馏和视觉分析。
- 图片证据已接入 166 张模型精选关键帧，位于 `assets/keyframes/lin-yizheng-yijing-jiedu/`。
- 官方 PPT/讲义仅保留 file_id 与下载规划，原文件和 slide/page 级索引仍待手动补充。
