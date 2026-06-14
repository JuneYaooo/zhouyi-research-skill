# 官方 PPT/讲义材料索引

本索引来自 `manifests/official_course_manifest.json`。当前 CLI 直连臺大 OCW 资源页会遇到 Cloudflare challenge，因此不记录伪下载结果；手动下载官方文件后按本索引落位，再建立 slide/page 级图片证据。

## 入库规则

1. 只接收官方 OCW 资源页下载的 PPTX/PDF/讲义文件，或能证明同源完整性的副本。
2. 原文件放入 `documents/official_materials/raw/<lesson>_<file_id>/`，保留原文件名。
3. 提取出的逐页文本放入 `documents/official_materials/slides/<lesson>_<file_id>/`。
4. 提取出的逐页图片放入 `documents/official_materials/images/<lesson>_<file_id>/`。
5. 每份材料生成 `documents/official_materials/index/<lesson>_<file_id>_slide_index.md`，至少包含页码、标题/关键词、图片路径、对应讲次和可核对文件。
6. 回答引用官方讲义时，必须标明：讲次、file_id、页码/slide 编号、图片路径或文本路径。

## 官方材料清单

| 讲次 | 标题 | file_id | 大小 | 官方下载端点 | 建议本地 raw 目录 | slide 索引 | 状态 |
| --- | --- | --- | --- | --- | --- | --- | --- |
| p01 | 《易經》成書史 (一) | 3808 | 454.8 KB | `https://ocw.aca.ntu.edu.tw/course_item_files/3808` | `documents/official_materials/raw/p01_3808/` | `documents/official_materials/index/p01_3808_slide_index.md` | manual-download-pending |
| p02 | 《易經》成書史 (二) | 3810 | 455.1 KB | `https://ocw.aca.ntu.edu.tw/course_item_files/3810` | `documents/official_materials/raw/p02_3810/` | `documents/official_materials/index/p02_3810_slide_index.md` | manual-download-pending |
| p03 | 《易經》成書史 (三) | 3812 | 3.7 MB | `https://ocw.aca.ntu.edu.tw/course_item_files/3812` | `documents/official_materials/raw/p03_3812/` | `documents/official_materials/index/p03_3812_slide_index.md` | manual-download-pending |
| p04 | 《易經》的結構與術語 | 3814 | 1.1 MB | `https://ocw.aca.ntu.edu.tw/course_item_files/3814` | `documents/official_materials/raw/p04_3814/` | `documents/official_materials/index/p04_3814_slide_index.md` | manual-download-pending |
| p05 | 易經的筮占 (一) | 3816 | 1.3 MB | `https://ocw.aca.ntu.edu.tw/course_item_files/3816` | `documents/official_materials/raw/p05_3816/` | `documents/official_materials/index/p05_3816_slide_index.md` | manual-download-pending |
| p06 | 易經的筮占 (二) | 3818 | 2.0 MB | `https://ocw.aca.ntu.edu.tw/course_item_files/3818` | `documents/official_materials/raw/p06_3818/` | `documents/official_materials/index/p06_3818_slide_index.md` | manual-download-pending |
| p07 | 易經的筮占 (三) | 3820 | 114.5 KB | `https://ocw.aca.ntu.edu.tw/course_item_files/3820` | `documents/official_materials/raw/p07_3820/` | `documents/official_materials/index/p07_3820_slide_index.md` | manual-download-pending |
| p08 | 《易經》的詮釋 (一) | 3822 | 104.7 KB + 555.4 KB | `https://ocw.aca.ntu.edu.tw/course_item_files/3822` | `documents/official_materials/raw/p08_3822/` | `documents/official_materials/index/p08_3822_slide_index.md` | manual-download-pending |
| p08 | 《易經》的詮釋 (一) | 3823 | 104.7 KB + 555.4 KB | `https://ocw.aca.ntu.edu.tw/course_item_files/3823` | `documents/official_materials/raw/p08_3823/` | `documents/official_materials/index/p08_3823_slide_index.md` | manual-download-pending |
| p09 | 《易經》的詮釋 (二) | 3825 | 293.2 KB | `https://ocw.aca.ntu.edu.tw/course_item_files/3825` | `documents/official_materials/raw/p09_3825/` | `documents/official_materials/index/p09_3825_slide_index.md` | manual-download-pending |
| p10 | 《易經》的詮釋 (三) | 3827 | 538.0 KB | `https://ocw.aca.ntu.edu.tw/course_item_files/3827` | `documents/official_materials/raw/p10_3827/` | `documents/official_materials/index/p10_3827_slide_index.md` | manual-download-pending |
| p11 | 乾坤卦解 (一) | 3829 | 116.2 KB | `https://ocw.aca.ntu.edu.tw/course_item_files/3829` | `documents/official_materials/raw/p11_3829/` | `documents/official_materials/index/p11_3829_slide_index.md` | manual-download-pending |
| p12 | 乾坤卦解 (二) | 3831 | 121.6 KB | `https://ocw.aca.ntu.edu.tw/course_item_files/3831` | `documents/official_materials/raw/p12_3831/` | `documents/official_materials/index/p12_3831_slide_index.md` | manual-download-pending |
| p13 | 乾坤卦解 (三) | 3833 | 112.9 KB | `https://ocw.aca.ntu.edu.tw/course_item_files/3833` | `documents/official_materials/raw/p13_3833/` | `documents/official_materials/index/p13_3833_slide_index.md` | manual-download-pending |
| p14 | 綜述《易經》要義 | 3835 | 162.6 KB | `https://ocw.aca.ntu.edu.tw/course_item_files/3835` | `documents/official_materials/raw/p14_3835/` | `documents/official_materials/index/p14_3835_slide_index.md` | manual-download-pending |

## 当前限制

- `documents/material_download_attempts.md` 已记录 CLI 直连失败原因：官方站点返回 Cloudflare managed challenge。
- 未下载到官方原文件前，不建立伪 slide 图片，也不把第三方文库副本纳入正式材料。
- 现有图片证据仍以视频关键帧索引为准：`image_evidence_index.md/json`。
