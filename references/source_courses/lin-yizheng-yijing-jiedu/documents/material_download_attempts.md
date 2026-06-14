# 官方讲义材料下载尝试记录

## 课程

- 官方课程：臺大開放式課程《易經》解讀，林義正
- 官方页：`https://ocw.aca.ntu.edu.tw/courses/100S204`
- 资源页：`https://ocw.aca.ntu.edu.tw/courses/100S204/resources`
- 官方 manifest 已记录 15 个材料文件 ID：3808, 3810, 3812, 3814, 3816, 3818, 3820, 3822, 3823, 3825, 3827, 3829, 3831, 3833, 3835

## 已尝试路径

1. `https://ocw.aca.ntu.edu.tw/courses/100S204/resources`
   - 结果：HTTP 403，Cloudflare managed challenge。
2. `https://ocw.aca.ntu.edu.tw/course_item_files/<file_id>`
   - 结果：HTTP 403，返回 Cloudflare challenge HTML。
3. `https://ocw.aca.ntu.edu.tw/uploads/course_item_file/file/3808/100S204_AA01L01.pptx`
   - 结果：可通过搜索结果定位 URL 模式，但直接下载仍为 HTTP 403，Cloudflare managed challenge。
4. 搜索公开镜像
   - 找到疑似第三方文库页面收录第一份讲义标题，但授权和文件完整性不可确认，未纳入正式材料。

## 当前结论

- 文件 ID 和静态 URL 模式可以定位，但当前无浏览器态 Cookie/JS challenge 通过能力，CLI 直连不可下载。
- 不把第三方文库副本混入正式蒸馏材料，除非能确认来源、完整性和授权。
- 可行下一步：用浏览器手动打开官方资源页并下载 PPTX/PDF 后放入 `documents/`，再执行讲义文本提取、图片抽取、OCR/视觉分析和 slide/page 级索引。
