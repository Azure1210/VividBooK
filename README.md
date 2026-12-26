# VividBooK

VividBook 是一套中英文 LaTeX 书籍模板，结合了 [ElegantBook](https://github.com/ElegantLaTeX/ElegantBook) 的封面和定理样式，以及 [The Legrand Orange Book](https://www.latextemplates.com/template/the-legrand-orange-book) 的章节设计。模板提供章节配图、分部小目录、跨页彩框、代码窗口和中英文参考文献。

- [示例入口](VividBook.tex) 使用 `lang=cn`。类文件名为 [vividbook.cls](vividbook.cls)，区分大小写。
- [仓库原版 PDF](VividBook.pdf) 用于对照原有视觉设计。新构建默认写到 `build/`。
- [章节示例](cha/cha.tex) 演示数学环境和装饰盒。[多语言代码示例](cha/minteds.tex) 保留旧文件名，默认使用 listings。

## 快速开始

推荐使用**完整安装的 TeX Live 2026**。本次验证使用 XeLaTeX 和 LuaLaTeX、Biber 2.24、biblatex 3.23、ctex 2.6.8、xeCJK 3.11.0、tcolorbox 6.11.0 和 latexmk 4.90。其他版本未完整验证。请使用同一发行版配套的 Biber 和 biblatex。

在仓库根目录运行 `make` 即可构建。默认示例不需要 Python、Pygments、系统级字体注册或 shell 执行权限。图标和等宽字体使用 TeX Live 的 `fontawesome` 和 `cm-unicode`，中文字体由 ctex 选择。

| 命令 | 用途 | 结果 |
|---|---|---|
| `make` 或 `make xe` | XeLaTeX 完整排版 | `build/xe/VividBook.pdf` |
| `make lua` | LuaLaTeX 完整排版 | `build/lua/VividBook.pdf` |
| `make fast` | XeLaTeX 写作预览 | `build/fast/VividBook.pdf` |
| `make fast-lua` | LuaLaTeX 写作预览 | `build/fast-lua/VividBook.pdf` |
| `make check` | 编译两份完整版并运行回归测试 | `build/check/` 以及各引擎的构建目录 |
| `make clean` | 删除以上构建目录，保留原版 PDF | |

Makefile 使用 GNU Make、POSIX shell 和 latexmk。没有 Make 时，下面两条命令也能自动处理 Biber 和交叉引用。任选其一即可。

```sh
latexmk -xelatex -no-shell-escape -halt-on-error -file-line-error -interaction=nonstopmode -outdir=build/xe VividBook.tex
latexmk -lualatex -no-shell-escape -halt-on-error -file-line-error -interaction=nonstopmode -outdir=build/lua VividBook.tex
```

### 手动编译

下面使用独立的任务名，避免覆盖仓库的 `VividBook.pdf`。运行命令后，同名 PDF 和辅助文件会出现在当前目录。每次只运行一组。

**XeLaTeX**

```sh
xelatex -no-shell-escape -halt-on-error -jobname=book-xe VividBook.tex
biber book-xe
xelatex -no-shell-escape -halt-on-error -jobname=book-xe VividBook.tex
xelatex -no-shell-escape -halt-on-error -jobname=book-xe VividBook.tex
```

**LuaLaTeX**

```sh
lualatex -no-shell-escape -halt-on-error -jobname=book-lua VividBook.tex
biber book-lua
lualatex -no-shell-escape -halt-on-error -jobname=book-lua VividBook.tex
lualatex -no-shell-escape -halt-on-error -jobname=book-lua VividBook.tex
```

如果文献、目录或标签仍提示重跑，继续用同一引擎和任务名排版，直到引用稳定。更换引擎和编译模式时请使用各自的输出目录或任务名。

## 开始写书

复制 `vividbook.cls` 到自己的项目。背景图和书籍封面可按需配置。不设置 `\chapterimage` 和 `\partsimage` 时使用无图标题。下面的最小示例只依赖类文件和 TeX 发行版。

```tex
\documentclass[lang=cn,math=newtx,thmcnt=section]{vividbook}
\begin{document}
\frontmatter
\tableofcontents
\mainmatter
\part{基础}
\chapter{导论}
\section{第一节}
\begin{theorem}[示例]\label{thm:first}
  若 $x$ 为实数，则 $x^2\ge 0$。
\end{theorem}
见定理~\ref{thm:first}。
\end{document}
```

英文书稿使用 `lang=en` 并改用英文正文。语言选项控制模板内置文字，正文和图片中的文字由作者提供。中文和英文共用同一套环境。

| 选项 | 说明 |
|---|---|
| `lang=cn` / `lang=en` | 中文或英文界面。类默认英文，仓库示例选择中文 |
| `render=full` / `render=fast` | 默认精排保留完整装饰。预览简化部分边框和阴影，示例使用动画首帧与纯文本源码预览，继续执行示例的排版区 |
| `mode=fancy` / `mode=simple` | 彩框定理或 amsthm 定理。可与 `render` 独立组合 |
| `thmcnt=chapter` / `thmcnt=section` | 主定理按章或按节重新编号 |
| `toc=onecol` / `toc=twocol` | 单栏或双栏总目录。每个分部有独立小目录 |
| `scheme=chinese` | 中文模式使用“第一章”等中文编号 |
| `device=normal` / `device=pad` | A4 或平板页面。可搭配 `twoside` |
| `color=blue` | 主题还可选 `green`、`cyan`、`gray`、`black`。旧 `nocolor` 选择黑色主题，独立装饰框仍保留各自配色 |
| `result=answer` / `result=noanswer` | 显示或隐藏 `proof`、`solution`、`inline` 和 `reidai` 解答区 |
| `math=cm` / `math=newtx` | 默认 CM 数学字体或 newtx。旧选项 `mtpro2` 另需相应字体和宏包 |
| `chinesefont=ctexfont` | 使用 ctex 默认字体。`founder` 需方正字库，缺失时回退。`nofont` 由使用者自行设置中文字体 |
| `cod=listings` / `cod=minted` | 默认使用 listings。旧文档可主动选择 [minted](https://ctan.org/pkg/minted)，此时需满足该宏包的 Python 和外部命令要求 |

### 编号、代码与文献

- 定理支持 `\begin{theorem}[标题]\label{thm:key}` 和 `\begin{theorem}{标题}{key}`。星号形式不编号。`example`、`property` 和 `assumption` 支持 `[标题][完整标签]`，不需要标签时可以省略。
- 只展示代码可用 `lstlisting`。`tcblisting` 会执行其中的 LaTeX 源码，请仅用于可信内容，并为演示和正文分别使用唯一标签。`\begin{vividcode}[4,8]{python}` 会高亮第 4 和第 8 行，结束标记应单独占一行。
- 分部封面使用 `\partsimage{cov18.pdf}`，兼容旧写法 `\partimages`。章图用 `\chapterimage{1210.pdf}` 切换，用 `\chapterimage{}` 关闭。图片默认可放在 `figure/`。
- 文献示例使用 `\addbibresource{reference.bib}`、`\cite{cn1,en1}` 和 `\printbibliography[heading=bibintoc]`。可用 `citestyle` 和 `bibstyle` 选择样式。默认 `bibend=biber`。如需兼容 `bibend=bibtex`，处理中文条目时请将手动命令中的 `biber` 换成 `bibtexu`。传统 BibTeX 可能截断中文姓名，biblatex 也会提示备用后端功能受限。
- 精排版的致谢页嵌入 `demopdf/` 的 83 帧动画。播放取决于阅读器对 PDF 动画的支持。预览版显示首帧，分页可能与精排不同。

## 验证与维护

`make check` 依次检查完整书稿和 [回归样例](tests/regression.tex)。测试覆盖正文起首的可分页框、双语目录、两种定理语法、例题与属性编号、无图章节、跨页练习、附录及文献引用。检查的是最后一遍日志，首遍引用尚未解析的提示通常会在多遍编译后消失。

XeLaTeX 经 latexmk 单独调用 xdvipdfmx 时，转换器可能报告旧 FontAwesome 的内部字形名 `_444`、`_501`、`_581`、`_582`。这组提示与 PDF 的图标字符映射有关。若遇到 `Missing character` 或 `fontspec Error`，请另行排查字体文件。

## 项目沿革与许可

本项目由 ElegantBook 与 The Legrand Orange Book 的二次开发版本演变而来，曾使用 gorgeousnbook 等名称，2023 年更名为 VividBook。部分装饰框和章节设计参考 A-Level-Physics、Beautybook，感谢原作者和贡献者。可参阅[原项目概述](cha/xuzhang.tex)、[更新历史](cha/change.tex)及[许可证](License)。
