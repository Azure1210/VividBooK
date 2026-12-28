# VividBook 经典版式

第七版默认采用 `theme=classic`。视觉基准是仓库中的 [V6 参考书](pdf/VividBook-v6.pdf)。模板使用原有图稿、版面比例、色带、花饰、彩色标题签和代码窗口。正文为重新编写的双语使用手册，书稿篇幅及具体换行会随内容、字体和引擎变化。

## 页面实样

对照图左列为原版，右列为[第七版中文手册](pdf/VividBook-zh.pdf)。当前手册和对照图由 XeLaTeX 使用 Fandol 中文字体生成。在安装了饮水字体及对应 CTeX 配置的环境中，可用 `cjk-font=fandol` 复现此处的中文选字。下表按 PDF 物理页定位。

| 对照图 | 原版 | 第七版 |
|---|---|---|
| [封面、总目录、分部页](comparison/navigation.png) | 1、4、5 | 1、4、5 |
| [章首题辞、定理、星角花框](comparison/teaching.png) | 6、9、26 | 6、13、15 |
| [源码、附录、参考文献](comparison/reference.png) | 28、31、32 | 16、19、21 |

另有[分页试样](comparison/pagination.png)，可检查定理首段、续页、末段、嵌套框和跨页行号。

## 构图与图稿

| 位置 | 原有素材和版式 |
|---|---|
| 封面 | [cover4.pdf](../assets/figures/cover4.pdf) 通栏，保留 5∶4 比例。淡色带约占纸高 4.3%。下方依次为书名、副标题、署名与 [Logo](../assets/figures/logo-blue.pdf)、题辞。过长时先折行再等比缩放 |
| 前言与致谢 | 紫色双线、点边框与重叠方块。致谢页使用[静态首帧](../assets/frames/out-00.pdf)、[兔子分隔线](../assets/figures/2333.png)及原版联系和支持图像。作者资料仅写在示例中 |
| 总目录 | [q2.pdf](../assets/figures/q2.pdf) 通栏，左侧悬浮目录标题。分部色带将橙色部号和蓝色部名分列，正文使用黑色点引线与右对齐页码 |
| 分部 | [cov18.pdf](../assets/figures/cov18.pdf) 以纸张为裁切框。居中分部名配左右卷草与下方花线，半透明目录列出本部各章和各节 |
| 章与附录 | [1210.pdf](../assets/figures/1210.pdf) 与 [sd6.pdf](../assets/figures/sd6.pdf) 等 2∶1 图稿从纸张顶边铺到两侧。半透明标题条使用圆角与浅蓝边线。章首可接双红心题辞、右对齐出处、花线或局部目录 |
| 正文 | A4 单面，左右各 20 mm。页眉的纸飞机、天蓝文字与橙色细线区分章名和节名。页码居中，两侧配双菱形，页脚外端为红蓝链环。双面补白页无文字和装饰 |
| 教学 | 薄荷绿定义、珊瑚红定理、橙色引理、粉色推论及末端花色。例题左上角签与右下色块相呼应，练习与框内解答用虚线分隔 |
| 装饰 | 双线点边框、折角飘带、四角星与菱形、[可选水印](../assets/figures/keli.png)，短标题另有双星、方块和横线 |
| 代码 | 三色控制点、浅灰与炭灰两种窗口。终端使用本地化菜单。演示框用灰底、深色圆角轮廓和虚线分隔上下两区 |

## 配色与字体

[设计模块](../template/vividbook-design.sty)定义了 15 个基础角色和一组供装饰使用的颜色。颜色可在选好主题后用 `\colorlet` 或 `\definecolor` 覆盖。

| 角色 | Classic | 主要位置 |
|---|---|---|
| primary / secondary / accent | #009FE5 / #009F97 / #F46966 | 主色、例题、定理 |
| background / surface | #FFFFFF / #FAFAFA | 纸面与浅底 |
| text / muted / border | #111111 / #626262 / #92DAF3 | 正文、署名、标题条边线 |
| success / warning / danger / information | #00875E / #C56400 / #E33D4E / #0073BA | 四类提示 |
| night / light / signal | #2C3133 / #FAFAFA / #FFAD44 | 终端、反白字与代码关键字 |
| VividSky / VividLink / VividMint | #00AEF7 / #CC0863 / #65EEDE | 原版天蓝装饰、链接、定义签 |
| VividPink / VividGold / VividIndigo / VividPlum | #E52991 / #FF8618 / #3135DD / #632779 | 推论、引理、练习、装饰框 |
| VividJacketBand / VividHeart | #F5FAF6 / #F01423 | 封面色带与题辞 |

Classic 使用 10 pt 书籍字号，中文示例搭配饮水宋体、黑体、楷体与 TeX Gyre Termes。英文字族默认为 Libertinus Serif。原版 Windows 专有字族没有随模板分发。数学采用独立 OpenType 数学字体，代码优先使用 Cascadia Code。其余六套主题采用 11 pt 版式与较深的标题色，分别为 Azure、Emerald、Violet、Amber、Monochrome、Minimal。黑白印刷可在类选项中选 `theme=monochrome`，外部图稿仍保留自身颜色。

## 盒子主题

配色 `theme` 给出颜色，`box-theme` 决定标题位置、边线、图标和默认加框范围。只想改变教学环境的外观时，选一套盒子主题即可，书的封面、章首图、字号、页眉和代码窗口沿用原有设置。例见[同一节数列课的试样](../tests/boxthemes.tex)，完整的角色、环境和颜色见 [API 对照表](api.md#盒子主题与角色覆盖)。

| 盒子主题 | 视觉特点 |
|---|---|
| `classic` 经典彩签 | 核心陈述以多色标题签和末端花色区分，例题用角签，批注用侧线，装饰框用双线点边 |
| `modern` 现代卡片 | 核心陈述用色带，定义用浅底，例题和练习用轮廓线，短批注随正文排印 |
| `textbook` 教辅讲义 | 定理飘带伸出左边框，定义签省去花色，例题带角标，练习内的解答用虚线分隔 |
| `ornate` 典雅花饰 | 陈述和定义用双线点边与标题签，例题用飘带，长批注标题居中，装饰框用四角星花 |
| `minimal` 学术极简 | 用上下线区分段落，短批注无框，默认隐藏图标 |

`box-theme=auto` 跟随当前配色。`classic` 和 `minimal` 取同名盒子主题，另五套配色取 `modern`。例如 `theme=azure,box-theme=classic` 使用 Azure 的深色角色绘制彩签，红心、梅花和黑桃取自数学字体。经典页式需要的 FontAwesome 和 pgfornament 仍由加载时的 `theme=classic` 单独引入。

[设计模块](../template/vividbook-design.sty)在每个环境开始时解析预设。先取角色和环境的基础值，再应用盒子主题，接着读取 `box-style` 的角色覆盖，最后解析本条的局部选项。切换主题会保留角色覆盖，设为 `auto` 即可清除单个角色的覆盖。上述设置随 TeX 分组恢复。`boxes=false` 保留文字路径，停用框饰。

实底标题签根据最终填充色的 sRGB 相对亮度选择正文色或纸面色，包括 `color` 指定的混色。经典配色搭配经典彩签时，原版薄荷绿和橙色签保留深色字，珊瑚红和天蓝签保留反白字。切到教辅讲义后，经典配色的亮蓝飘带和青绿定义签改用深色字。浅底上的练习编号会混入正文色加深，边线保留原色。

## 组件边界

- [ctexbook](https://ctan.org/pkg/ctex) 负责原生的章、节、分部、附录、语言及目录写入。[etoc](https://ctan.org/pkg/etoc) 统一读取总目录和局部目录。图表延用各自清单。评估 [KOMA-Script 的 tocbasic](https://ctan.org/pkg/tocbasic) 后保留单一标题和目录控制路径。
- [经典版式模块](../template/vividbook-classic.sty) 用 CTeX 格式接口、一次性页面钩子和 pgfornament 绘制插画与题名。横幅在标题建立时捕获，避免提前设置下一幅图时替换掉当前页插画。
- [彩框模块](../template/vividbook-boxes.sty) 通过 tcolorbox 公开样式管理背景、标题、边线和分段。XeLaTeX 下使用公开的前后钩子，将段落收进局部竖盒再拆回竖直列表，保留可分页位置。TikZ 装饰仅承担绘图。
- [教学模块](../template/vividbook-theorems.sty) 用 amsthm 生成实际标题、计数器和锚点。标题随正文首段只排一次。`ribbon` 将三角折角画在标题签左下方，`floral` 将标题签放在双线内侧，`stars` 和 `ornamental` 将标题居中。这些陈述不传递 tcolorbox 的 `title`，分页绘图也不执行计数和标签。提示框的飘带可直接使用 tcolorbox 的附着标题。跨页彩签只在末段绘制花色，星角框只为首尾露出的边绘制角花。
- [源码模块](../template/vividbook-code.sty) 使用 fvextra 逐字抄录、折行和选行高亮。只有 `latexdemo` 执行缓冲区中的 LaTeX。具体参数见 [API](api.md)。
