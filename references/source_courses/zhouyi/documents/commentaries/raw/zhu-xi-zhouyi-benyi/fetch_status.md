# 朱熹《原本周易本义》抓取状态

## 当前状态

- Wikisource 页面可作为公开入口，但本地命令行 HTTPS 握手反复超时，未作为自动抓取来源。
- CText 条目页返回人机验证页，未作为自动抓取来源。
- Kanripo `KR1a0031` GitHub Contents API 可稳定访问，已作为本轮 raw 来源。

## 已生成

- `kanripo/KR1a0031_000.txt` 至 `kanripo/KR1a0031_014.txt`
- `volumes/KR1a0031_000.md` 至 `volumes/KR1a0031_014.md`
- `volume_index.md`
- `volume_index.json`
- 001-064 逐卦卡中的 `朱熹《周易本义》入口`
- 001-064 六十四卦逐卦卡中的首轮王弼/朱熹人工精修对读段

## 脚本

- 抓取与解析：`scripts/fetch_kanripo_zhu_xi_benyi.py`
- 逐卦入口插入：`scripts/insert_zhu_xi_benyi_hexagram_index.py`

## 校对提示

- Kanripo 文本中存在异体字、OCR/录入差异和少量疑似误字，例如 `剥/剝`、`无妄/無妄`、`頥/頤`、`天過/大過`、`習坎/坎`、`怕/恆`、`兊/兌` 等。
- 当前逐卦入口脚本已用别名表保证 64 卦均能定位，但逐字引用前仍需与 Wikisource/影印本交叉校对。

## 下一步

1. 补朱熹传文层与 65-69 专题卡连接。
2. 建立朱熹关键词索引：象、占、筮、变、位、中正、贞。
3. 补朱熹传文层与 65-69 专题卡的连接。
4. 孔颖达《周易正义》和李鼎祚《周易集解》入口索引已建；后续补 local raw、卷内切分和逐字校勘。
