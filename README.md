# VividBook 7.0

VividBook 是一套中英文 LaTeX 书籍模板。默认的 `classic` 版式保留了通栏章图、半透明章名条、分部目录和彩色定理签。写教材时可以单独换一套练习框，也可以隐藏解答，给学生排一份讲义。

项目由 [Azure1210](https://github.com/Azure1210) 维护。感谢 [Hanserwei](https://github.com/Hanserwei) 在 [PR #5](https://github.com/Azure1210/VividBooK/pull/5) 中贡献 V7 的模块化重构、盒子主题、双语手册和回归测试。[查看这次贡献的 6 个提交](https://github.com/Azure1210/VividBooK/pull/5/commits)。

[中文手册](docs/pdf/VividBook-zh.pdf) · [English guide](docs/pdf/VividBook-en.pdf) · [English example](examples/minimal-en.tex) · [完整选项与环境](docs/api.md) · [新旧页面对照](docs/comparison/overview.png)

> **正在用 V6 写书？** `main` 已切换到 V7。旧书稿请保留原来的模板，或[下载 V6.0.0](https://github.com/Azure1210/VividBooK/archive/refs/tags/V6.0.0.zip)。升级前先看 [V6 → V7 迁移指南](docs/migration-v6-v7.md)。只替换 `vividbook.cls` 会缺少模块，旧定理写法还可能让标签混入正文。

## 排第一本书

推荐使用完整的 TeX Live 2026，选择 XeLaTeX 或 LuaLaTeX。类文件要求 LaTeX2e 2024-11-01 或更新版本。默认使用 TeX Live 中的饮水或 Fandol 中文字体，经典版式还需要 `FontAwesome.otf` 和 `pgfornament`。

1. [下载主线源码](https://github.com/Azure1210/VividBooK/archive/refs/heads/main.zip)并解压。打开 [template/](template/)，把里面的 `vividbook.cls` 和全部 10 个 `vividbook-*.sty` 复制到书稿目录，与 `book.tex` 放在同一层。
2. 在这个目录新建 `book.tex`，保存为 UTF-8。下面的例子不需要图片、文献库或 Python。
3. 在书稿目录运行下方任意一条编译命令。打开对应输出目录里的 `book.pdf`，点击正文中的“定理 1.1”即可回到定理。

~~~tex
\documentclass[language=zh,theme=classic,box-theme=textbook]{vividbook}
\title{数列小讲义}
\author{你的名字}
\begin{document}
\maketitle
\mainmatter
\chapter{数列求和}
\begin{theorem}[title={前几项奇数的和},label=thm:odd]
  前 $n$ 个正奇数的和为 $n^2$。
\end{theorem}
由\autoref{thm:odd} 可知，$1+3+5+7=16$。
\begin{exercise}
  前十个正奇数的和是多少？
  \begin{solution}取 $n=10$，得到 $10^2=100$。\end{solution}
\end{exercise}
\end{document}
~~~

~~~sh
latexmk -xelatex -no-shell-escape -outdir=build/xe book.tex
latexmk -lualatex -no-shell-escape -outdir=build/lua book.tex
~~~

想隐藏上例中的答案，在类选项中加入 `answers=false`。要换回经典定理签和练习框，把 `box-theme=textbook` 改成 `box-theme=classic`。可以在[五种盒子主题的同一节课](tests/boxthemes.tex)里比较效果。

## V7 类选项速查

把选项写在 `\documentclass[...]{vividbook}` 的方括号内，多个选项用英文逗号分隔。布尔键单独写出时表示 `true`。遇到 `Unknown VividBook key` 时，先检查是否用了 [V6 旧参数](docs/migration-v6-v7.md)。

| 选项 | 默认值 | 可选值或用途 |
|---|---|---|
| `language` | `zh` | `zh`、`en`，切换标题和引用名称 |
| `paper` | `a4` | `a4`、`a5`、`b5`、`tablet` |
| `twoside`、`openright` | 均为 `false` | 启用双面排版，指定章与分部从右页开始 |
| `mode` | `final` | `draft` 跳过模板管理的插画，保留正文插图 |
| `theme` | `classic` | `classic`、`azure`、`emerald`、`violet`、`amber`、`monochrome`、`minimal` |
| `box-theme` | `auto` | 跟随配色，或选 `classic`、`modern`、`textbook`、`ornate`、`minimal` |
| `font`、`math-font` | 均为 `auto` | 西文与数学字体分别可选 `termes`、`libertinus`、`modern`、`custom` |
| `cjk-font` | `auto` | `yinshui`、`fandol`、`custom` |
| `theorems` | `chapter` | `chapter` 按章编号，`section` 按节编号，`none` 关闭教学环境 |
| `counters` | `independent` | 各类分别计数，`shared` 让不同类型共用编号 |
| `boxes`、`answers` | 均为 `true` | 分别控制教学框装饰、解答可见性 |
| `code`、`units` | 均为 `false` | 分别加载代码环境和 `siunitx` |
| `bibliography` | `none` | `numeric`、`authoryear`、`gb7714`，使用 biblatex 和 Biber |

封面、章图、局部目录和盒子样式通过 `\VividSetup` 配置。详见[接口说明](docs/api.md)、[配色与版式](docs/design.md)和[手册共用导言区](manual/book.tex)。展示源码用 `codeblock` 或 `terminal`，只有 `latexdemo` 会把示例作为 LaTeX 执行，请仅放入可信内容。

## 仓库目录

| 目录 | 用途 |
|---|---|
| [template/](template/) | 模板本体。主类 [vividbook.cls](template/vividbook.cls) 加载同目录的 10 个模块 |
| [manual/](manual/) | [中文入口](manual/VividBook.tex)、[英文入口](manual/VividBook-en.tex) 共用 [book.tex](manual/book.tex) 和[各章源码](manual/chapters/) |
| [assets/](assets/) | [封面与插图](assets/figures/)、[动画帧](assets/frames/)和[示例文献](assets/reference.bib) |
| [examples/](examples/) | 带文献的[中文](examples/minimal-zh.tex)和[英文](examples/minimal-en.tex)短书稿 |
| [docs/](docs/) | [PDF 手册](docs/pdf/)、[新旧版对照](docs/comparison/)、[迁移指南](docs/migration-v6-v7.md)、[接口](docs/api.md)、[版式](docs/design.md)与[历史记录](docs/history/) |
| [tests/](tests/) | 版式、编号、引用、分页和错误提示的测试书稿与检查脚本 |

## 编译仓库里的示例和手册

**请从仓库根目录运行命令。** [latexmkrc](latexmkrc) 会让 TeX 在 `template/` 中查找类文件和模块，插图与文献路径也从根目录算起。示例和手册需要 Biber。以下命令可在 PowerShell 或常用的 Unix shell 中运行。

~~~sh
latexmk -xelatex -no-shell-escape -outdir=build/xe examples/minimal-zh.tex
latexmk -xelatex -no-shell-escape -outdir=build/xe examples/minimal-en.tex
latexmk -xelatex -no-shell-escape -outdir=build/xe manual/VividBook.tex
latexmk -xelatex -no-shell-escape -outdir=build/xe manual/VividBook-en.tex
~~~

中文手册会生成 `build/xe/VividBook.pdf`。使用 LuaLaTeX 时，把 `-xelatex` 和 `build/xe` 分别换成 `-lualatex` 和 `build/lua`。编辑器中也要把工作目录设为仓库根目录，并启用 latexmk 的配置文件。直接调用排版引擎时，需自行将 `template/` 加到 `TEXINPUTS` 并保留默认搜索路径。

### 维护与发布

安装 GNU Make 后可使用下列目标。`build/` 只存放本地编译结果，Git 会忽略它。

| 命令 | 作用 |
|---|---|
| `make xe` 或 `make lua` | 用指定引擎编译两种语言的手册 |
| `make preview` | 将跳过封面和篇章插画的中文草稿放进 `build/preview/` |
| `make check` | 用两个引擎编译手册、示例和测试书稿，再[检查 PDF 和错误提示](tests/check.py) |
| `make publish` | 用 XeLaTeX 成品更新 `docs/pdf/` 下的中英文手册，保留 [V6 原版](docs/pdf/VividBook-v6.pdf) |
| `make compare` | 更新手册，再用[对照脚本](tests/compare.sh)生成 `docs/comparison/` 下的版面图 |

检查需要 Python 3、`pypdf` 和 Poppler 的 `pdffonts`、`pdftotext`、`pdftoppm` 及中文映射数据。如果 Python 命令是 `python`，可用 `make check PYTHON=python`。发布和生成对照图需要 Unix 命令行工具，对照脚本还使用 Bash 和 ImageMagick 7。

## 沿革与致谢

2019 年，在 LaTeX 工作室看到超理汉化组排印的《热力学与统计物理导论》后，我开始尝试把 [The Legrand Orange Book](https://www.latextemplates.com/template/the-legrand-orange-book) 的章图和目录，与 [ElegantBook](https://github.com/ElegantLaTeX/ElegantBook) 的封面和定理环境结合起来。2022 年初发布 2.1 版，后来加入了章内小目录。2023 年，模板更名为 VividBook。

感谢雨霓同学、雾月老师、Beautybook 作者以及参与试排和反馈的读者。

[旧版项目介绍](https://github.com/Azure1210/VividBooK/blob/V6.0.0/README.md) · [许可证](License)
