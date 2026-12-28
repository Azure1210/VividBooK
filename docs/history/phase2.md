# VividBook 7.0 第二阶段验收

> 本文记录当时的验证结果。文件链接已指向现有目录，当前编译方法见[仓库首页](../../README.md#编译仓库里的示例和手册)。

2026 年 12 月 26 日在当前 Linux x86-64 工作区执行。基线为第一阶段本地提交 `055432f`。当时位于根目录的原版 PDF、原有素材和许可文件均保留。正式交付使用 A4 单面、Classic、中文 GB/T 7714—2015 和英文顺序编码制。两种语言均有 XeLaTeX 与 LuaLaTeX 产物。

[中文手册](../pdf/VividBook-zh.pdf) · [英文手册](../pdf/VividBook-en.pdf) · [九组新旧对照](../comparison/overview.png) · [分页试样](../comparison/pagination.png)

## 编译和检查

使用 `make -j8 check preview`、`make compare`。另为四个整书作业各开一个空目录，串行执行下列形式的命令。每个作业由 latexmk 运行三遍排版引擎和一次 Biber，XeLaTeX 另由 xdvipdfmx 完成转换。各作业均显式禁用 shell escape。系统字体缓存已热，时间包含 Biber 和最终转换，不含页面渲染及测试脚本。

~~~sh
latexmk -xelatex -no-shell-escape -interaction=nonstopmode -file-line-error -halt-on-error -outdir=build/verify/xe-zh manual/VividBook.tex
latexmk -xelatex -no-shell-escape -interaction=nonstopmode -file-line-error -halt-on-error -outdir=build/verify/xe-en manual/VividBook-en.tex
latexmk -lualatex -no-shell-escape -interaction=nonstopmode -file-line-error -halt-on-error -outdir=build/verify/lua-zh manual/VividBook.tex
latexmk -lualatex -no-shell-escape -interaction=nonstopmode -file-line-error -halt-on-error -outdir=build/verify/lua-en manual/VividBook-en.tex
~~~

| 本次整书 | 页数 | 不同的内部链接目标 | 墙钟时间 | PDF 字节数 |
|---|---:|---:|---:|---:|
| XeLaTeX 中文 | 21 | 41 | 9.880 s | 2147260 |
| XeLaTeX 英文 | 21 | 41 | 9.402 s | 1918112 |
| LuaLaTeX 中文 | 21 | 41 | 20.544 s | 2422980 |
| LuaLaTeX 英文 | 21 | 41 | 19.732 s | 1913904 |

每本手册均为两个分部、七章和一章附录。两份正式 PDF 与常规 XeLaTeX 构建逐字节相同。常规构建和空目录重建按同一引擎、同一语言配对，使用 Poppler 将各自 21 页渲染为长边 960 像素的 RGB 图片，四组共 84 次比较均无不同像素。不同引擎之间允许字距和折行有细微差异，PDF 元数据、字体嵌入和压缩也可能改变文件大小。

## 自动回归

[检查脚本](../../tests/check.py)逐份检查最终日志、文献结果、标签、纸型、语言、嵌入字体、书签、页码与内部跳转。以下 12 项每项都用两个引擎排版，共 24 份通过，另有 15 个预期错误通过。中文草稿和 README 中的快速开始示例另行编译通过。

| 作业 | 每引擎页数 | 主要覆盖 |
|---|---:|---|
| [core](../../tests/core.tex) | 1 | 关闭可选模块，Unicode 数学、矩阵、积分与字母表 |
| [minimal-zh](../../examples/minimal-zh.tex) | 2 | 中文标题、节引用、GB/T 7714—2015 |
| [minimal-en](../../examples/minimal-en.tex) | 2 | 英文标题、中英混排和数字引用 |
| [VividBook](../../manual/VividBook.tex) | 21 | 中文整书，图表目录、分部与章目录、文献 |
| [VividBook-en](../../manual/VividBook-en.tex) | 21 | 英文整书，共用图版、数学数据和编号 |
| [custom](../../tests/custom.tex) | 3 | 自定义拉丁、CJK 与数学字体，作者年份制 |
| [regression](../../tests/regression.tex) | 12 | 开篇即为彩框、三页定理、按节独立编号、隐藏解答和正文局部设置 |
| [teaching](../../tests/teaching.tex) | 4 | 19 种环境、两页定理、共享编号、星号形式、脚注、内部框、列表与公式 |
| [layout](../../tests/layout.tex) | 19 | 平板双面、装订、右页开章、长目录、长章名及补白页 |
| [source](../../tests/source.tex) | 3 | 逐字输入不执行、演示只执行一次、带中文的 43 行代码跨页 |
| [covers](../../tests/covers.tex) | 5 | A5 经典插画封面、全幅图、学术、纯文字、多作者、机构、Logo 和缺失字段 |
| [illustrated](../../tests/illustrated.tex) | 6 | A5 双面长标题、图像切换、跨行局部目录和无编号章 |

最终日志未检出 LaTeX 警告、缺字、重复目标、未解析引用、过满或过松盒子。Biber 日志没有 WARN 或 ERROR。饮水仿宋的部分作业有 fontspec 的 CJK 脚本标记提示，已查看实际中文代码字形和提取文本。15 个错误诊断包括不支持的引擎、撤销的选项、语言、主题、计数策略、非法布尔值、未知嵌套键、无效页边距与装订、插画比例、行距、配置时机、无编号标签和未知代码语言。

## 实际页面检查

使用 Poppler 渲染原版、双语手册与分页样例，检查缩略图并放大关键页。以下位置按 PDF 物理页记录。

- 以原版物理页 1、4、5、6、31 对照本版第 1、4、5、6、19 页。自动检查使用 Poppler 把页面缩放到长边 470 像素，只选取不含正文的上方插画区域，要求每个颜色通道的平均绝对误差小于 12（满量程 255）。该检查能发现图版错用、裁切或尺寸大幅变化。标题、文字及花饰另行目视核对。
- 第 2 页保留紫色说明框，第 3 页用原版插画的静态首帧、分隔线与联系图像。打印内容保留原项目署名，未测试外部联系方式或付款二维码的有效性。
- 第 5、11 页的分部目录分别只链接第 1 至 3 章、第 4 至 7 章和各自下属的节。第 19 页附录和第 21 页文献均在书签顶层。图目录与表目录分别跳到第 12、8 页。
- 第 6 页复核通栏插图、透明标题条、红心题辞与卷草分隔线。第 12 至 17 页检查矩阵、图注、装饰框、教学解答、深浅代码窗口和源码效果对照。首次试排发现的中文目录孤行、题辞末端红心单独换行和水印覆盖角花的问题均已修复。
- 三页定理首尾保持 1.1.1，下一条为 1.1.2，换节为 1.2.1，附录引理为 A.1.1。两页定理后依次得到引理 1.2、定义 1.3 和证明 1.4。按章重置后得到命题 2.1。
- 平板双面试样的第 2、6、12、14、16、18 页为空白。重新编号前的补白页不会抢占正文 page.2。代码窗口的第 29 至 36 行高亮横跨页界，续页接续行号。
- 在文献表中检查了七个引用目标、项目 URL 和 [DOI 落点](https://doi.org/10.1108/CFRI-06-2017-0156)。为原有 en3 补充 DOI 时查阅了[期刊卷期目录](https://www.emerald.com/cfri/issue/8/3)及[RePEc 记录](https://ideas.repec.org/j/G23-33.html)。其余历史题录未做出版信息考据。

## 性能与使用边界

1. LuaLaTeX 在本次单机串行测试中耗时约为 XeLaTeX 的 2.1 倍。这是单次整书测量，未将差异归因到某个宏包。两份手册页数和内容均与第一阶段不同，不能据此判断相对加速。
2. 逐行着色需要匹配源码，长行还会由 fvextra 测量和重排。超长代码或只需原文时选用 `language=text`。词法规则不会跨行维持完整语法状态。
3. 外层框会先收集内容再拆页。内框、单个公式、表格以及单条折行源码需能整体放下。大段书稿宜分成独立语义段落。尚未对千页书稿、超长单框或大量高分辨率照片做峰值内存测试。
4. `mode=draft` 仅省略类管理的图像，不能省掉代码高亮、Biber 和正文图形。无此需要的书稿可关闭 `code`、`boxes` 或 `bibliography`。原版 PDF 插图直接置入页面，TikZ 负责标题条、角花和几何图。
5. 此次验收使用 TeX Live 2026、LaTeX2e 2026-11-01、XeTeX 0.999998、LuaHBTeX 1.24.0、xeCJK 3.11.0、tcolorbox 6.11.0、etoc 1.2f、fvextra 1.14.0、biblatex 3.23、Biber 2.24、latexmk 4.90。早期发行版和其他操作系统未覆盖。
