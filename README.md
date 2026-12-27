# VividBook 7.0

> 生动的现代 LaTeX 中英文书籍模板 —— 保留经典插画版式，全面重构为 LaTeX3 架构，原生支持 XeLaTeX 与 LuaLaTeX，开箱即用。

[中文使用手册](output/pdf/VividBook-zh.pdf) · [English Guide](output/pdf/VividBook-en.pdf) · [环境与 API 参考](docs/api.md) · [视觉设计系统](docs/design.md) · [盒子主题试样](tests/boxthemes.tex)

[![原版与第七版页面对照](output/comparison/overview.png)](docs/design.md)

---

## 核心特性

- **适配高版本 LaTeX**：基于 LaTeX2e（2024+）与 `expl3` / `l3keys` 重构，模块化拆分 `vividbook-*.sty`，推荐 TeX Live 2026，完整兼容 **XeLaTeX** 与 **LuaLaTeX**。
- **零外部依赖开箱即用**：代码高亮由 `fvextra` 纯 TeX 实现，无需 `-shell-escape`、Python 或 `minted`；普通源码严格逐字排印，仅 `latexdemo` 执行演示代码。
- **保留原版经典插画版式**：默认 `theme=classic` 完整保留通栏封面、半透明章名条、分部卷草花饰、彩色定理签、花色角标与三色控制点代码窗口。
- **配色与盒子主题解耦**：内置 **7 套配色主题（`theme`）** 与 **5 套盒子主题（`box-theme`）**，支持自由组合、按语义角色微调（`box-style`）及正文局部切换，无需逐个手动配置盒子样式。
- **双语与现代数学排版**：通过 `language=zh|en` 一键切换中英文标签与 `\autoref` 自动引用；采用 `unicode-math` + OpenType 数学字体，按需加载 `siunitx` 与 `biblatex`（Biber，支持 `numeric` / `authoryear` / `gb7714`）。

---

## 快速开始

### 环境要求

推荐使用 **TeX Live 2026**（含中文字体、`tcolorbox`、`fvextra`；使用经典插画版式另需 `FontAwesome.otf` 与 `pgfornament`）。将根目录下的 `vividbook.cls` 与全部 `vividbook-*.sty` 放在书稿同目录，或安装到本地 TeX 树的 `tex/latex/vividbook/`。

### 最小示例

将以下内容保存为 `book.tex`（无需图片或文献库）：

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

使用 XeLaTeX 或 LuaLaTeX 编译（推荐始终指定独立输出目录）：

~~~sh
latexmk -xelatex -no-shell-escape -outdir=build/xe book.tex
latexmk -lualatex -no-shell-escape -outdir=build/lua book.tex
~~~

含文献引用的最小书稿见 [examples/minimal-zh.tex](examples/minimal-zh.tex) 与 [examples/minimal-en.tex](examples/minimal-en.tex)。

---

## 主题与盒子配置

VividBook 7.0 将**配色（`theme`）**与**盒子外观（`box-theme`）**分离，免去逐个环境手写 `[style=...]` 的负担：

- **7 套配色主题（`theme`）**：`classic`（默认，含经典插画页式）、`azure`、`emerald`、`violet`、`amber`、`monochrome`、`minimal`。
- **5 套盒子主题（`box-theme`）**（默认 `auto` 随配色联动：`classic`→`classic`，`minimal`→`minimal`，其余配色→`modern`）：

| `box-theme` | 视觉风格 | 适用场景 |
|---|---|---|
| `classic` | 多色浮动标题签、末段花色、角标例题、虚线练习框、双线点边花框 | 原版插画书、彩色笔记 |
| `modern` | 侧线色带、浅底定义、圆角轮廓框、简洁图标 | 技术文档、电子讲义 |
| `textbook` | 折角飘带定理、无花色定义签、角标例题、虚线解答练习框 | 教材、竞赛与课堂讲义 |
| `ornate` | 点双线花框、飘带例题、居中双线小结、四角星花装饰框 | 人文专著、精装纪念册 |
| `minimal` | 上下细线、短批注无框、默认关闭图标 | 严肃学术专著、低墨量打印 |

### 示例：组合配色、盒子主题与角色微调

~~~tex
\documentclass[theme=azure,box-theme=textbook]{vividbook}
\VividSetup{box-style={callout=outline}} % 按语义角色统一覆盖
\begin{document}
\chapter{数列}
\begin{theorem}[title={奇数和}]前 $n$ 个正奇数的和为 $n^2$。\end{theorem}
\begin{exercise}
  求前五个正奇数的和。
  \begin{solution}答案为 $5^2=25$。\end{solution}
\end{exercise}
{\VividSetup{box-theme=ornate}
 \begin{decorativebox}[title={延伸思考}]偶数和是否有类似的几何拼图？\end{decorativebox}}
\end{document}
~~~

> 优先级：**单环境 `[style=...]` > `box-style` 角色覆盖 > `box-theme` 主题预设**。盒子主题不依赖经典页式或 `FontAwesome`，可与任意配色自由搭配。详细映射表见 [docs/api.md](docs/api.md#盒子主题与角色覆盖)。

---

## 使用原版插画

在导言区配置封面图、Logo、分部底图与章图（正文开始后调用 `\maketitle`、`\mainmatter` 与 `\part{...}`）：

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

模板类文件本身不包含作者隐私资料；仓库随附示例保留了原版署名与致谢图像，位于 [cha/book.tex](cha/book.tex) 与 [cha/credits.tex](cha/credits.tex)。

---

## 构建与校验

在仓库根目录执行（根目录 [VividBook.pdf](VividBook.pdf) 为 V6 原版视觉对照，请保留输出目录）：

| 命令 | 说明 |
|---|---|
| `make` 或 `make xe` | 用 XeLaTeX 在 `build/xe/` 编译中英文完整手册（[VividBook.tex](VividBook.tex)、[VividBook-en.tex](VividBook-en.tex)） |
| `make lua` | 用 LuaLaTeX 在 `build/lua/` 编译中英文完整手册 |
| `make examples` | 用双引擎编译中英文最小示例 |
| `make preview` | 以 `mode=draft` 快速预览中文稿（略去类管理插图） |
| `make publish` | 将 XeLaTeX 成品手册发布到 `output/pdf/` |
| `make compare` | 更新 `output/pdf/` 与 `output/comparison/` 对照图（需 Poppler 与 ImageMagick 7） |
| `make -j4 check` | 运行全部双引擎编译与自动化检查（需 Python 3、`pypdf`、`pdftoppm`、`pdftotext`、`pdffonts`） |
| `make clean` | 清理 `build/` 目录，保留原版 PDF、正式输出与插图 |

---

## 项目说明与许可

- **致谢**：项目由雨霓同学与 Azure1210 等人持续维护，感谢雾月老师及参与试排的读者。设计灵感源自 [ElegantBook](https://github.com/ElegantLaTeX/ElegantBook) 与 Mathias Legrand 的 [The Legrand Orange Book](https://www.latextemplates.com/template/the-legrand-orange-book)，并参考了 A-Level-Physics 与 Beautybook。
- **许可**：类文件与新增示例遵循 [LPPL 1.3c 或更高版本](License) 分发，原有插图与素材保留在原目录。
- **文档索引**：[环境与 API](docs/api.md) · [视觉设计系统](docs/design.md) · [第一阶段架构审计](docs/architecture.md) · [第一阶段验收](docs/validation.md) · [第二阶段验收](docs/phase2.md)
