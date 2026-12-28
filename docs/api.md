# VividBook 7.0 环境与 API

从 V6 升级时，请先看 [V6 → V7 迁移指南](migration-v6-v7.md)，尤其是第 4 节的定理标题和标签写法。新书稿可从[无需图片和文献的入门示例](../README.md#排第一本书)开始。

以下路径以仓库根目录为准。独立书稿需复制 [template](../template/) 中的全部文件，并按需带上图片与文献库。文献配置见[中文示例](../examples/minimal-zh.tex)或[英文示例](../examples/minimal-en.tex)。下文中的代码均为对应位置的片段。[中文手册入口](../manual/VividBook.tex)与[共用导言区](../manual/book.tex)展示了加载顺序。

## 1. 类选项

~~~tex
\documentclass[language=zh,paper=b5,twoside,openright,
  theme=classic,box-theme=auto,theorems=chapter,counters=shared,
  boxes,units,code,bibliography=gb7714]{vividbook}
~~~

布尔键可省略 `=true`。类选项与 `\VividSetup` 均区分大小写。未知键、无效枚举和非法布尔值会报错。

| 选项 | 默认 | 可选值和效果 |
|---|---|---|
| `language` | `zh` | `zh` 中文章号与界面，`en` 英文章名与阿拉伯章号。两者均可中英混排 |
| `paper` | `a4` | `a4`、`b5`、`a5`、`tablet` |
| `twoside` | `false` | 双面交替装订侧与页码位置 |
| `openright` | `false` | 双面排版时让章与分部从右页开始 |
| `mode` | `final` | `draft` 省略封面图、标志、分部图和章图。作者直接排印的图形保留 |
| `theme` | `classic` | `classic` 原版图文排版，另有 `azure`、`emerald`、`violet`、`amber`、`monochrome`、`minimal` |
| `box-theme` | `auto` | 教学、提示与装饰框的外观。可指定 `classic`、`modern`、`textbook`、`ornate`、`minimal`，见[对照表](#盒子主题与角色覆盖) |
| `font` | `auto` | `termes`、`libertinus`、`modern`、`custom`。自动按中英文选前两项 |
| `cjk-font` | `auto` | 优先 `yinshui`，其次为本地可用的 `fandol`。也可指定 `custom` |
| `math-font` | `auto` | 与西文字体同名的独立预设。西文用 `custom` 时自动选择 Latin Modern Math |
| `theorems` | `chapter` | `chapter` 按章重新编号，`section` 按节重新编号，`none` 关闭 19 个教学环境 |
| `counters` | `independent` | 各类独立计数，或 `shared` 共享递增序列。两种方式都保留各自的引用名称 |
| `answers` | `true` | 设为 `false` 隐藏 `solution` 与 `solution*` 的全部内容 |
| `boxes` | `true` | 仅加载时设置。关闭时教学、提示和装饰环境均保留为无框文字 |
| `code` | `false` | 加载 fvextra 及共享 tcolorbox 窗口。可与 `boxes=false` 同用 |
| `units` | `false` | 加载 siunitx，支持 `\qty{3}{\metre}`、`\unit{\second}` 等 |
| `bibliography` | `none` | `numeric`、`authoryear`、`gb7714` 使用 biblatex 与 Biber |

自选字体时只需接管相应层。`font=custom` 对应 `\setmainfont`、`\setsansfont`、`\setmonofont`。`cjk-font=custom` 对应 `\setCJKmainfont`、`\setCJKsansfont`、`\setCJKmonofont`。`math-font=custom` 使用 `\setmathfont`。见[完整自定义示例](../tests/custom.tex)。代码和混排的 Unicode 字符需要相应字形，特别是希腊字母和扩展汉字。

## 2. 页面和导航

~~~tex
\VividSetup{
  layout={margin=22mm,top=14mm,bottom=16mm,binding=4mm,line-spacing=1.25},
  chapter={style=modern,mini-toc=true},
  part={mini-toc=true}
}
~~~

| 开本 | 宽 × 高，mm | 左右基础边距，mm | 上 / 下，mm |
|---|---|---:|---:|
| A4 经典 | 210 × 297 | 20 | 15.4 / 13.4 |
| A4 其他主题 | 210 × 297 | 29 | 18 / 19 |
| B5 | 176 × 250 | 22 | 14 / 16 |
| A5 | 148 × 210 | 17 | 12 / 13 |
| Tablet | 162 × 216 | 13 | 9 / 10 |

- `margin` 一次设置四边。可用 mm、cm、in、pt 或 bp，范围为 12 mm 到纸宽的三分之一。先设置整体值，再用 `top` 和 `bottom` 覆盖。边距包含页眉、页脚占用的高度。
- `binding` 在内侧追加装订量，默认单面为零，双面为 4 mm。边距、装订和分部目录开关只在导言区设置。章节目录可在正文中按章切换。
- `line-spacing` 取 0.8 至 3 的十进制系数，可局部修改。行距分组在段落结束后关闭。
- `chapter/style` 可设为 `modern` 或居中的 `plain`。`chapter/image`、`part/image` 可随章或分部切换。用 `image={}` 清空。`page` 指定多页 PDF 的页号，从 1 开始。新图若只有一页，请将之前的 `page` 重设为 1。
- 两种局部目录默认关闭。经典主题的分部页在启用彩框或代码模块时列出章和节，其他情况只列章。章节页只列本章的节。空目录与无编号章自动略去。分部导航在下一分部、附录或后记前结束。总目录的深度用 `\setcounter{tocdepth}{1}` 等标准命令调整。
- 使用 `\frontmatter`、`\mainmatter`、`\appendix`、`\backmatter` 划分书稿。`\chapter[短标题]{长标题}` 可缩短目录行与页眉。`\chapter*{题名}` 只排标题。`\VividUnnumberedChapter{题名}` 同时写入目录、书签和页眉。
- `\tableofcontents`、`\listoffigures`、`\listoftables` 可分别调用。`\VividLists` 在当前位置依次排两份短清单，适合放在前言末尾。图表标签紧跟 `\caption`。
- 在 `\chapter`、`\section` 后使用 `\label`。原生 `\part` 返回时已另起一页。如果还要准确引用分部封面的页码，应写 `\part[几何]{几何\label{part:geometry}}`。
- `\ref` 只输出编号，`\autoref` 增加本地化类型并链接。`\autoref*` 输出无链接形式。`\eqref` 给公式编号加括号。`\VividText{warning}` 读取当前[词表](../template/vividbook-language.sty)。

## 3. 封面

~~~tex
\title{几何与程序}
\author{雨霓同学 \and Azure1210}
\date{2026}
\VividSetup{cover={
  style=auto,image=assets/figures/cover4.pdf,logo=assets/figures/logo-blue.pdf,
  series={设计与实践},subtitle={从向量到运动},
  institution={出版工作室},edition={第一版},motto={从一幅图出发。}
}}
% 在正文开始后使用 \maketitle
~~~

| `cover/style` | 构图 |
|---|---|
| `auto` | 默认。经典主题有图时使用原版通栏主图、淡色带和署名栏，其他主题使用版心内横幅。无图时排印文字 |
| `plain` | 左对齐文字封面，忽略主图 |
| `academic` | 居中书名和副标题，使用常规字重衬线体 |
| `full` | 一次性全幅背景，标题及署名使用深底浅字。无图时退回文字构图 |

`logo` 放在署名右侧，保留宽高比。系列 `series`、副标题 `subtitle`、机构 `institution`、版本 `edition`、邮箱 `email`、出版信息 `imprint`、题辞 `motto` 和标志均可留空，默认不打印当天日期。显式写出图像扩展名。封面、分部和章节图片按容器比例居中裁切，无拉伸。指定文件不存在时给出警告并改用无图布局。长标题先折行，超出标题区域后等比缩小。过长的单个不可分割词请加断行点。多作者可用 `\and` 或显式换行。

经典主题下，用 `\VividEpigraph{题辞}{出处}` 排印双红心、右对齐的出处与居中花线。`\VividDivider` 单独插入花线。其他主题沿用命令，采用细线分隔。两者均不增加章节编号。

## 4. 数学与教学环境

### 盒子主题与角色覆盖

**先选一套盒子主题**。在类选项中写 `\documentclass[theme=azure,box-theme=textbook]{vividbook}`，或在导言区写 `\VividSetup{box-theme=textbook}`，即可让全书采用教辅讲义样式。正文中也能切换，花括号限定影响范围。参见[同一节课的五种排法](../tests/boxthemes.tex)。

默认 `box-theme=auto` 在每个环境开始时读取当前配色。配色 `classic` 和 `minimal` 分别选用同名盒子主题，`azure`、`emerald`、`violet`、`amber`、`monochrome` 选用 `modern`。指定具体盒子主题后，换配色会保留所选框型。改回 `box-theme=auto` 可重新跟随配色。

表内的主色、辅助色、强调色和弱色分别为 `VividPrimary`、`VividSecondary`、`VividAccent`、`VividMuted`。同一角色下有不同预设的环境分行列出。

| 角色及环境 | `classic` 经典彩签 | `modern` 现代卡片 | `textbook` 教辅讲义 | `ornate` 典雅花饰 | `minimal` 学术极简 |
|---|---|---|---|---|---|
| `statement` 核心陈述 | `tab` 多色花签 | `band` 主色 | `ribbon` 主色 | `floral` 主色 | `ruled` 主色 |
| `definition` 角色的同名环境 | `tab` 薄荷绿、梅花 | `quiet` 辅助色 | `tab` 辅助色，无花色 | `floral` 辅助色 | `ruled` 辅助色 |
| `definition` 中的 `assumption`、`property` | `corner` 强调色、天蓝 | `quiet` 辅助色 | `corner` 辅助色 | `ornamental` 辅助色 | `ruled` 辅助色 |
| `example` 例题 | `corner` 辅助色 | `outline` 强调色 | `corner` 辅助色 | `ribbon` 强调色 | `ruled` 强调色 |
| `practice` 练习与问题 | `practice` 靛蓝 | `outline` 强调色 | `practice` 主色 | `outline` 辅助色 | `ruled` 强调色 |
| `commentary` 中的 `remark`、`note` | `marginal` 粉色 | 无框，弱色 | `marginal` 辅助色 | `marginal` 弱色 | 无框，弱色 |
| `commentary` 中的 `introduction`、`conclusion`、`summary` | `marginal` 粉色 | `quiet` 辅助色 | `marginal` 辅助色 | `ornamental` 辅助色 | `ruled` 辅助色 |
| `proof`、`solution` 手动加框时 | `quiet` | `quiet` | `quiet` | `quiet` | `ruled` |
| `callout` 四种提示框 | `band` | `band` | `band` | `outline` | `ruled` |
| `decorative` 装饰框 | `floral` 紫色 | `ornamental` 辅助色 | `ribbon` 强调色 | `stars` 主色 | `ruled` 辅助色 |

- `statement` 包含 `theorem`、`lemma`、`proposition`、`corollary`、`axiom`、`postulate`。经典彩签依次取 `VividAccent`、`VividGold`、`VividIndigo`、`VividPink`、`VividSky`、`VividPlum`。定理配红心，其余五类配黑桃。`definition` 取 `VividMint`。颜色名称随[配色角色](design.md#配色与字体)解析。
- `example` 对应同名环境，`practice` 包含 `exercise` 和 `problem`。`callout` 包含 `infobox`、`successbox`、`warningbox`、`dangerbox`，各自保留语义色。`decorative` 对应 `decorativebox`。
- `minimal` 默认关闭图标，仍可用 `[style=band,icon=true]` 为某个提示框恢复图标。`proof` 和 `solution` 在五套主题中默认均无框，保留证毕符号。它们没有独立的 `box-style` 键，单条可用 `[framed=true]` 或 `[framed=true,style=outline]`。

需要微调时，通过 `\VividSetup` 设置 `box-style`。**单环境 `[style=...]` > `box-style` 角色覆盖 > `box-theme` 主题预设**。每次只更新列出的角色。切换主题时，已指定的角色样式继续生效，颜色和图标默认值随新主题调整。给 `commentary` 指定样式也会给无框的批注加框。单条仍可用 `framed=false` 取消。

~~~tex
\VividSetup{box-theme=modern,box-style={statement=ribbon,practice=practice}}
\begin{theorem}全书的核心陈述使用飘带。\end{theorem}
{\VividSetup{box-theme=ornate,box-style={statement=auto}}
 \begin{lemma}组内恢复花饰主题的标题签。\end{lemma}
 \begin{theorem}[style=outline]仅此条改为轮廓框。\end{theorem}}
\begin{lemma}组外恢复飘带。\end{lemma}
~~~

每个角色都接受 `auto` 或 12 种[样式](#5-提示与装饰)之一，包括 `band`、`quiet`、`outline`、`ruled`、`ornamental`、`tab`、`corner`、`practice`、`marginal`、`floral`、`stars`、`ribbon`。`auto` 清除该角色的覆盖，恢复当前盒子主题对各环境的预设。单环境的 `style` 仅接受样式名。

若类选项为 `boxes=false`，教学、提示和装饰框都退回纯文本，仍保留标题、编号和引用，单条 `framed=true` 也不会启用框饰。

### 编号、引用与解答

~~~tex
\begin{theorem}[title={勾股定理},label={thm:pythagoras}]
  在直角三角形中，若斜边长为 $c$，则 $a^2+b^2=c^2$。
\end{theorem}
\begin{proof}
  由两种方式计算边长为 $a+b$ 的正方形面积即可得到结论。
\end{proof}
参见\autoref{thm:pythagoras}。
~~~

| 经典彩签的默认样式 | 环境 | 自动编号 |
|---|---|---|
| 珊瑚红签与红心、薄荷绿签与梅花 | `theorem`、`definition` | 是 |
| 彩色标题签与黑桃图案 | `lemma`、`corollary`、`proposition`、`axiom`、`postulate` | 是 |
| 左上角标签与右下色块 | `example`、`assumption`、`property` | 是 |
| 蓝色练习框 | `exercise`、`problem` | 是 |
| 正文和证毕符号 | `proof`、`solution` | 否 |
| 粉色侧线 | `remark`、`note`、`introduction`、`conclusion`、`summary` | 否 |

19 种环境都可加星号，例如 `theorem*`。普通形式可设 `numbered=false` 或 `numbered=true`，星号始终不编号。`framed=true` 为正文型环境加框，依赖 `boxes`。`framed=false` 在本条移除框饰。`title` 追加标题。`label` 键仅用于有编号的陈述，也可在环境开头使用标准 `\label`。若内部有列表、公式或别的编号陈述，在其后放标签可能引用到内部对象。

~~~tex
{\VividSetup{answers=false}
 \begin{exercise}[title={转角}]计算 $R_0$。\end{exercise}
 \begin{solution}结果为 $I_2$。\end{solution}}
~~~

在 `practice` 样式的练习框内嵌入 `solution`，题目与解答之间自动排一条虚线。`classic` 和 `textbook` 的练习与问题默认采用此样式。隐藏的解答不会执行正文或推进编号，证明仍可见。`solution` 先读取完整正文，不在其中放逐字代码。`proof` 与可见的 `solution` 使用 amsthm 证毕符号，可在末行公式使用 `\qedhere`。跨页时把长内容交给外框。内框应能完整放入一页。支持普通段落、行间公式、列表和短脚注。框内脚注随该框末段排印，浮动图表放在框外。

## 5. 提示与装饰

~~~tex
\begin{warningbox}[title={角度单位}]
  三角函数的输入采用弧度。
\end{warningbox}
\begin{decorativebox}[title={想一想}]
  两点一起转动，距离是否会变？
\end{decorativebox}
~~~

| 环境 | 默认角色 | 图标 |
|---|---|---|
| `infobox` | information | 信息 |
| `successbox` | success | 对勾 |
| `warningbox` | warning | 三角 |
| `dangerbox` | danger | 叉号 |
| `decorativebox` | 按[盒子主题](#盒子主题与角色覆盖)选色 | 花饰标题签、飘带或居中菱形等 |

提示框的 `title` 替换默认标题。设 `title={}` 略去标题，`icon=false` 略去图标。提示框与教学环境共用 `style`、`color`、`icon`、`watermark`、`framed` 和 `breakable`。局部键优先于主题预设。样式可取 `band` 侧线、`quiet` 浅底、`outline` 轮廓、`ruled` 上下线、`ornamental` 双线与居中提示标题。`color` 接受 xcolor 颜色名或混色表达式。`breakable=false` 只适合整块放得下的内容。

### 标题签与装饰

- 教学环境选 `style=tab` 可使用浮动标题签和末段花色。`corner` 使用左上角签与下方色块，`practice` 使用细边练习框，`marginal` 使用批注侧线。
- 教学和装饰环境都可选 `floral` 双线点边框、`stars` 四角星花框或 `ribbon` 折角飘带。`stars` 和 `ornamental` 居中排印标题。`watermark=assets/figures/keli.png` 添加淡色水印。草稿略去水印。`stars` 的续页仅保留侧边，首尾花饰分段绘制。
- 启用 `boxes` 后，`\VividLabel{标题}`、`\VividLabel[stars]{标题}`、`\VividLabel[bars]{标题}` 分别使用重叠方块、双星和三横线标识。见[教学章节](../manual/chapters/teaching.tex)。

## 6. 源码与演示

~~~tex
\begin{codeblock}[
  language=python,title={旋转},
  line-numbers=true,highlight-lines={2,4-6},theme=dark]
from math import sin, cos
# 输入角度以弧度计
def rotate(x, y, t):
    c, s = cos(t), sin(t)
    return (c*x - s*y,
            s*x + c*y)
\end{codeblock}
\begin{terminal}
latexmk -xelatex -no-shell-escape book.tex
\end{terminal}
\begin{latexdemo}[title={公式预览}]
平方和为 $3^2+4^2=25$。
\end{latexdemo}
~~~

| 环境 | 输入 | 默认外观 |
|---|---|---|
| `codeblock` | 逐字排印 | `language=text`，浅色、有行号 |
| `terminal` | 逐字排印 | `language=shell`，深色、无行号 |
| `latexdemo` | 显示后将输入作为 LaTeX 运行一次 | `language=latex`，浅色、有行号，上下对照 |

经典主题的普通窗口使用三色控制点，终端带本地化菜单，演示框以上下虚线分隔源码和效果。三者共用 `language`、`title`、`line-numbers`、`highlight-lines`、`theme=light|dark`。开头的选项方括号紧随环境名。源码从下一行开始，结束标记单独占一行。高亮用从 1 开始的源代码行号，可写逗号列表和闭区间。长行会折行，折行不另计行号。一个极长的逻辑行需能排在一页内。

识别 `text`、`python`、`shell`、`bash`、`latex`、`c`、`cpp`、`java`、`javascript`、`typescript`、`rust`、`go`、`html`、`css`、`sql`、`json`、`nginx`、`vim`。相近语言共享规则。轻量着色识别部分关键词、命令、注释与字符串，跨行字符串、转义引号和复杂语法可能误着色。`text` 不做词法匹配。语言键只改变排印，**只能将可信的 LaTeX 放进 `latexdemo`**。它和书稿共用当前 TeX 进程，不能用来隔离不可信输入。

## 7. 主题和装饰参数

~~~tex
\VividSetup{theme=emerald,design={
  radius=2pt,padding=11pt,icon=12pt,shadow=0pt,
  chapter-height=.18,part-height=.32,
  section-before=15pt,section-after=7pt,
  chapter-font={\rmfamily\bfseries\LARGE}
}}
\colorlet{VividAccent}{VividPrimary!70!VividText}
~~~

类选项 `theme=classic` 选择经典版式、字号和装饰。正文中的 `\VividSetup{theme=...}` 切换配色，继续使用加载时的页式和字号。使用 `box-theme=auto` 时，盒子主题也跟随配色。手动覆盖角色色可在选好主题后使用 `\colorlet` 或 `\definecolor`。切换到另一主题会重置整套颜色。`design` 接受以下键。

| 类别 | 键 |
|---|---|
| 字体命令 | `display-font`、`cover-font`、`subtitle-font`、`author-font`、`part-font`、`chapter-font`、`section-font`、`subsection-font`、`label-font`、`box-font`、`contents-font`、`running-font`、`code-font` |
| 页眉页脚，仅导言区 | `head-height`、`head-gap`、`foot-gap` |
| 图版占正文高度的比例 | `chapter-height`、`part-height`。用大于零且不超过 0.6 的数。经典分部使用整页背景，章图默认高为纸宽一半，指定比例后保留至少 18% 纸高以容纳标题 |
| 标题、导航 | `heading-top`、`chapter-gap`、`section-before`、`section-after`、`toc-gap` |
| 经典构图 | `cover-strip`、`title-inset`、`title-arc`、`title-rule`、`tab-inset`、`tab-pad`、`tab-overlap`、`corner-mark`、`window-dot` |
| 框与图标 | `rule`、`stripe`、`radius`、`padding`、`box-gap`、`icon`、`ornament`、`shadow`、`break-pad`、`code-gutter` |

字体值为切换字体的声明，图版高度为无单位比例，其余为 TeX 长度。`display-font` 统一标题字族及字重。`shadow` 为向下的位移，默认关闭。更多色值和尺寸见[视觉设计系统](design.md)。

## 8. 文献

~~~tex
% 导言区，类选项已选择 bibliography=gb7714
\addbibresource{assets/reference.bib}
% 正文
参阅\cite{cn1,en1}。
% 书末
\backmatter
\printbibliography[heading=vivid]
~~~

`numeric` 按引用顺序使用压缩数字，`authoryear` 适合强调作者与年份的叙述，`gb7714` 使用 GB/T 7714—2015 样式。`heading=vivid` 使用无编号章，在目录和书签中列出本地化的文献表标题，亦可用标准 `heading=bibintoc`。文献库中的 `doi` 存标识符，`url` 存完整地址。直接用 latexmk 会自动运行 Biber。手动编译时依次运行排版引擎、Biber、排版引擎两次，若目录页码仍变化则继续重排。更换引擎或文献样式时分开输出目录。
