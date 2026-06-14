# 问卦检索与溯源覆盖审计

本文件检查用户问卦时，是否能从卦象/动爻稳定路由到原文、蒸馏解释、注疏和图片/课程证据。

## 结论

- 64 卦文本检索：64/64 可走完整文本路径。
- 孔颖达《周易正义》逐段索引：64 卦，共 580 段。
- 李鼎祚《周易集解》逐段索引：64 卦，共 580 段。
- 王弼/朱熹：64 卦逐卦卡已含首轮精修对读，具体爻句仍应回查 raw 章节或朱熹 Kanripo 卷。
- 课程/图片：6/64 卦有卦名直接命中的精选图片；其余卦主要使用课程中的通用解卦方法、爻位、变卦、时位中正图片证据。

## 问卦回答路由

1. 先确认用户问题、起卦法、本卦、动爻、变卦；没有问题背景时，只能给通用象义，不应硬断具体结果。
2. 原典层：读取本卦 `hexagrams_raw/<卦>.md`，动爻优先引用对应爻辞；再读取变卦原文作为趋势/转化背景。
3. 蒸馏层：读取本卦 `hexagrams_distilled/<卦>.md`，用核心处境、六爻节奏、义理归纳组织解释。
4. 注疏层：读取 `commentaries/by_hexagram/<卦>.md`；需要精确到爻时，进入孔/李 `line_sections/<卦>.md` 的 `yao_N` 段，并回查王弼/朱熹 raw。
5. 课程层：若涉及解卦方法、动爻、变卦、时位中正、卦爻结构，引用林义正课程 p04-p06、p11-p13 的笔记和图片；不要说每一卦都有课堂专讲。
6. 输出时分层标注：原文、注疏、课程、图片、综合推论。占筮解读只能作为象征分析/决策反思，不作确定性预测。

## 覆盖表

| 卦序 | 卦名 | 原文 | 蒸馏 | 注疏卡 | 孔段 | 李段 | 图片命中 | 状态 |
| --- | --- | --- | --- | --- | ---: | ---: | ---: | --- |
| 001 | 乾 | Y | Y | Y | 11 | 11 | 40 | complete-textual-route |
| 002 | 坤 | Y | Y | Y | 11 | 11 | 37 | complete-textual-route |
| 003 | 屯 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 004 | 蒙 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 005 | 需 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 006 | 訟 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 007 | 師 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 008 | 比 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 009 | 小畜 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 010 | 履 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 011 | 泰 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 012 | 否 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 013 | 同人 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 014 | 大有 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 015 | 謙 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 016 | 豫 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 017 | 隨 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 018 | 蠱 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 019 | 臨 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 020 | 觀 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 021 | 噬嗑 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 022 | 賁 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 023 | 剝 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 024 | 復 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 025 | 無妄 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 026 | 大畜 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 027 | 頤 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 028 | 大過 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 029 | 坎 | Y | Y | Y | 9 | 9 | 2 | complete-textual-route |
| 030 | 離 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 031 | 咸 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 032 | 恆 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 033 | 遯 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 034 | 大壯 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 035 | 晉 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 036 | 明夷 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 037 | 家人 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 038 | 睽 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 039 | 蹇 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 040 | 解 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 041 | 損 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 042 | 益 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 043 | 夬 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 044 | 姤 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 045 | 萃 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 046 | 升 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 047 | 困 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 048 | 井 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 049 | 革 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 050 | 鼎 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 051 | 震 | Y | Y | Y | 9 | 9 | 2 | complete-textual-route |
| 052 | 艮 | Y | Y | Y | 9 | 9 | 2 | complete-textual-route |
| 053 | 漸 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 054 | 歸妹 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 055 | 豐 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 056 | 旅 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 057 | 巽 | Y | Y | Y | 9 | 9 | 1 | complete-textual-route |
| 058 | 兌 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 059 | 渙 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 060 | 節 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 061 | 中孚 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 062 | 小過 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 063 | 既濟 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
| 064 | 未濟 | Y | Y | Y | 9 | 9 | 0 | complete-textual-route |
