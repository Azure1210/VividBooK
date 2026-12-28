# VividBook 7.0 第一阶段技术说明
> 本文保留第一阶段的目录结构和模块清单。当前目录见[仓库首页](../../README.md#仓库目录)。第二阶段的模块关系见 [设计系统](../design.md)，现行接口见 [API](../api.md)。

审计基线为本地提交 `e096543`。检查范围包括旧类的 2,268 行和 51 个直接依赖、入口与五个章节文件、六条文献、Makefile、回归样例及仓库内的图形资源。旧版 PDF 仅用于核对视觉意图。接口定义以 [README](../../README.md) 为准。

## 基类决策

| 候选 | 适用性与代价 | 结论 |
|---|---|---|
| [标准 book](https://ctan.org/pkg/latex-base) | 有完整的书籍分区、计数器和附录语义。要通过公开接口管理中文标题，还需启用 CTeX 的 heading 功能 | 由 ctexbook 间接使用 |
| [ctexbook](https://ctan.org/pkg/ctex) | 原生衔接 book 的章节结构、标题格式、断行标点与中英两套 scheme。章图、小目录可放入 format、aftertitle，页眉可读 CTEXifname 和 CTEXthechapter | 采用，双引擎共享一个基类 |
| [scrbook](https://ctan.org/pkg/koma-script) | 有 chapterlinesformat、tocbasic、typearea 和 scrlayer-scrpage 等扩展点。中文章名、编号和附录需再接入 CTeX；固定毫米边距也需协调版心计算 | 若未来改用 KOMA 排版体系，应统一更换标题和版面层。当前不混用两套体系 |

本机对照了 `book.cls`、`ctexbook.cls`、`ctex-scheme-*-book.def`、`scrbook.cls` 和 `scrguide-en` 的标题、目录、页眉与版面章节。选择依据是中文书籍所需的公开接口、依赖边界和实际回归结果，未对三种基类做速度排名。

## 目录与加载关系

~~~text
VividBooK/
├── vividbook.cls              引擎检查、类选项、基类与模块装配、PDF 导航
├── vividbook-language.sty     模板词表、自动引用名
├── vividbook-theorems.sty     陈述、证明、解答及编号策略
├── vividbook-fonts.sty        CJK、拉丁字族、Unicode 数学和单位
├── vividbook-layout.sty       配置入口、配色、版心、页眉、章节与目录
├── vividbook-cover.sty        封面字段和标题页
├── vividbook-boxes.sty        可分页框与定理外观
├── vividbook-code.sty         逐字代码与行高亮
├── vividbook-bib.sty          文献样式、Biber、标题词条
├── VividBook.tex / cha/       整书入口与各章
├── examples/                  minimal-zh.tex、minimal-en.tex
├── reference.bib              中英文示例数据库
├── VividBook.pdf              原版视觉参考
├── figure/ / demopdf/         封面、标志、章图等资源与动画帧
├── tests/                     core.tex、custom.tex、regression.tex、check.py
├── docs/                      架构、设计清单、验收
├── Makefile / .gitignore      构建、隔离输出
└── README.md / License        用法与许可
~~~

所有运行文件放在同一层，通过 TeX 的文件搜索定位，无相对目录回跳。把一个类和八个模块放入 `tex/latex/vividbook/` 即可形成 TDS 运行目录。示例、测试与图形不属于运行依赖。

1. 主类检查 XeTeX 或 LuaTeX，在 `\LoadClass` 前用 `\DeclareKeys` 和一次 `\ProcessKeyOptions` 解析配置。只有已知键能进入配置，`.usage=load` 约束会影响宏包选择的键。`ctexbook` 仅接收显式构造的选项。
2. CTeX 负责载入引擎层和 fontspec。语言模块从当前 scheme 补充项目词表。先加载 amsmath，再按需加载 amsthm，最后启用 unicode-math。定理只使用语言词条和排版时解析的语义颜色。
3. 版面模块定义 `\VividSetup` 和主题，加载封面模块。章、分部、布局与封面各用同一键族的子路径。`layout/margin` 和两个 `mini-toc` 键在根键族登记导言区限制，嵌套语法与路径语法遵守同一限制。`begindocument/before` 一次应用 geometry。行距、颜色、答案可见性与章图按分组作用。
4. 彩框模块只在已启用定理时给陈述环境挂接外观。代码和文献分别按需加载。hyperref、bookmark 提供 PDF 语言标记、元数据、链接和书签。etoc 仅在导言区首次请求小目录时载入。
5. `\chapter`、`\part`、`\appendix` 和主目录均由原生实现维护。分部背景使用一次性 `shipout/background` 钩子，附录和后记前通过 `\etocsetlocaltop.toc` 结束分部。局部目录在分组内使用 `\LinkTargetOff`，使章后 `\label` 保留原章节锚点。标题页只在自身范围内关闭页面锚点。

配置使用 [LaTeX 类作者手册 §4.4](https://www.latex-project.org/help/documentation/clsguide.pdf)、[l3kernel 的 interface3](https://ctan.org/pkg/l3kernel) 与 [LaTeX Hook Management](https://www.latex-project.org/help/documentation/lthooks-doc.pdf) 的接口。模块共用 `vivid` 命名空间，状态为局部变量或常量。封面读取 LaTeX 标准类保存的标题、作者、日期。实现没有读写第三方包的私有变量或替换其内部命令。

## 直接依赖审计

以下按项目直接调用的接口归类。CTeX、unicode-math、hyperref、biblatex 等上游仍可内部加载 kvoptions、etoolbox、xparse、fontenc 等文件。回归检查关注实际排版的字体、引擎以及项目直接声明的可选依赖。

| 旧依赖或候选 | 7.0 处理 | 理由 |
|---|---|---|
| iftex、kvoptions、etoolbox | 删除直接加载 | 内核引擎条件、l3keys、布尔值与环境钩子覆盖原用途。旧代码并未直接加载 xparse，继续使用[内核中的文档命令接口](https://ctan.org/pkg/xparse) |
| ctex、fontspec | 改由 ctexbook 统一引入 | [xeCJK](https://ctan.org/pkg/xecjk) 和 [LuaTeX-ja](https://ctan.org/pkg/luatexja) 分别由 CTeX 后端装配。按 [fontspec](https://ctan.org/pkg/fontspec) 文件名选字族，避免依赖操作系统字体注册 |
| amsmath、amsthm | 保留前者，后者按需 | AMS 公式与证明语义分离，编号由 `\newtheorem` 和标准 `\label` 维护 |
| newtxmath、mtpro2、esint、mathrsfs、amsfonts、amssymb、bm、anyfontsize | 删除 | [unicode-math](https://ctan.org/pkg/unicode-math) 和 OpenType MATH 字体提供符号、花体、黑板粗体、积分与可缩放字形。移除临时编码切换、运算符重定义和商业字体路径 |
| 手写单位宏 | 替换为可选 [siunitx](https://ctan.org/pkg/siunitx) | 量值、单位和指数由一个解析器处理 |
| graphicx、xcolor、geometry | 保留 | 标准插图、语义色、[固定边距](https://ctan.org/pkg/geometry)。不默认加载表格颜色扩展，不读取 geometry 内部长度。禁用 shell 执行时使用 LuaTeX 图形驱动公开的禁用 EPS 转换开关 |
| [fancyhdr](https://ctan.org/pkg/fancyhdr) | 保留 | 页眉页脚可通过公开页式和 mark 命令完成，无需另写输出例程 |
| setspace、indentfirst、calc | 删除直接加载 | 使用 `\linespread`、CTeX 段首策略与 expl3 长度计算 |
| [titlesec、titletoc](https://ctan.org/pkg/titlesec)、appendix | 替换 | 章标题和附录使用 CTeX 接口。分部和章内目录按需启用 [etoc](https://ctan.org/pkg/etoc)。[tocloft](https://ctan.org/pkg/tocloft) 并非旧类直接依赖，本期无需再接管主目录 |
| wallpaper | 替换 | 一次性页面钩子负责分部背景，普通插图用于封面和章图 |
| [tcolorbox](https://ctan.org/pkg/tcolorbox)、[PGF/TikZ](https://ctan.org/pkg/pgf)（tikz）、pgfornament、varwidth | 移出第一阶段运行依赖 | 基础装饰采用色块和侧线。保留皮肤、花饰与水印需求，第二阶段按功能重新评估绘图开销和跨页边界 |
| [mdframed](https://ctan.org/pkg/mdframed) | 替换 | 分页提示框和定理统一用 [framed](https://ctan.org/pkg/framed) 的 MakeFramed、FrameCommand、FrameRestore。颜色和宽度局限在框内 |
| fontawesome、pifont、manfnt、bbding、adforn | 删除 | 避免图标私用区、编码字体与装饰专用字族。图标语义暂由标题和颜色表示 |
| listings、fvextra | 选用 [fvextra](https://ctan.org/pkg/fvextra) | 按需加载，支持逐字抄录、长行和行高亮。无外部命令、Python 高亮器或执行代码的默认路径 |
| hyperref、biblatex | 保留 [hyperref](https://ctan.org/pkg/hyperref)，新增 [bookmark](https://ctan.org/pkg/bookmark)，按需启用 [biblatex](https://ctan.org/pkg/biblatex) | 文献后端固定为 [Biber](https://ctan.org/pkg/biber)。中英文共用数据库，中文样式可选 [biblatex-gb7714-2015](https://ctan.org/pkg/biblatex-gb7714-2015)。缩写统一用直立大写，避免对中文字体请求小型大写字形 |
| csquotes、enumitem、caption、footmisc、booktabs、multicol、multirow、makecell、ulem | 交给作者按需使用 | 现有基础环境可直接使用标准引号、列表、题注、脚注和表格。恢复复杂版面时按具体功能选择依赖 |
| lipsum、hologo、zhlipsum、animate | 移出默认示例和类 | 使用真实书稿内容，致谢页采用静态首帧。zhlipsum 和 animate 仅为旧示例引入 |

## 版本与实测依据

- 核对了本机 `latex.ltx`、`ltkeys.dtx`、`expl3-code.tex` 和 l3kernel 更新记录。键的加载期与导言期限制由内核执行；跨文件设置不依赖自行补丁。
- 参照 CTeX 手册 §5、§7、§11.3、`ctex-engine-*.def`、`ctex-fontset-*.def` 及更新记录。2.6.7 加入饮水字库，2.6.8 与 xeCJK 3.11.0 协调自动加载。先选 `fontset=none`，再通过 `\ctexset` 选定预设。自动选择依次检查 [饮水](https://ctan.org/pkg/yinshui) 和已安装的 [Fandol](https://ctan.org/pkg/fandol)，后者已由 CTAN 归档。默认西文和数学预设采用 [TeX Gyre Math](https://ctan.org/pkg/tex-gyre-math)、[Libertinus](https://ctan.org/pkg/libertinus-fonts) 或 Latin Modern。
- 核对 fontspec 2.9h 和 unicode-math 0.8r 的变更说明及引擎文件。前者已取消显式载入 xparse，后者仍有自己的依赖。最终 PDF 用 `pdffonts` 检查实际嵌入的字形来源。
- 试编使用 xeCJK 3.11.0 和 tcolorbox 6.11.0。正文第一段直接放置 breakable 盒时，XeTeX 触发段落回调错误，LuaTeX 通过。对照两个宏包源码和 tcolorbox 的颜色栈更新记录后，改用可以双引擎通过的 framed 0.96。没有保留按版本号修改私有回调的旧代码。
- 对照 `hyperref-linktarget` 手册 §1、`hyperref.sty`、`etoc.sty` 和 biblatex 3.23 更新记录。测试覆盖小目录后的标签归属、中文文献标题、书签和 Biber 输出。所有版本号均为本地验收环境记录。
