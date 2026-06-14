# 周易研究 Skill

这是从 `lineage-skill` 导出的独立、精简版周易研究 Skill。目录本身就是可安装/可分发的 Skill 包。

## 入口

- Skill 主入口：`SKILL.md`
- 系统溯源指南：`references/systematic_source_guide.md`
- 问卦解读指南：`references/hexagram_query_traceability_guide.md`
- 问卦覆盖审计：`references/hexagram_query_traceability_audit.md`
- 图片证据索引：`references/image_evidence_index.md`
- 周易研究地图：`references/zhouyi_research_map.md`

## 当前覆盖

- 64 卦原文、蒸馏卡、注疏对读卡齐全。
- 王弼/朱熹 64 卦首轮精修对读已接入。
- 孔颖达、李鼎祚均有 64 卦逐段索引，各 580 段。
- 林义正课程 14 讲、166 张模型精选关键帧已建立图片证据索引。

## 目录结构

```text
.
├── SKILL.md                         # Skill 入口和检索规则
├── agents/                          # OpenAI/OpenClaw UI 元数据
├── scripts/search_course_notes.py    # 轻量关键词检索工具
├── validate.sh                       # 本地一致性校验
└── references/
    ├── systematic_source_guide.md    # 顶层溯源入口
    ├── zhouyi_research_map.md        # 研究结构图
    ├── hexagram_query_*              # 问卦/动爻/变卦路由与审计
    ├── image_evidence_index.*        # 166 张精选图片索引
    └── source_courses/
        ├── zhouyi/                   # 原典、64 卦卡、四家注疏索引
        └── lin-yizheng-yijing-jiedu/ # 课程笔记、转写、精选关键帧
```

## 精简策略

运行包只保留回答和溯源需要的材料：

- 保留：原文卡、蒸馏卡、注疏卡、孔/李逐段索引、课程笔记、ASR、深蒸馏、166 张精选图、每讲精选图 manifest。
- 移除：候选帧、筛选 sheet、过滤帧图片、原视频/音频目录、Bilibili 下载中间元数据、重建脚本。
- 清理：删除构建期绝对路径、来源目录字段和音频文件路径字段，索引路径统一为包内相对路径。
- 图片：尝试过 Squoosh CLI，但当前 Node 23 环境下 WASM 加载失败；已用 Pillow 做保守 JPEG optimize，166 张精选图从约 6.0MB 压到约 5.2MB。

## 边界

- 问卦解读用于象征分析、学习和决策反思，不作为确定性预测。
- 课程图片不是 64 卦逐卦全覆盖；多数卦使用通用卦爻结构、动爻、变卦、时位中正课程证据。
- 孔颖达、李鼎祚逐段索引是检索层，逐字引用前仍需校勘。
- 候选帧数量会作为筛选背景保留在索引中，但候选帧图片本身不随本运行包附带。

## 校验

```bash
./validate.sh
```

校验会检查 64 卦问卦路由、孔颖达/李鼎祚逐段索引、166 张图片存在性、旧构建路径残留、音视频/失败下载残留、空目录和索引路径可达性。
