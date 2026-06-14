# 王弼《周易注》抓取状态

## 当前状态

- Wikisource 全览页：浏览器可访问，但命令行 HTTPS 连接超时，未作为本轮自动抓取来源。
- CText 条目页：命令行可访问，已保存目录页 `ctext_index.html`。
- 已从 CText 条目页解析出 69 个章节：
  - 1-64：六十四卦。
  - 65-66：《系辞》上、下。
  - 67：《说卦》。
  - 68：《序卦》。
  - 69：《杂卦》。

## 已生成

- `chapter_index.json`
- `chapter_index.md`
- `chapters/001_乾_quanxue.html` 至 `chapters/069_雜卦_quanxue.html`
- `chapters/001_乾_quanxue.md` 至 `chapters/069_雜卦_quanxue.md`
- `documents/commentaries/by_hexagram/001_乾.md` 至 `064_未濟.md`
- `documents/commentaries/by_appendix/065_系辭上.md` 至 `069_雜卦.md`
- `documents/commentaries/wang_bi_concept_index.md`
- `documents/commentaries/wang_bi_concept_index.json`
- `documents/commentaries/by_hexagram/001_乾.md` 至 `064_未濟.md` 已补首轮王弼/朱熹人工精修对读段。

## 正文补源

- 劝学网《周易注》001-069 页可直接访问，已保存 raw HTML 并解析为 Markdown。
- URL 规律：`https://www.quanxue.cn/qt_mingxiang/zhouyizhu/zhouyizhu{index:02d}.html`
- 抓取脚本：`scripts/fetch_quanxue_wang_bi_chapters.py`
- 解析脚本：`scripts/parse_quanxue_wang_bi_chapter.py`
- 章节索引脚本：`scripts/parse_wang_bi_ctext_index.py`
- 对读卡生成脚本：`scripts/build_wang_bi_by_hexagram_cards.py`
- 传文入口卡脚本：`scripts/build_wang_bi_appendix_cards.py`
- 逐卦注文索引脚本：`scripts/insert_wang_bi_commentary_index.py`
- 传文注文索引脚本：`scripts/insert_wang_bi_appendix_index.py`
- 术语快速索引脚本：`scripts/build_wang_bi_concept_index.py`
- 校对状态：001-069 均待与 Wikisource/CText/影印本交叉校对。

## 下一步

1. 对 001-069 正文做 Wikisource/CText/影印本交叉校对。
2. 从 65-69 传文正文中人工抽取主题要点，升级为精修专题卡。
3. 从 65-69 传文入口卡继续抽取人工主题要点，并建立与 64 卦的反向链接。
4. 孔颖达逐卦 URL 入口、李鼎祚逐卦卷页入口已补入；后续补 local raw 和逐字校勘。

## 边界

- CText 页面明确提示不要使用自动下载软件大量下载网页；后续抓取必须限速、限量、可中断。
- 若正文抓取受限，保留章节索引和外部链接作为可用研究入口。
