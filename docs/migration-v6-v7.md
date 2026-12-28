# 从 VividBook 6 迁移到 7

[返回首页](../README.md) · [V6.0.0 源码包](https://github.com/Azure1210/VividBooK/archive/refs/tags/V6.0.0.zip) · [V6 手册](pdf/VividBook-v6.pdf) · [V7 手册](pdf/VividBook-zh.pdf) · [V7 接口表](api.md)

V7 保留了经典插画版式，但更换了类选项、封面命令和定理参数。**如果书稿即将交付，建议先沿用 V6 完成这一版。** 需要迁移时，复制一份书稿，保留原来的 PDF 以便核对页码和引用。

## 1. 分开存放两个版本

- 用 ZIP 的读者可以直接[下载 V6.0.0](https://github.com/Azure1210/VividBooK/archive/refs/tags/V6.0.0.zip)。这个标签指向 V7 合并前的主线 `38b3390`。
- 用 Git 的读者可以在仓库根目录执行下方命令，把 V6 检出到相邻的独立目录。当前目录仍可继续编写 V7 书稿。

~~~sh
git fetch origin tag V6.0.0
git worktree add --detach ../VividBooK-v6 V6.0.0
~~~

在迁移副本中，将旧类文件换成 [template](../template/) 中的 `vividbook.cls` 和同一版本的全部 10 个 `vividbook-*.sty`。保留自己的章节、图片和文献库。使用新的输出目录，避免读取 V6 的辅助文件。先挑一章试排，核对无误后再迁移其他章节。

## 2. 先调整导言区

V6 原手册使用这一行。

~~~tex
\documentclass[lang=cn,10pt,newtx,thmcnt=section,cod=minted]{vividbook}
~~~

如果仍希望按节编号、排代码并使用数字文献，可从下面的 V7 设置开始。没有代码或文献时，删去相应选项即可。

~~~tex
\documentclass[language=zh,theme=classic,theorems=section,
  font=termes,math-font=termes,code,bibliography=numeric]{vividbook}
~~~

| V6 写法 | V7 写法 | 迁移时留意 |
|---|---|---|
| `lang=cn`、`cn` / `lang=en`、`en` | `language=zh` / `language=en` | 未指定时，默认语言从英文变为中文 |
| `10pt`、`newtx` | `theme=classic,font=termes,math-font=termes` | 经典版式使用 10 pt，其余使用 11 pt。换用 OpenType 数学字体后应复查公式和换行 |
| `chinesefont=nofont` | `cjk-font=custom` | 在导言区自行设置中文字体，见[示例](../tests/custom.tex) |
| `thmcnt=section` / `thmcnt=chapter` | `theorems=section` / `theorems=chapter` | 默认按类型独立计数。要让定理、引理等共用序号，再加 `counters=shared` |
| `mode=simple` | 可从 `boxes=false` 开始 | V7 的 `mode` 只接受 `draft` 和 `final`，控制模板管理的插画 |
| `device=pad` | `paper=tablet` | 新版尺寸为 162 × 216 mm，需复核分页 |
| `noanswer`、`result=noanswer` | `answers=false` | 隐藏 `solution` 和 `solution*`，证明仍显示 |
| `cod=minted`、`minted` | `code` | 要同时迁移正文代码环境，见第 5 节 |
| `bibstyle`、`citestyle`、`bibend` | `bibliography=numeric`、`authoryear` 或 `gb7714` | 默认关闭文献模块，开启后使用 Biber |

`color`、`toc=twocol`、`marginpar` 等旧键也不能直接传给 V7。配色从 `theme` 中选择，版心通过 `\VividSetup{layout={...}}` 调整。双栏目录等自定义功能需要单独检查。全部可用的类选项见[选项表](api.md#1-类选项)。

## 3. 封面和章图改用统一配置

保留 `\title`、`\author`、`\date` 和 `\maketitle`。旧版的 `\subtitle`、`\institute`、`\version`、`\extrainfo` 分别对应 `cover` 中的 `subtitle`、`institution`、`edition`、`motto`。原来用 `\bioinfo` 排印邮箱时可以改用 `email`。

下面是完整书稿。想试用仓库自带的插画，可将它保存为仓库根目录下的 `migration.tex`，按第 6 节编译。独立书稿可按原目录结构复制 [assets/figures/](../assets/figures/)，也可以把示例中的路径换成自己的图片。

~~~tex
\documentclass[language=zh,theme=classic,theorems=section]{vividbook}
\title{分析讲义}
\author{你的名字}
\VividSetup{
  cover={subtitle={第一册},institution={数学系},edition={修订版},
         image=assets/figures/cover4.pdf,logo=assets/figures/logo-blue.pdf},
  part={image=assets/figures/cov18.pdf,mini-toc=true},
  chapter={image=assets/figures/1210.pdf,mini-toc=true}
}
\begin{document}
\maketitle
\frontmatter
\tableofcontents
\mainmatter
\part{实分析}
\chapter{连续函数}
\section{最值}
\begin{theorem}[title={最值定理},label=thm:extreme]
  闭区间 $[0,1]$ 上的实值连续函数一定能取到最大值和最小值。
\end{theorem}
由\autoref{thm:extreme} 可知，函数 $f(x)=x^2$ 在该区间上能取到最小值。
\end{document}
~~~

- `\cover{cover4.pdf}` 和 `\logo{logo-blue.pdf}` 对应上例中的 `cover/image` 和 `cover/logo`。写出相对书稿目录的路径与文件扩展名。
- 原来的 `\partsimage{cov18.pdf}` 改成 `\VividSetup{part={image=assets/figures/cov18.pdf}}`，放在对应的 `\part` 之前。
- 原来的 `\chapterimage{q2.pdf}` 改成 `\VividSetup{chapter={image=assets/figures/q2.pdf}}`，放在对应的 `\chapter` 之前。用 `\VividSetup{chapter={image={},page=1}}` 清空章图。

## 4. 逐条检查定理和标签

**即使编译成功，也要检查旧定理语法。** V7 只从方括号读取选项。旧版两个花括号中的标题和标签会被当作正文排出来，导致 `\ref` 显示 `??`。

~~~tex
% V6
\begin{theorem}{Fubini 定理}{fubi}
  定理正文。
\end{theorem}
见定理~\ref{thm:fubi}。
~~~

~~~tex
% V7
\begin{theorem}[title={Fubini 定理},label={thm:fubi}]
  定理正文。
\end{theorem}
见定理~\ref{thm:fubi}。
~~~

- **保留完整标签。** V6 默认彩框会把 `{fubi}` 补成 `thm:fubi`。V7 的 `label` 键使用你写入的完整字符串。旧标签的常见前缀有 `thm:`、`def:`、`lem:`、`cor:`、`pro:`、`axi:`、`pos:`。可从旧书稿的 `\ref` 或 `.aux` 文件核实。
- **已有显式标签时只改标题。** `\begin{definition}[可积性]\label{def:int2}` 改成 `\begin{definition}[title={可积性}]\label{def:int2}`。每条只写一次标签。使用 `\autoref{def:int2}` 时，删掉前面手写的“定义”以免重复。
- **标题里含右方括号时**，当前版本可能会提前截断标题。正文中的 `$[0,1]$` 可以照写。如果区间必须留在标题里，可暂时给公式单独加一层花括号，例如 `title={闭区间 {$[0,1]$} 上的最值}`。
- **旧自定义环境需逐项检查。** `\VIVIDnewtheorem`、`ascolorbox1`、`problemset` 没有同名的 V7 接口。可按内容选用 `\newtheorem`、`decorativebox`、`exercise` 或 `problem`，再检查编号和目录。

## 5. 代码和文献按需启用

在类选项中写 `code`，把 `\begin{minted}{python}` 和 `\end{minted}` 改成以下环境。旧的 `highlightlines` 改为 `highlight-lines`。源码从下一行开始，结束标记单独占一行。

~~~tex
\begin{codeblock}[language=python,highlight-lines={2}]
def square(x):
    return x * x
\end{codeblock}
~~~

`codeblock` 和 `terminal` 只展示源码。`latexdemo` 会执行内部的 LaTeX，只能用于可信示例。新版着色规则较简单，跨行字符串和复杂语法的颜色可能与 minted 不同。

有文献时，选择 `bibliography=numeric` 等样式，保留书稿自己的引用键和文献库路径。仓库示例使用 `\addbibresource{assets/reference.bib}`。在书末使用 `\printbibliography[heading=vivid]`。含文献的完整例子见[中文示例](../examples/minimal-zh.tex)和[英文示例](../examples/minimal-en.tex)。

## 6. 编译并核对

从书稿目录任选一条命令。用自己的文件名替换 `migration.tex`。latexmk 会按需重跑排版引擎和 Biber。

~~~sh
latexmk -xelatex -no-shell-escape -outdir=build/v7-xe migration.tex
latexmk -lualatex -no-shell-escape -outdir=build/v7-lua migration.tex
~~~

- 在 PDF 中搜索 `??`，在最终日志搜索 `undefined references`、`multiply defined` 和 `Missing character`。即使没有警告，也请抽查未被引用的定理，确认标签没有混进正文。
- 对照原 PDF，检查封面、目录、章图、定理编号和跨页框。点击几条引用，确认能跳到正确的定理或公式。
- 如果有学生版，分别编译 `answers=true` 和 `answers=false`，核实隐藏解答后题目与证明依旧可见。

如果只想继续使用旧版，回到保留的 V6 书稿目录即可。已经改成 V7 写法的章节需要和模板一起恢复到 V6 版本。
