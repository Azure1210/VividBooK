# VividBook 7.0

VividBook 是基于 `ctexbook` 的中英文 Unicode 书籍文档类。**7.0 重新设计了接口**。旧书稿请按本页重写导言区，并把定理、代码和提示框迁移到新语法。仓库根目录的 [原版 PDF](VividBook.pdf) 只作视觉参考。

从 [中文最小示例](examples/minimal-zh.tex)、[英文最小示例](examples/minimal-en.tex) 或 [完整示例](VividBook.tex) 开始。技术细节见 [架构与依赖审计](docs/architecture.md)、[第一阶段验收](docs/validation.md) 和 [设计资源与后续需求](docs/design.md)。

## 构建

推荐使用装齐中文和数学字体的 TeX Live 2026。根目录执行 `make` 默认用 XeLaTeX。LuaLaTeX 使用同一份源码。示例中的文献需要发行版配套的 Biber。全部构建禁用 shell escape。

| 命令 | 用途 | 产物 |
|---|---|---|
| `make xe` | 中文书稿 | `build/xe/VividBook.pdf` |
| `make lua` | 同稿换用 LuaLaTeX | `build/lua/VividBook.pdf` |
| `make examples` | 编译两种语言和两个引擎的组合 | `build/{xe,lua}/minimal-{zh,en}.pdf` |
| `make preview` | 略去类管理的插画 | `build/preview/VividBook.pdf` |
| `make check` | 检查 12 份产物、参考文献、链接和错误诊断 | 另需 Python 3、pypdf、Poppler 的 pdffonts 和 pdftotext |
| `make clean` | 清理上述构建目录 | 保留原版 PDF 和素材 |

没有 Make 时，在根目录执行以下任一命令。latexmk 会运行 Biber 并按需重编译。

~~~sh
latexmk -xelatex -no-shell-escape -halt-on-error -file-line-error -interaction=nonstopmode -outdir=build/xe examples/minimal-zh.tex
latexmk -lualatex -no-shell-escape -halt-on-error -file-line-error -interaction=nonstopmode -outdir=build/lua examples/minimal-en.tex
~~~

若要编译整书，将命令末尾的文件换成 `VividBook.tex`，保留 `-outdir`，以免同名输出覆盖原版 PDF。

## 新建书稿

复制 `vividbook.cls` 和根目录全部 `vividbook-*.sty` 到书稿目录，或一起放在本地 TeX 树的 `tex/latex/vividbook/`。类会选择要加载的模块。以下示例可以直接粘贴到 `book.tex`，无需图片或文献库。

~~~tex
\documentclass[
  language=zh, theme=azure, paper=a4, mode=final,
  font=auto, math-font=termes
]{vividbook}
\VividSetup{
  layout={margin=25mm, line-spacing=1.35},
  chapter={style=modern, mini-toc=true}
}
\begin{document}
\chapter{实数}
\section{平方}
\begin{theorem}[非负性]\label{thm:square}
  若 $x\in\mathbb{R}$，则 $x^2\ge 0$。
\end{theorem}
见\autoref{thm:square}。
\end{document}
~~~

## 配置

类选项在加载前解析。表中的布尔键可以单独写出表示 `true`。未知键、无效枚举和非法布尔值会报错。更换引擎或文献样式时使用不同输出目录，或先删除该作业的旧辅助文件。

| 类选项 | 默认 | 值和效果 |
|---|---|---|
| `language` | `zh` | `zh` 用中文章名和中文编号，`en` 用英文章名和阿拉伯章号。两者均可混排中文 |
| `theme` | `azure` | `azure` 蓝、`jade` 青绿、`ink` 灰黑 |
| `paper` | `a4` | `a4`、`a5`、`b5`，均为 ISO 纸型 |
| `twoside` | `false` | 双面模式，章节允许从任一页开始 |
| `mode` | `final` | `draft` 跳过封面图、标志、分部底图和章图。直接写入正文的插图照常排印 |
| `font` | `auto` | `termes`、`libertinus`、`modern`、`custom`。自动模式按中文和英文分别选 Termes、Libertinus |
| `cjk-font` | `auto` | 优先 `yinshui`，可用已安装的 `fandol`，或选择 `custom` 自行定义 |
| `math-font` | `auto` | 与 `font` 同名的数学预设，`font=custom` 时默认 Latin Modern Math。`math-font=custom` 由作者设置 |
| `theorems` | `chapter` | 各类陈述独立按章或按节（`section`）编号。`none` 关闭内置定理、证明和解答 |
| `answers` | `true` | `false` 隐藏 `solution`，独立的 `proof` 仍然显示 |
| `boxes` | `false` | 加载分页信息框，为内置编号陈述及其星号形式添加底色和侧线 |
| `code` | `false` | 加载逐字代码环境，支持行号、折行与选行高亮 |
| `units` | `false` | 加载 siunitx，可写 `\qty{9.81}{\metre\per\second\squared}` |
| `bibliography` | `none` | `numeric` 按引用顺序压缩数字编号，`authoryear` 作者年份，`gb7714` 使用 gb7714-2015 样式。启用后统一用 biblatex 和 Biber |

`\VividSetup` 在导言区接受以下配置。标为可局部使用的键在正文也生效，作用域遵循 TeX 分组。

| 键 | 默认 | 作用范围 |
|---|---|---|
| `layout={margin=25mm}` | 四边 25 mm | 仅导言区，含页眉页脚。支持 mm、cm、in、pt、bp，取 12 mm 至纸宽的三分之一 |
| `layout={line-spacing=1.35}` | 中文 1.3，英文 1.15 | 可局部，取 0.8 至 3 之间的十进制数，作用于基线间距 |
| `chapter={style=modern}` | `modern` | 可局部，`plain` 使用居中标题 |
| `chapter={mini-toc=true}` | `false` | 仅导言区，列本章各节，自动略过空目录和无编号章 |
| `part={mini-toc=true}` | `false` | 仅导言区，列本部分各章，在下一部分、附录或后记之前结束 |
| `chapter={image=...}` | 空 | 可局部，标题上方插图。设 `image={}` 可关闭 |
| `part={image=...}` | 空 | 可局部，分部页底图按整页尺寸铺放，宜选匹配纸张比例的浅色图 |
| `cover={image=...,logo=...,subtitle=...,imprint=...}` | 各项为空 | 在 `\maketitle` 之前设置。书名、作者和日期沿用 `\title`、`\author`、`\date` |
| `theme`、`answers` | 继承类选项 | 可局部。局部行距生效时应在分组结束前结束段落 |

~~~tex
{\VividSetup{theme=jade,answers=false,layout={line-spacing=1.5}}
 \begin{exercise}计算 $3^2$。\end{exercise}
 \begin{solution}答案是 $9$。\end{solution}
 \par}
~~~

## 定理、提示和代码

- 支持 `theorem`、`definition`、`postulate`、`axiom`、`lemma`、`proposition`、`corollary`、`assumption`、`property`、`example`、`exercise` 和 `problem`。统一写成 `\begin{lemma}[可选标题]\label{lem:key}`。星号形式不编号。用 amsthm 的 `\newtheorem` 增加自己的类型。
- `remark`、`conclusion`、`proof` 和 `solution` 不编号。`solution` 会先读取正文，不适合放逐字代码。彩框中使用普通段落、列表或公式，浮动体和脚注放在框外。
- `boxes` 提供 `VividBox`。首个可选参数取 `note`、`warning` 或 `overview`，第二个参数覆盖默认标题。`VividFrame` 接受一个 xcolor 颜色名，可自定义无标题框。
- `code` 提供 `VividCode`，可传 fvextra 选项。示例只展示源代码，不执行其中的指令。

~~~tex
\begin{VividBox}[warning][单位换算]
  先把半径换算成米。
\end{VividBox}
\begin{VividCode}[highlightlines={2}]
radius = 0.25
speed = radius * 4
\end{VividCode}
~~~

## 字体与文献

`modern` 沿用 Latin Modern。Termes 和 Libertinus 正文预设配 TeX Gyre Heros 与 Cursor。
各字体层可以独立交给作者。设置 `font=custom` 后在导言区使用 `\setmainfont`、`\setsansfont`、`\setmonofont`。对应地，`cjk-font=custom` 使用 `\setCJKmainfont`、`\setCJKsansfont`、`\setCJKmonofont`，`math-font=custom` 使用 `\setmathfont`。[自定义示例](tests/custom.tex) 展示了按文件名设定字形的完整写法。

数学符号使用 `\symbf{x}`、`\symbfit{\alpha}`、`\mathcal{F}`、`\mathbb{R}` 等命令。见 [数学检查页源码](tests/core.tex)。

选用文献样式后，在导言区写 `\addbibresource{reference.bib}`，正文中用 `\cite{cn1,en1}`，文末用 `\printbibliography[heading=bibintoc]`。中文书稿建议用 `bibliography=gb7714`，需安装 biblatex-gb7714-2015。未选文献模块时不会生成 Biber 作业。

## 沿革与许可

本项目源自 [ElegantBook](https://github.com/ElegantLaTeX/ElegantBook) 和 [The Legrand Orange Book](https://www.latextemplates.com/template/the-legrand-orange-book)。部分设计参考 A-Level-Physics 与 Beautybook。原版资源及致谢记录见 [设计清单](docs/design.md)。许可文本见 [License](License)。
