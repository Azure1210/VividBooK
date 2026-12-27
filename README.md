# VividBook 7.0

VividBook 是一套用 XeLaTeX 或 LuaLaTeX 排印中英文书籍的文档类。第七版默认使用原版的插画封面、半透明章名条、分部花饰、彩色定理签和三色按钮代码窗口。中文和英文手册从一份最小书稿写到完整的平面旋转实验，公式、图、代码与书目都有可点击的引用。

[中文使用手册](output/pdf/VividBook-zh.pdf) · [English guide](output/pdf/VividBook-en.pdf) · [视觉设计系统](docs/design.md) · [环境与选项](docs/api.md) · [第二阶段验收](docs/phase2.md)

[![原版与第七版页面对照](output/comparison/overview.png)](docs/design.md)

## 写第一本书

推荐使用 TeX Live 2026，安装中文字体、FontAwesome.otf、pgfornament 和 tcolorbox。将根目录下的 `vividbook.cls` 和全部 `vividbook-*.sty` 文件放在书稿旁，或一起安装到本地 TeX 树的 `tex/latex/vividbook/`。以下内容可直接保存为 `book.tex`。这个最小示例不需要图片或文献库。

~~~tex
\documentclass[language=zh,theme=classic,paper=a4]{vividbook}
\VividSetup{chapter={mini-toc=true}}
\begin{document}
\chapter{距离}
\section{直角三角形}
\begin{theorem}[title={勾股定理},label={thm:right}]
  两直角边长为 $a,b$ 的三角形，其斜边长为 $\sqrt{a^2+b^2}$。
\end{theorem}
由\autoref{thm:right} 得到 $\sqrt{3^2+4^2}=5$。
\end{document}
~~~

~~~sh
latexmk -xelatex -no-shell-escape -outdir=build/xe book.tex
latexmk -lualatex -no-shell-escape -outdir=build/lua book.tex
~~~

[中文最小书稿](examples/minimal-zh.tex)与[英文最小书稿](examples/minimal-en.tex)还演示了文献引用。使用文献时，安装与 biblatex 匹配的 Biber。中文手册使用 biblatex-gb7714-2015。排版引擎不执行外部命令。普通源码按字面显示，只有明确使用 latexdemo 才会执行其中的 LaTeX。

## 统一切换盒子主题

先用 `box-theme` 为全书的 19 种教学环境和 5 种提示、装饰框选一套外观。写讲义可用 `textbook`，定理带折角飘带，练习与解答之间用虚线分隔。另有经典彩签 `classic`、现代卡片 `modern`、典雅花饰 `ornate` 和学术极简 `minimal`。

~~~tex
\documentclass[theme=azure,box-theme=textbook]{vividbook}
\begin{document}
\chapter{数列}
\begin{theorem}[title=求和]前 $n$ 个奇数的和为 $n^2$。\end{theorem}
{\VividSetup{box-theme=ornate}
 \begin{example}前三个奇数的和是 $1+3+5=9$。\end{example}}
\begin{exercise}求前五个奇数的和。\begin{solution}答案是 $25$。\end{solution}\end{exercise}
\end{document}
~~~

省略 `box-theme` 时使用 `auto`。当前配色 `classic`、`minimal` 分别配同名盒子主题，其余配色配 `modern`。显式选择后，换配色会保留框型。盒子主题本身不加载经典页式或 FontAwesome。需要统一调整某一类时，用 `\VividSetup{box-style={statement=ribbon,callout=outline}}`，单条环境中的 `[style=...]` 优先。详见[主题对照表](docs/api.md#盒子主题与角色覆盖)和[跨页试样](tests/boxthemes.tex)。

## 使用原版插画

仓库中的两本手册都选用 `theme=classic` 和 A4。下面的设置依次使用原版封面、Logo、书房分部背景与第一章横幅。将它们放在前例的导言区，在 `\begin{document}` 之后调用 `\maketitle`、`\mainmatter` 和 `\part{模板介绍}`。其他六套主题仍可从类选项中选择。

~~~tex
\title{VividBook}
\author{雨霓同学 \& Azure1210}
\VividSetup{
  cover={image=figure/cover4.pdf,logo=figure/logo-blue.pdf,
         subtitle={Bringing Color to Knowledge},edition=7.0},
  part={image=figure/cov18.pdf,mini-toc=true},
  chapter={image=figure/1210.pdf}
}
~~~

模板本身不携带作者资料。随书示例保留了原版的作者署名、邮箱和致谢页图像。准备自己的书稿时，可直接从最小示例开始。完整示例中的联系方式与二维码位于 [共用入口](cha/book.tex) 和 [致谢页](cha/credits.tex)。

## 构建仓库

请在仓库根目录运行。始终保留输出目录，根目录的 [VividBook.pdf](VividBook.pdf) 是供对照的原版。

| 命令 | 结果 |
|---|---|
| make 或 make xe | 在 build/xe/ 生成中文 VividBook.pdf 和英文 VividBook-en.pdf |
| make lua | 在 build/lua/ 生成同样两份手册 |
| make examples | 将中英文最小示例各用两种引擎编译 |
| make preview | 在 build/preview/ 生成略去类管理插图的中文稿 |
| make publish | 将两份 XeLaTeX 成书复制到 output/pdf/ |
| make compare | 渲染原版与新版，更新 output/comparison/，另需 Poppler 和 ImageMagick 7 |
| make -j4 check | 运行双引擎测试和产物检查。仅维护者的检查脚本另需 Python 3、pypdf、pdftoppm、pdftotext、pdffonts |
| make clean | 清理常规构建目录，保留原版、正式输出和插图 |

完整示例分别从 [VividBook.tex](VividBook.tex) 和 [VividBook-en.tex](VividBook-en.tex) 进入。两者共用 [章序](cha/book.tex) 和各章的双语正文。更换语言、主题和字体的示例见 [API 参考](docs/api.md)。

## 项目与许可

项目由雨霓同学与 Azure1210 等人持续完善，感谢雾月老师和参与历次试排的读者。模板源自 [ElegantBook](https://github.com/ElegantLaTeX/ElegantBook) 和 Mathias Legrand 的 [The Legrand Orange Book](https://www.latextemplates.com/template/the-legrand-orange-book)，并参考了 A-Level-Physics 与 Beautybook。类文件及新增示例按 [LPPL 1.3c 或以后版本](License) 分发。原有插图与演示素材保留在原目录。

[第一阶段架构审计](docs/architecture.md) 和 [第一阶段验收](docs/validation.md) 仅记录当时的状态。当前接口按第七版手册和 API 参考编写。
