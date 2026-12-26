%% VividBook — Chinese and English book class
%% Copyright 2023-2024 vavidbook (sx12101184@qq.com)
%% Maintained under the LaTeX Project Public License. See License.
\NeedsTeXFormat{LaTeX2e}[2022-11-01]
\ProvidesClass{vividbook}[2026/12/26 v6.1 VividBook]
\RequirePackage{iftex}
\RequireTUTeX

\RequirePackage{kvoptions}
\RequirePackage{etoolbox}
\SetupKeyvalOptions{family=VIVID, prefix=VIVID@, setkeys=\kvsetkeys}
\newcommand{\ekv}[1]{\kvsetkeys{VIVID}{#1}}

% Class options
\DeclareStringOption[blue]{color}
\DeclareStringOption[en]{lang}
\DeclareStringOption[answer]{result}
\DeclareStringOption[fancy]{mode}
\DeclareStringOption[full]{render}
\DeclareStringOption[normal]{device}
\DeclareStringOption[cm]{math}
\DeclareStringOption[marginfalse]{marginpar}
\DeclareStringOption[onecol]{toc}
\DeclareStringOption{scheme}

% ----- backward compatibility
\DeclareVoidOption{green}{\ekv{color=green}}
\DeclareVoidOption{cyan}{\ekv{color=cyan}}
\DeclareVoidOption{blue}{\ekv{color=blue}}
\DeclareVoidOption{gray}{\ekv{color=gray}}
\DeclareVoidOption{black}{\ekv{color=black}}
\DeclareVoidOption{nocolor}{\ekv{color=none}}

\DeclareVoidOption{chinese}{\ekv{scheme=chinese}}

\DeclareStringOption[ctexfont]{chinesefont}
\DeclareVoidOption{ctexfont}{\ekv{chinesefont=ctexfont}}
\DeclareVoidOption{founder}{\ekv{chinesefont=founder}}
\DeclareVoidOption{nofont}{\ekv{chinesefont=nofont}}

\DeclareVoidOption{en}{\ekv{lang=en}}
\DeclareVoidOption{cn}{\ekv{lang=cn}}

\DeclareVoidOption{fancy}{\ekv{mode=fancy}}
\DeclareVoidOption{simple}{\ekv{mode=simple}}

\DeclareVoidOption{answer}{\ekv{result=answer}}
\DeclareVoidOption{noanswer}{\ekv{result=noanswer}}

\DeclareVoidOption{normal}{\ekv{device=normal}}
\DeclareVoidOption{pad}{\ekv{device=pad}}

\DeclareStringOption[numeric-comp]{citestyle}
\DeclareStringOption[numeric]{bibstyle}

\DeclareVoidOption{newtx}{\ekv{math=newtx}}
\DeclareVoidOption{mtpro2}{\ekv{math=mtpro2}}
\DeclareVoidOption{cm}{\ekv{math=cm}}

\DeclareVoidOption{margintrue}{\ekv{marginpar=margintrue}}
\DeclareVoidOption{marginfalse}{\ekv{marginpar=marginfalse}}

\DeclareVoidOption{onecol}{\ekv{toc=onecol}}
\DeclareVoidOption{twocol}{\ekv{toc=twocol}}

\DeclareStringOption[chapter]{thmcnt}
\DeclareVoidOption{chapter}{\ekv{thmcnt=chapter}}
\DeclareVoidOption{section}{\ekv{thmcnt=section}}

\DeclareStringOption[listings]{cod}
\DeclareVoidOption{minted}{\ekv{cod=minted}}

\DeclareStringOption[biber]{bibend}
\DeclareVoidOption{biber}{\ekv{bibend=biber}}
\DeclareVoidOption{bibtex}{\ekv{bibend=bibtex}}

% Contact links
\newcommand\mailto[1]{\href{mailto:#1}{\nolinkurl{#1}}}

% ----- Title Style -----
\DeclareStringOption[hang]{titlestyle}[hang]
% ----- backward compatibility
\DeclareVoidOption{hang}{\ekv{titlestyle=hang}}
\DeclareVoidOption{display}{\ekv{titlestyle=display}}
% ----- Default Options -----
\DeclareDefaultOption{\PassOptionsToClass{\CurrentOption}{book}}

\ProcessKeyvalOptions*\relax
\ExplSyntaxOn
\cs_new_protected:Npn \__vivid_check_option:nn #1#2
  {
    \exp_args:Nnv \clist_if_in:nnF {#2} {VIVID@#1}
      { \ClassError{vividbook}{Invalid~#1=\use:c{VIVID@#1}}{Choose~one~of~#2.} }
  }
\__vivid_check_option:nn {lang} {cn,en}
\__vivid_check_option:nn {bibend} {biber,bibtex}
\__vivid_check_option:nn {marginpar} {margintrue,marginfalse}
\__vivid_check_option:nn {mode} {simple,fancy}
\__vivid_check_option:nn {render} {full,fast}
\__vivid_check_option:nn {color} {blue,cyan,green,gray,black,none}
\__vivid_check_option:nn {result} {answer,noanswer}
\__vivid_check_option:nn {cod} {listings,minted}
\__vivid_check_option:nn {device} {normal,pad}
\__vivid_check_option:nn {toc} {onecol,twocol}
\__vivid_check_option:nn {chinesefont} {ctexfont,founder,nofont}
\__vivid_check_option:nn {math} {cm,newtx,mtpro2}
\__vivid_check_option:nn {titlestyle} {hang,display}
\ExplSyntaxOff
\newif\ifVividFast
\ifdefstring{\VIVID@render}{fast}{\VividFasttrue}{}
\LoadClass[a4paper,oneside]{book}

\RequirePackage{setspace}

% lineno (loaded by fvextra) checks the original paragraph hooks.
\ifdefstring{\VIVID@cod}{minted}{\RequirePackage{fvextra}}{}
\RequirePackage{csquotes}

\RequirePackage[table]{xcolor}
\RequirePackage{hyperref}
\hypersetup{
  breaklinks,
  unicode,
  linktoc=all,
  bookmarksnumbered=true,
  bookmarksopen=true,
  pdfkeywords={VIVIDBook},
  colorlinks,
  linkcolor=pink,
  citecolor=winered,
  urlcolor=winered,
  plainpages=false,
  pdfstartview=FitH,
  pdfborder={0 0 0}
}
% Paper geometry
\RequirePackage{geometry}
\ifdefstring{\VIVID@device}{normal}{
  \geometry{
    a4paper,
    top=25.4mm, bottom=25.4mm,
    left=20mm, right=20mm,
    headheight=2.17cm,
    headsep=4mm,
    footskip=12mm
  }
  \ifdefstring{\VIVID@marginpar}{margintrue}{
    \geometry{
      marginparwidth=5cm, marginparsep=5mm,
      left=2cm,right=7cm}}{\relax}}{
    \relax}

\ifdefstring{\VIVID@device}{pad}{
\geometry{
  paperwidth=7.5in,
  paperheight=10in,
  margin=16mm,
  headheight=2.17cm,
  footskip=6mm
}}{\relax}

\RequirePackage{indentfirst}
% Font setup
\ifdefstring{\VIVID@math}{mtpro2}{
  \let\Bbbk\relax
  \RequirePackage[lite]{mtpro2}
}{\relax}

\setcounter{tocdepth}{1}
\renewcommand{\baselinestretch}{1.2}

\RequirePackage[no-math]{fontspec}
\defaultfontfeatures[FontAwesome]{Extension=.otf,
  BoldFont=FontAwesome,ItalicFont=FontAwesome,BoldItalicFont=FontAwesome}
% Preserve private-use icon code points in LuaTeX's ToUnicode map.
\ifLuaTeX
  \defaultfontfeatures+[FontAwesome]{Renderer=HarfBuzz}
\fi
\RequirePackage{fontawesome}
% File names work even if TeX Live fonts are not registered with the OS.
\setmainfont{TeXGyreTermesX}[Extension=.otf,
  UprightFont=*-Regular,BoldFont=*-Bold,
  ItalicFont=*-Italic,BoldItalicFont=*-BoldItalic]
\setsansfont{texgyreheros}[Extension=.otf,Scale=0.9,
  UprightFont=*-regular,BoldFont=*-bold,
  ItalicFont=*-italic,BoldItalicFont=*-bolditalic]
\IfFontExistsTF{cmuntt.otf}{
  \setmonofont{cmuntt.otf}[BoldFont=cmuntb.otf,ItalicFont=cmunit.otf,
    BoldItalicFont=cmuntx.otf]
}{\setmonofont{lmmono10-regular.otf}[BoldFont=lmmonolt10-bold.otf,ItalicFont=lmmono10-italic.otf,BoldItalicFont=lmmonolt10-boldoblique.otf]}

% The Kai and Fang faces have one physical weight. Map unsupported shapes
% explicitly, keeping the typefaces used by ctex for the original design.
\defaultfontfeatures+[YinshuiWenKai-Regular.ttf]{BoldFont=YinshuiWenKai-Regular.ttf}
\defaultfontfeatures+[YinshuiZhuqueFang-Regular.ttf]{
  BoldFont=YinshuiZhuqueFang-Regular.ttf,ItalicFont=YinshuiZhuqueFang-Regular.ttf,
  BoldItalicFont=YinshuiZhuqueFang-Regular.ttf}

\ifdefstring{\VIVID@lang}{cn}{
  \ifdefstring{\VIVID@chinesefont}{founder}{
    \@for\VIVID@face:=FZShuSong-Z01,FZHei-B01,FZKai-Z03,FZFangSong-Z02\do{%
      \ifdefstring{\VIVID@chinesefont}{founder}{%
        \IfFontExistsTF{\VIVID@face}{}{%
          \ClassWarning{vividbook}{Missing \VIVID@face. Using the ctex font set}%
          \def\VIVID@chinesefont{ctexfont}}}{}}
  }{}
  \ifdefstring{\VIVID@chinesefont}{founder}{
    \RequirePackage[UTF8, scheme=plain, fontset=none]{ctex}
    \setCJKmainfont[BoldFont={FZHei-B01},ItalicFont={FZKai-Z03}]{FZShuSong-Z01}
    \setCJKsansfont[BoldFont={FZHei-B01}]{FZKai-Z03}
    \setCJKmonofont[BoldFont={FZHei-B01}]{FZFangSong-Z02}
    \setCJKfamilyfont{zhsong}{FZShuSong-Z01}
    \setCJKfamilyfont{zhhei}{FZHei-B01}
    \setCJKfamilyfont{zhkai}[BoldFont={FZHei-B01}]{FZKai-Z03}
    \setCJKfamilyfont{zhfs}[BoldFont={FZHei-B01}]{FZFangSong-Z02}
    \newcommand*{\songti}{\CJKfamily{zhsong}}
    \newcommand*{\heiti}{\CJKfamily{zhhei}}
    \newcommand*{\kaishu}{\CJKfamily{zhkai}}
    \newcommand*{\fangsong}{\CJKfamily{zhfs}}}{\relax}

  \ifdefstring{\VIVID@chinesefont}{nofont}{
    \RequirePackage[UTF8,scheme=plain,fontset=none]{ctex}
    \ifXeTeX\xeCJKsetup{AutoFakeBold=true}\fi
    }{\relax}

  \ifdefstring{\VIVID@chinesefont}{ctexfont}{
    \RequirePackage[UTF8,scheme=plain]{ctex}
    \ifXeTeX\xeCJKsetup{AutoFakeBold=true}\fi
    }{\relax}

  \AddToHook{begindocument/end}{
    \setlength\parindent{2\ccwd}}
}{\relax}

% Resolve user-supplied font switches at use time (including nofont).
\newcommand{\cbfseries}{\ifdefined\heiti\heiti\else\bfseries\fi}
\newcommand{\citshape}{\ifdefined\kaishu\kaishu\else\itshape\fi}
\newcommand{\cnormal}{\ifdefined\kaishu\kaishu\else\normalfont\fi}
\newcommand{\cfs}{\ifdefined\fangsong\fangsong\else\normalfont\fi}

% newtxmath reads the legacy text families when declaring math alphabets.
% Restore all TU defaults before any user text is typeset.
\RequirePackage{anyfontsize}
\ifdefstring{\VIVID@math}{newtx}{
  \let\VIVID@oldencodingdefault\encodingdefault
  \let\VIVID@oldrmdefault\rmdefault
  \let\VIVID@oldsfdefault\sfdefault
  \let\VIVID@oldttdefault\ttdefault
  \def\encodingdefault{T1}
  \renewcommand{\rmdefault}{ntxtlf}
  \renewcommand{\sfdefault}{qhv}
  \renewcommand{\ttdefault}{ntxtt}
  \RequirePackage{newtxmath}
  \let\encodingdefault\VIVID@oldencodingdefault
  \let\rmdefault\VIVID@oldrmdefault
  \let\sfdefault\VIVID@oldsfdefault
  \let\ttdefault\VIVID@oldttdefault
  \let\Bbbk\relax
  \RequirePackage{esint}

  \DeclareSymbolFont{CMlargesymbols}{OMX}{cmex}{m}{n}
  \let\sumop\relax\let\prodop\relax
  \DeclareMathSymbol{\sumop}{\mathop}{CMlargesymbols}{"50}
  \DeclareMathSymbol{\prodop}{\mathop}{CMlargesymbols}{"51}
}{\relax}

% ----- Handle Colors -----
%% 章节以及页脚图形

\definecolor{deepBlue}{RGB}{61,124,222}
\definecolor{lightergray}{gray}{0.99}
\definecolor{azures1}{RGB}{250, 252, 254}
\definecolor{azures2}{RGB}{41, 119, 196}
\definecolor{Beige}{RGB}{245,245,220}
\definecolor{Rhodamine}{RGB}{239,84,159}
\definecolor{Magenta}{RGB}{236,0,141}
\definecolor{RubineRed}{RGB}{236,2,126}
\definecolor{DarkCyan}{RGB}{0, 140, 140}
\definecolor{RedViolet}{RGB}{160,34,108}
\definecolor{finegray}{RGB}{248,248,245}
\definecolor{magenta5}{RGB}{199, 42, 199}
\definecolor{Emerald}{RGB}{0, 169, 159}
\definecolor{DeepPink}{RGB}{255, 20, 147}

\ifdefstring{\VIVID@color}{green}{
  \definecolor{structurecolor}{RGB}{0, 174, 247}%
  \definecolor{main}{RGB}{101, 238, 222}%
  \definecolor{second}{RGB}{230,90,7}%
  \definecolor{third}{RGB}{0,160,152}%
}{\relax}
\ifdefstring{\VIVID@color}{cyan}{
  \definecolor{structurecolor}{RGB}{0, 174, 247}%
  \definecolor{main}{RGB}{101, 238, 222}%
  \definecolor{second}{RGB}{175,153,8}%
  \definecolor{third}{RGB}{244,105,102}%
}{\relax}
\ifdefstring{\VIVID@color}{blue}{
  \definecolor{structurecolor}{RGB}{0,174,247}
  \definecolor{main}{RGB}{101, 238, 222}%
  \definecolor{second}{RGB}{244, 105, 102}%
  \definecolor{third}{RGB}{0,174,247}%
}{\relax}
\ifdefstring{\VIVID@color}{gray}{
  \definecolor{structurecolor}{RGB}{150,150,150}
  \definecolor{main}{RGB}{150,150,150}%
  \definecolor{second}{RGB}{150,150,150}%
  \definecolor{third}{RGB}{150,150,150}%
}{\relax}
\ifdefstring{\VIVID@color}{none}{\def\VIVID@color{black}}{}
\ifdefstring{\VIVID@color}{black}{
  \definecolor{structurecolor}{RGB}{0,0,0}
  \definecolor{main}{RGB}{0,0,0}%
  \definecolor{second}{RGB}{0,0,0}%
  \definecolor{third}{RGB}{0,0,0}%
}{\relax}

%green color
\definecolor{structure1}{RGB}{0,120,2}%
\definecolor{main1}{RGB}{0,120,2}%
\definecolor{second1}{RGB}{230,90,7}%
\definecolor{third1}{RGB}{0,160,152}%
%cyan color
\definecolor{structure2}{RGB}{31,186,190}%
\definecolor{main2}{RGB}{59,180,5}%
\definecolor{second2}{RGB}{175,153,8}%
\definecolor{third2}{RGB}{244,105,102}%
%blue color
\definecolor{structure3}{RGB}{60,113,183}
\definecolor{main3}{RGB}{0,166,82}%
\definecolor{second3}{RGB}{255,134,24}%
\definecolor{third3}{RGB}{0,174,247}%
% gray color
\definecolor{structure4}{RGB}{150,150,150}
\definecolor{main4}{RGB}{150,150,150}%
\definecolor{second4}{RGB}{150,150,150}%
\definecolor{third4}{RGB}{150,150,150}%
% black color
\definecolor{structure5}{RGB}{0,0,0}
\definecolor{main5}{RGB}{0,0,0}%
\definecolor{second5}{RGB}{0,0,0}%
\definecolor{third5}{RGB}{0,0,0}%

% Link colours
\definecolor{winered}{RGB}{212, 51, 131}
\definecolor{bule}{RGB}{18,29,57}
\colorlet{coverlinecolor}{second}

% ----- Title Style -----
\ifdefstring{\VIVID@titlestyle}{hang}{\def\VIVID@style{hang}}{\relax}
\ifdefstring{\VIVID@titlestyle}{display}{\def\VIVID@style{display}}{\relax}

% reference:

\let\email\mailto

\global\let\@title\@empty
\global\let\@author\@empty
\global\let\@date\@empty
\newcommand{\subtitle}[1]{\gdef\@subtitle{#1}}
\newcommand{\institute}[1]{\gdef\@institute{#1}}
\newcommand{\version}[1]{\gdef\@version{#1}}
\newcommand{\extrainfo}[1]{\gdef\@extrainfo{#1}}

\newcommand{\logo}[1]{\gdef\@logo{#1}}
\newcommand{\cover}[1]{\gdef\@cover{#1}}

\newcommand{\question}[1]{{\par\citshape #1}\\[0.2ex]}

% list/itemize/enumerate setting
\RequirePackage[shortlabels,inline]{enumitem}
\setlist{nolistsep}

\RequirePackage[labelfont={bf,color=structurecolor}]{caption}
\captionsetup[table]{skip=3pt}
\captionsetup[figure]{skip=3pt}

\RequirePackage[flushmargin,stable]{footmisc}
\AtBeginDocument{
  \setlength{\abovedisplayskip}{3pt}
  \setlength{\belowdisplayskip}{3pt}
  \setlength{\footnotesep}{12pt}
}

\RequirePackage{graphicx}
\RequirePackage{amsmath,mathrsfs,amsfonts,amssymb}
\RequirePackage{booktabs}
\RequirePackage{multicol,multirow}

\RequirePackage[normalem]{ulem}
\RequirePackage{makecell,lipsum,hologo}

% Headings and bibliography
\RequirePackage[center,pagestyles]{titlesec}
\RequirePackage[title,titletoc,header]{appendix}

\RequirePackage[
  backend=\VIVID@bibend,
  citestyle=\VIVID@citestyle,
  bibstyle=\VIVID@bibstyle]{biblatex}

% Shared strings. Language controls the interface, not the user's text.
\ifdefstring{\VIVID@lang}{cn}
  {\let\VIVID@text\@firstoftwo}
  {\let\VIVID@text\@secondoftwo}
\VIVID@text{
  \renewcommand{\baselinestretch}{1.3}
  \renewcommand{\contentsname}{目录}
  \renewcommand{\figurename}{图}
  \renewcommand{\tablename}{表}
  \renewcommand{\partname}{}
  \renewcommand{\thepart}{第\zhnumber{\arabic{part}}部分}
  \renewcommand{\listfigurename}{插图目录}
  \renewcommand{\listtablename}{表格目录}
  \renewcommand{\bibname}{参考文献}
  \ifLuaTeX
    % Latin abbreviations do not require a Chinese small-caps family.
    \renewcommand*{\mkbibacro}[1]{\textnormal{\MakeUppercase{#1}}}
  \fi
  \DefineBibliographyStrings{english}{bibliography={参考文献},references={参考文献}}
  \renewcommand{\appendixname}{附录}
  \renewcommand{\appendixtocname}{附录}
  \renewcommand{\indexname}{索\hspace{2em}引}
}{\setlength\parindent{2em}}
\newcommand\figref[1]{\textbf{\figurename}~\ref{#1}}
\newcommand\tabref[1]{\textbf{\tablename}~\ref{#1}}
\newcommand{\VIVID@field}[2]{\VIVID@text{{\citshape #1}：}{\textbf{#2: }}}
\newcommand{\authorname}{\VIVID@field{作者}{Author}}
\newcommand{\institutename}{\VIVID@field{组织}{Institute}}
\newcommand{\datename}{\VIVID@field{时间}{Date}}
\newcommand{\versionname}{\VIVID@field{版本}{Version}}
\newcommand\bioinfo[2]{\gdef\@bioinfo{\VIVID@field{#1}{#1}#2}}
\newcommand{\beforechap}{\VIVID@text{第}{Chapter}}
\newcommand{\afterchap}{\VIVID@text{章}{}}
\newcommand{\ebibname}{\VIVID@text{参考文献}{Bibliography}}
\newcommand{\updatename}{\VIVID@text{更新：}{Updates:}}
\newcommand{\historyname}{\VIVID@text{版本更新历史}{Version History}}
\newcommand{\notename}{\VIVID@text{笔记}{Note}}
\providecommand{\proofname}{}
\renewcommand{\proofname}{\VIVID@text{证明}{Proof}}
\newcommand{\definitionname}{\VIVID@text{定义}{Definition}}
\newcommand{\theoremname}{\VIVID@text{定理}{Theorem}}
\newcommand{\axiomname}{\VIVID@text{公理}{Axiom}}
\newcommand{\postulatename}{\VIVID@text{公设}{Postulate}}
\newcommand{\lemmaname}{\VIVID@text{引理}{Lemma}}
\newcommand{\propositionname}{\VIVID@text{命题}{Proposition}}
\newcommand{\corollaryname}{\VIVID@text{推论}{Corollary}}
\newcommand{\examplename}{\VIVID@text{例题}{Example}}
\newcommand{\instancename}{\VIVID@text{示例}{Instance}}
\newcommand{\problemname}{\VIVID@text{问题}{Problem}}
\newcommand{\exercisename}{\VIVID@text{练习}{Exercise}}
\newcommand{\remarkname}{\VIVID@text{注}{Remark}}
\newcommand{\assumptionname}{\VIVID@text{假设}{Assumption}}
\newcommand{\conclusionname}{\VIVID@text{结论}{Conclusion}}
\newcommand{\solutionname}{\VIVID@text{解}{Solution}}
\newcommand{\propertyname}{\VIVID@text{性质}{Property}}
\newcommand{\introductionname}{\VIVID@text{内容提要}{Introduction}}
\newcommand{\introductionsname}{\VIVID@text{内容概述}{Overview}}
\newcommand{\VIVID@page}{\VIVID@text{第~\textcolor{black}{\thepage}~页}{Page~\textcolor{black}{\thepage}}}

\graphicspath{{./figure/}{./figures/}{./image/}{./images/}{./graphics/}{./graphic/}{./pictures/}{./picture/}}

\RequirePackage{tikz}
\usetikzlibrary{backgrounds,calc,shadows,positioning,fit}
\newcommand*\circled[1]{\tikz[baseline=(char.base)]{
            \node[shape=circle,draw,inner sep=1pt] (char) {#1};}}
%  https://tex.stackexchange.com/questions/7032/good-way-to-make-textcircled-numbers

\newcommand*{\eitemi}{\tikz \draw [baseline, ball color=structurecolor,draw=none] circle (2pt);}
\newcommand*{\eitemii}{\tikz \draw [baseline, fill=structurecolor,draw=none,circular drop shadow] circle (2pt);}
\newsavebox{\VIVID@bullet}
\AtBeginDocument{%
  \sbox{\VIVID@bullet}{\tikz\draw[baseline,fill=structurecolor,draw=none] circle (2pt);}}
\newcommand*{\eitemiii}{\usebox{\VIVID@bullet}}
\setlist[enumerate,1]{label=\color{structurecolor}\arabic*.}
\setlist[enumerate,2]{label=\color{structurecolor}(\alph*).}
\setlist[enumerate,3]{label=\color{structurecolor}\Roman*.}
\setlist[enumerate,4]{label=\color{structurecolor}\Alph*.}
\setlist[itemize,1]{label={\eitemiii}}
\setlist[itemize,2]{label={\eitemii}}
\setlist[itemize,3]{label={\eitemiii}}

% Keep numeric chapter labels in .toc. Format them at display time so
% nameref, hyperref and the book class keep their own numbering machinery.
\newcommand{\VIVID@chapterformat}[1]{\VIVID@text{第 #1{} 章}{Chapter~#1}}
\ifdefstring{\VIVID@lang}{cn}{%
  \ifdefstring{\VIVID@scheme}{chinese}
    {\renewcommand{\VIVID@chapterformat}[1]{第\zhnumber{#1}章}}{}%
}{}
\let\VIVID@tocformat\VIVID@chapterformat
\newcommand{\VIVID@appendixformat}[1]{\appendixname~#1}
\newcommand{\xchaptertitle}{\VIVID@chapterformat{\thechapter}}
\AddToHook{cmd/appendix/after}{%
  \let\VIVID@chapterformat\VIVID@appendixformat
  \addtocontents{toc}{\protect\let\protect\VIVID@tocformat\protect\VIVID@appendixformat}}

\setcounter{secnumdepth}{5}
\titleformat{\chapter}[\VIVID@style]{\bfseries}{
  \filcenter\LARGE\enspace\bfseries{\color{structurecolor} \xchaptertitle\;}}{1pt}{
  \LARGE\bfseries\color{structurecolor}\filcenter}[]
\titleformat{\section}[hang]{\bfseries}{
  \Large\bfseries{\color{structurecolor}\faGg ~\thesection}\enspace}{1pt}{%
  \color{structurecolor}\Large\bfseries\filright}
\titleformat{\subsection}[hang]{\bfseries}{
  \large\bfseries\color{structurecolor}\thesubsection\enspace}{1pt}{%
  \color{structurecolor}\large\bfseries\filright}
\titleformat{\subsubsection}[hang]{\bfseries}{
  \large\bfseries\color{structurecolor}\thesubsubsection\enspace}{1pt}{%
  \color{structurecolor}\large\bfseries\filright}

\titlespacing{\chapter}{0pt}{-20pt}{1.3\baselineskip}

\RequirePackage{pifont,manfnt,bbding}
\RequirePackage{tcolorbox}
\tcbuselibrary{skins,breakable,hooks,theorems,listings}
\newif\ifVIVID@check@xecjk
\IfPackageLoadedTF{xeCJK}{
  \IfPackageAtLeastTF{xeCJK}{2026/12/17}{}{\VIVID@check@xecjktrue}
}{}
\ifVIVID@check@xecjk
% With xeCJK 3.11.0, the breakable vbox closes before its paragraph
% callback runs. A paragraph inside that box must not escape into the
% surrounding paragraph. Keep the callback for all nested text groups.
\ExplSyntaxOn
\cs_if_exist:NT \__xeCJK_boundary_par_carry:
  {
    \cs_new_eq:NN \__vivid_carry_par: \__xeCJK_boundary_par_carry:
    \AddToHook {env/tcb@savebox/before} [vividbook]
      {
        \cs_if_eq:NNT \tcb@savebox \tcb@vbox
          {
            \cs_set_protected:Npe \__xeCJK_boundary_par_carry:
              {
                \exp_not:N \int_compare:nNnT
                  { \exp_not:N \tex_currentgrouplevel:D } >
                  { \int_use:N \tex_currentgrouplevel:D }
                  { \exp_not:N \__vivid_carry_par: }
              }
          }
      }
  }
\ExplSyntaxOff
\fi

\ifVividFast
  \tcbset{vivid shadow/.style={no shadow},vivid detail/.style={no underlay,no shadow}}
\else
  \tcbset{vivid shadow/.style={drop fuzzy shadow={#1}},vivid shadow/.default={black!50!white},
    vivid detail/.style={}}
\fi
\tcbset{VIVID definition title/.style={}}
\ifdefstring{\VIVID@color}{black}{%
  \tcbset{VIVID definition title/.style={coltitle=white}}}{}
\definecolor{axiomcolor}{RGB}{255, 134, 24}%
\ifdefstring{\VIVID@mode}{fancy}{
  \tcbset{
    common/.style={
      fontupper=\citshape,
      lower separated=false,
      coltitle=black,
      colback=gray!5,
      boxrule=0.5pt,
      fonttitle=\bfseries,
      enhanced,
      breakable,
      top=8pt,
      before skip=8pt,
      attach boxed title to top left={
        yshift=-0.11in,
        xshift=0.15in},
      boxed title style={
        boxrule=0pt,
        colframe=white,
        arc=0pt,
        outer arc=0pt},
      separator sign={.},},
    % Frame, fill, title background, suit colour and suit.
    vivid theorem/.style n args={5}{
      common,coltitle=white,colframe=#1,colback=#2,colbacktitle=#3,
      overlay unbroken and last={
        \node[anchor=south east,outer sep=0pt] at (frame.south east)
          {\textcolor{#4}{$#5$}};}},
    defstyle/.style={vivid theorem={main}{main!5}{main}{main}{\clubsuit},
      coltitle=black,VIVID definition title},
    thmstyle/.style={vivid theorem={second}{second!5}{second}{second}{\heartsuit}},
    axiostyle/.style={vivid theorem={cyan}{cyan!5}{cyan}{pink}{\spadesuit}},
    prostyle/.style={vivid theorem={violet}{violet!5}{violet!80}{violet}{\spadesuit}},
    propostyle/.style={vivid theorem={blue}{blue!5}{blue!80}{blue}{\spadesuit}},
    corostyle/.style={vivid theorem={magenta!60}{magenta!5}{magenta!80}{magenta}{\spadesuit}},
    lemostyle/.style={vivid theorem={orange}{orange!5}{orange!70}{orange}{\spadesuit}}
  }
}{}

% Preserve the optional brace groups accepted by older releases.
% Accept [Title]\label{full-key} as well as {Title}{short-key}.
\newcommand{\VIVID@group}[1]{\@ifnextchar\bgroup{#1}{#1{}}}
\newcommand{\VIVID@titleargs}[1]{%
  \@ifnextchar[{\VIVID@brackets{#1}}{\VIVID@group{#1}}}
\def\VIVID@brackets#1[#2]{#1{#2}}
\newcommand{\VIVID@shortlabel}[2]{\ifblank{#2}{}{\label{#1:#2}}\ignorespaces}
\newcommand{\VIVID@boxheading}[3]{%
  \csname #1name\endcsname#2\ifblank{#3}{}{\space(#3)}}
\newcommand{\VIVID@boxed}[4]{%
  \def\tcbcounter{tcb@cnt@#1}%
  \def\thetcbcounter{\csname the\tcbcounter\endcsname}%
  \refstepcounter{\tcbcounter}%
  \tcolorbox[#3,title={\VIVID@boxheading{#1}{~\thetcbcounter}{#4}}]%
  \VIVID@group{\VIVID@shortlabel{#2}}}
\newcommand{\VIVID@unnumbered}[3]{%
  \tcolorbox[#2,title={\VIVID@boxheading{#1}{}{#3}}]%
  \phantomsection\def\@currentlabel{}\ignorespaces}

\ifdefstring{\VIVID@mode}{simple}{
  \let\openbox\relax
  \RequirePackage{amsthm}
  \let\proof\relax \let\endproof\relax
  \newcommand{\VIVID@plainstyle}[2]{%
    \newtheoremstyle{#1}{3pt}{3pt}{\citshape}{0pt}{\bfseries\color{#2}}{}{.5em}%
      {\thmname{##1} \thmnumber{##2} \thmnote{(##3)}}}
  \VIVID@plainstyle{defstyle}{main}
  \VIVID@plainstyle{thmstyle}{second}
  \VIVID@plainstyle{axiostyle}{third}
  \VIVID@plainstyle{prostyle}{third}
  \VIVID@plainstyle{corostyle}{second}
  \VIVID@plainstyle{lemostyle}{second}
  \VIVID@plainstyle{propostyle}{third}
  \newcommand{\VIVID@plain}[3]{%
    \csname VIVID@plain@#1\endcsname[#3]%
    \VIVID@group{\VIVID@shortlabel{#2}}}
  \newcommand{\VIVID@newtheorem}[3]{%
    \theoremstyle{#3}%
    \newtheorem{#1}{\csname #1name\endcsname}[\VIVID@thmcnt]%
    \newtheorem*{#1*}{\csname #1name\endcsname}%
    \csletcs{VIVID@plain@#1}{#1}%
    \csletcs{VIVID@plain@#1*}{#1*}%
    \csdef{#1}{\VIVID@titleargs{\VIVID@plain{#1}{#2}}}%
    \csdef{#1*}{\VIVID@titleargs{\VIVID@plain{#1*}{#2}}}}
}{
  \newcommand{\VIVID@newtheorem}[3]{%
    \newcounter{tcb@cnt@#1}%
    \counterwithin{tcb@cnt@#1}{\VIVID@thmcnt}%
    \newenvironment{#1}{\VIVID@titleargs{\VIVID@boxed{#1}{#2}{#3}}}{\endtcolorbox}%
    \newenvironment{#1*}{\VIVID@titleargs{\VIVID@unnumbered{#1}{#3}}}{\endtcolorbox}}
}
\VIVID@newtheorem{definition}{def}{defstyle}
\VIVID@newtheorem{theorem}{thm}{thmstyle}
\VIVID@newtheorem{postulate}{pos}{prostyle}
\VIVID@newtheorem{axiom}{axi}{axiostyle}
\VIVID@newtheorem{corollary}{cor}{corostyle}
\VIVID@newtheorem{lemma}{lem}{lemostyle}
\VIVID@newtheorem{proposition}{pro}{propostyle}

\newcommand{\VIVIDnewtheorem}[3]{%
  \csdef{#1name}{#2}%
  \VIVID@group{\VIVID@customtheorem{#1}{#3}}}
\newcommand{\VIVID@customtheorem}[3]{%
  \ifblank{#3}{\VIVID@newtheorem{#1}{#1}{#2}}%
              {\VIVID@newtheorem{#1}{#3}{#2}}}

%% Exercise with counter
\newcounter{exer}[chapter]
\setcounter{exer}{0}
\renewcommand{\theexer}{\thechapter.\arabic{exer}}
\newenvironment{exercise}[1][]{
  \refstepcounter{exer}
  \par\noindent\makebox[-3pt][r]{
    \scriptsize\color{red!90}\HandPencilLeft\quad}
    \textbf{\color{main}{\exercisename} \theexer #1 }\rmfamily}{
    \par\ignorespacesafterend}

%% Problem with counter
\newcounter{prob}[chapter]
\setcounter{prob}{0}
\renewcommand{\theprob}{\thechapter.\arabic{prob}}
\newenvironment{problem}[1][]{
  \refstepcounter{prob}
  \par\noindent\textbf{\color{main}{\problemname} \theprob #1 }\rmfamily}{
  \par\ignorespacesafterend}

\newenvironment{note}{
  \par\noindent\makebox[-3pt][r]{
    \scriptsize\color{red!90}\textdbend\quad}
    \textbf{\color{second}\notename} \citshape}{\par}

\newenvironment{proof}{
  \par\noindent\textbf{\color{second}\proofname\;}
  \color{black!90}\cfs}{

  \par}

\newenvironment{solution}{\par\noindent\textbf{\color{main}\solutionname} \citshape}{\par}
\newenvironment{remark}{\noindent\textbf{\color{second}\remarkname}}{\par}
\newenvironment{custom}[1]{\par\noindent\textbf{\color{third} #1} \citshape}{\par}

\tcbset{
  introductionsty/.style={
    enhanced,
    breakable,
    colback=structurecolor!10,
    colframe=structurecolor,
    fonttitle=\bfseries,
    colbacktitle=structurecolor,
    fontupper=\citshape,
    attach boxed title to top center={yshift=-3mm,yshifttext=-1mm},
    boxrule=0pt,
    toprule=0.5pt,
    bottomrule=0.5pt,
    top=8pt,
    before skip=8pt,
    sharp corners
  },
}

\newenvironment{introduction}[1][\introductionname]{
  \begin{tcolorbox}[introductionsty,title={#1}]
    \begin{multicols}{2}
      \begin{itemize}[label=\textcolor{structurecolor}{\upshape\scriptsize\SquareShadowBottomRight}]}{
      \end{itemize}
    \end{multicols}
  \end{tcolorbox}}

\tcbset{
    alphasty/.style={
        enhanced,
        breakable,
        colback=azures1,
        colframe=azures2,
        boxrule=0pt,
        top=8pt,
        before skip=12pt,
        sharp corners,
        arc=0mm,
        drop lifted shadow={color=black!20!white,opacity=.3,shadow xshift=0.1cm},%盒子阴影
        overlay = {%
            %标题盒子
            \node[rectangle, %opacity=.3,
            text=white, drop shadow={opacity=.3, shadow xshift=0.1cm},rounded corners=2pt,
            inner sep=1.5mm,fill=azures2,
            anchor=west,
            font=\bfseries] at ([xshift=.45\textwidth,yshift=.5mm]frame.north west)%
            {\bfseries \VIVID@overviewtitle};
        },
    }
}
%%--------------------------------------------------%%
\newenvironment{introductions}[1][\introductionsname]{\smallskip
    \def\VIVID@overviewtitle{#1}\begin{tcolorbox}[alphasty]
        \begin{multicols}{2}
            \begin{itemize}[label=\textcolor{structurecolor}{\upshape\scriptsize\SquareShadowBottomRight}]}{
            \end{itemize}
        \end{multicols}
    \end{tcolorbox}\smallskip}

\RequirePackage{adforn}

\newenvironment{problemset}[1][\xchaptertitle~\exercisename]{
  \vspace*{10pt}
  \begin{center}
    \phantomsection\addcontentsline{toc}{section}{\texorpdfstring{\xchaptertitle~\exercisename}{\exercisename}}

    \markright{#1}
    \textcolor{structurecolor}{\Large\bfseries\adftripleflourishleft~#1~\adftripleflourishright}
  \end{center}
  \begin{enumerate}}{
  \end{enumerate}}

\newenvironment{inline}{}{}
\def\relsec{\endgroup start}
\def\endrelsec{end\begingroup\def \@currenvir {relsec}}

\ifdefstring{\VIVID@result}{noanswer}{
  \RenewDocumentEnvironment{solution}{+b}{}{}
  \RenewDocumentEnvironment{proof}{+b}{}{}
  \RenewDocumentEnvironment{inline}{+b}{}{}
}{}

%页眉页脚

\RequirePackage{fancyhdr}
\fancyhf{}

\fancyfoot[c]{\color{structurecolor} \faGg \VIVID@page \faGg}

\if@twoside
\fancyhead[EL]{\color{structurecolor}{\faPaperPlaneO}\cnormal\leftmark}
\fancyhead[ER]{\color{structurecolor}\cnormal\rightmark}
\fancyhead[OR]{\color{structurecolor}{\faPaperPlaneO}\cnormal\leftmark}
\fancyhead[OL]{\color{structurecolor}\cnormal\rightmark}
\fancyfoot[EL]{\color{red}{\faLink} }
\fancyfoot[ER]{\color{red}{\faLink} }
\fancyfoot[OR]{\color{structurecolor}{\faUnlink}}
\fancyfoot[OL]{\color{structurecolor}{\faUnlink}}
\else
\fancyhead[R]{\color{structurecolor}\cnormal\rightmark}
\fancyhead[L]{\color{structurecolor}{\faPaperPlaneO}\cnormal\leftmark}
\fancyfoot[L]{\color{red}{\faLink}}
\fancyfoot[R]{\color{cyan}{\faUnlink}}
\fi
\renewcommand{\headrule}{\color{orange!90}\hrule width\textwidth}
\pagestyle{fancy}
\fancypagestyle{plain}{\renewcommand{\headrulewidth}{0pt}\fancyhf{}\renewcommand{\headrule}{}}
\renewcommand{\sectionmark}[1]{\markright{\thesection\, #1}{}}
\renewcommand{\chaptermark}[1]{\markboth{\xchaptertitle\, #1}{}}

\renewcommand*{\maketitle}{%
\hypersetup{pageanchor=false}
\pagenumbering{Alph}
\begin{titlepage}
  \newgeometry{margin = 0in}
  \parindent=0pt
  \ifdefstring{\VIVID@device}{normal}{
    \ifcsname @cover\endcsname
      \includegraphics[width=\linewidth]{\@cover}
    \else
      \includegraphics[width=\linewidth]{example-image}
    \fi
  }{\relax}
  \ifdefstring{\VIVID@device}{pad}{
    \ifcsname @cover\endcsname
      \includegraphics[trim=0 26bp 0 26bp,clip=true, width=\linewidth]{\@cover}
    \else
      \includegraphics[trim=0 26bp 0 26bp,clip=true, width=\linewidth]{example-image}
    \fi
  }{\relax}
  \setlength{\fboxsep}{0pt}
  \colorbox{coverlinecolor}{\makebox[\linewidth][c]{\shortstack[c]{\vspace{0.5in}}}}
  \vfill
  \vskip-2ex
  \hspace{2em}
  \parbox{0.8\textwidth}{
    \bfseries\Huge
      \ifcsname @title\endcsname \@title \fi
    \par}
  \vfill
  \vspace{-1.0cm}
  \setstretch{2.5}
  \hspace{2.5em}
  \begin{minipage}[c]{0.67\linewidth}
    {\color{darkgray}\bfseries\Large
      \ifcsname @subtitle\endcsname\@subtitle\\[2ex]\fi}
    \color{gray}\normalsize
    {\renewcommand{\arraystretch}{0.618}
    \begin{tabular}{l}

      \ifx\@author\empty\else\authorname\cnormal\@author\\ \fi
      \ifcsname @institute\endcsname \institutename \cnormal\@institute\\ \fi

      \ifx\@date\empty\else\datename\cnormal\@date \\ \fi
      \ifcsname @version\endcsname \cnormal\versionname\@version\\ \fi
      \ifcsname @bioinfo\endcsname \cnormal\@bioinfo\\ \fi
    \end{tabular}}
  \end{minipage}
  \begin{minipage}[c]{0.27\linewidth}
  \begin{tikzpicture}[remember picture,overlay]
    \begin{pgfonlayer}{background}
      \node[opacity=0.8,
            anchor=south east,
            outer sep=0pt,
            inner sep=0pt] at ($(current page.south east) +(-0.8in,1.5in)$) {
              \ifcsname @logo\endcsname\includegraphics[width=4.2cm]{\@logo}\fi};
    \end{pgfonlayer}
  \end{tikzpicture}
  \end{minipage}
  \vfill
  \begin{center}
    \setstretch{1.3}
    \parbox[t]{0.7\textwidth}{\centering \citshape
      \ifcsname @extrainfo\endcsname\@extrainfo\fi}
  \end{center}
  \vfill
\end{titlepage}
\restoregeometry
\hypersetup{pageanchor=true}%
\thispagestyle{empty}}

\newcommand{\dollar}{\mbox{\textdollar}}

\newcommand\bmmax{0}
\RequirePackage{bm}

% add the list of change history
\newcommand{\dateinfoline}[2]{
  \noindent\makebox[0pt][r]{%
  \makebox[-3em][r]{%
    \small
    \textbf{\textcolor{structurecolor}{#1}}}\;\;}%
  {\citshape\updatename\ignorespaces#2}}

\newcommand{\datechange}[2]{%
  \noindent{\makebox[\textwidth][r]{\color{structurecolor}\rule{1.15\textwidth}{.4pt}}}
  \dateinfoline{#1}{#2}
  \addcontentsline{dates}{section}{#1 -- #2}}

\newcommand{\listofchanges}{%
  \begingroup
    \renewcommand{\contentsname}{\historyname}
    \let\old@starttoc\@starttoc
    \def\@starttoc##1{
      \old@starttoc{dates}}
    \tableofcontents%
  \endgroup}
% https://tex.stackexchange.com/questions/472931/list-of-all-dates-in-a-document

\ifVividFast
  \renewcommand*\circled[1]{{\footnotesize(#1)}}
\fi
\newenvironment{change}{
  \begin{enumerate}[label=\small\protect\circled{\arabic*}]}{
  \end{enumerate}}

\renewcommand\tableofcontents{%
  \hypersetup{linktoc=all, linkcolor=black}
    \if@twocolumn
      \@restonecoltrue\onecolumn
    \else
      \@restonecolfalse
    \fi
    \chapter*{\contentsname
        \@mkboth{%
           \MakeUppercase\contentsname}{\MakeUppercase\contentsname}}%
    \ifdefstring{\VIVID@toc}{twocol}{
      \setlength{\columnsep}{2em}
      \begin{multicols}{2}%
        \@starttoc{toc}
      \end{multicols}}{
      \@starttoc{toc}}
    \if@restonecol\twocolumn\fi
    \hypersetup{linkcolor=winered}}

\renewcommand*{\cleardoublepage}{\clearpage\if@twoside \ifodd\c@page\else
\hbox{}%
\thispagestyle{empty}%
\newpage%
\if@twocolumn\hbox{}\newpage\fi\fi\fi}

% One title strip for numbered chapters, unnumbered chapters and the TOC.
\RequirePackage{calc}
\RequirePackage[object=vectorian]{pgfornament}
\RequirePackage{titletoc}
\definecolor{ocre}{RGB}{146,218,243}
\newif\ifusechapterimage
\usechapterimagetrue
\newcommand{\thechapterimage}{}
\newcommand{\chapterimage}[1]{\renewcommand{\thechapterimage}{#1}}
\newcommand{\autodot}{{\color{structurecolor}\faModx}}
\newcommand{\VIVID@ifchapterimage}[2]{%
  \ifusechapterimage\ifdefempty{\thechapterimage}{#2}{#1}\else#2\fi}
\newcommand{\VIVID@banner}[2]{%
  \par\noindent
  \begin{tikzpicture}[remember picture,overlay,shift={(current page.north west)}]
    \node[anchor=north west,inner sep=0pt] at (0,0)
      {\includegraphics[width=\paperwidth]{\thechapterimage}};
    \node[anchor=west,line width=2pt,rounded corners=15pt,draw=ocre,
      fill=white,fill opacity=.5,inner sep=15pt] at (\Gm@lmargin+3.3cm,-9cm)
      {\strut\makebox[\paperwidth]{}};
    \node[anchor=west,align=left,
      text width=\dimexpr\paperwidth-\Gm@lmargin-4.5cm\relax]
      at (\Gm@lmargin+3.9cm,-9cm) {\huge#1\bfseries\color{black}#2\strut};
  \end{tikzpicture}\par\vspace*{230pt}}
\newcommand{\VIVID@chapternumber}{%
  \ifnum\c@secnumdepth>\m@ne\if@mainmatter
    \xchaptertitle\enspace\autodot~%
  \fi\fi}
\let\VIVID@plainchapter\@makechapterhead
\let\VIVID@plainstar\@makeschapterhead
\renewcommand{\@makechapterhead}[1]{%
  \VIVID@ifchapterimage
    {\VIVID@banner{\cnormal}{\VIVID@chapternumber#1}\thispagestyle{fancy}}
    {\VIVID@plainchapter{#1}}}
\renewcommand{\@makeschapterhead}[1]{%
  \VIVID@ifchapterimage
    {\VIVID@banner{\sffamily}{#1}}
    {\VIVID@plainstar{#1}}}

% The part bar occupies both columns of its own entry, including the
% space titletoc normally reserves for a right-aligned page number.
\newcommand{\@mptof}[2]{%
  \begingroup\setlength{\fboxsep}{0pt}%
  \colorbox{ocre!40}{\parbox[c][.7cm]{1.1cm}{%
    \centering\color{orange}\Large\bfseries #1}}%
  \hspace{4pt}%
  \colorbox{ocre!40}{\parbox[c][.7cm]{\dimexpr\linewidth-1.1cm-4pt\relax}{%
    \centering\color{structurecolor}\Large
    \VIVID@text{第 #1 部分}{Part #1} * #2}}%
  \endgroup}
\titlecontents{part}[0pt]
  {\addvspace{10pt}\bfseries\contentsmargin{0pt}}
  {}{}{}[\addvspace{4pt}]
\newlength{\VIVID@tocwidth}
\setlength{\VIVID@tocwidth}{\VIVID@text{14mm}{25mm}}
\titlecontents{chapter}[\VIVID@tocwidth]
  {\bfseries\hspace{-1pt}}
  {\contentslabel[\cbfseries\VIVID@tocformat{\thecontentslabel}]{\VIVID@tocwidth}}
  {}{\bfseries\ttfamily\titlerule*[0.5pc]{~}\contentspage}

\titlecontents{section}
[14mm] % Left indentation
{\hspace{-2pt}} %
{\contentslabel[\cbfseries \thecontentslabel]{7mm}}
{}
{\bfseries\ttfamily\titlerule*[0.5pc]{$.$}\contentspage}

\titlecontents{subsection}
[25mm] % Left indentation
{\hspace{-2pt}} %
{\contentslabel[\cbfseries \thecontentslabel]{10mm}}
{}
{\bfseries\ttfamily\titlerule*[0.5pc]{$.$}\contentspage}

% Part page and partial table of contents. book handles starred parts
% and the change back to two columns.
\RequirePackage{wallpaper}
\newif\ifusepartsimage
\usepartsimagetrue
\newcommand{\thepartsimage}{}
\newcommand{\partsimage}[1]{\renewcommand{\thepartsimage}{#1}}
\let\partimages\partsimage
\newcommand{\thepartimages}{\thepartsimage}
\newcommand{\VIVID@parttitle}{%
  \VIVID@text{第 \arabic{part} 部分目录}{Part \thepart\ Contents}}
\tcbset{vivid part/.style={
  enhanced jigsaw,breakable,arc=0mm,boxrule=0pt,toprule=1.5pt,bottomrule=1.5pt,
  opacityframe=.5,opacityback=.25,opacitybacktitle=.25,
  colback=white,colframe=cyan,colbacktitle=cyan,enlarge top by=15mm,
  overlay unbroken and first={
    \node[text=white,fill=cyan,rounded corners=2pt,inner sep=1.5mm,
      drop shadow={opacity=.3,shadow xshift=.1cm},font=\bfseries\large]
      at ([yshift=.5mm]frame.north) {\VIVID@parttitle};}}}
\def\@part[#1]#2{%
  \ifnum\c@secnumdepth>-2\relax
    \refstepcounter{part}%
    \addcontentsline{toc}{part}{%
      \texorpdfstring{\protect\@mptof{\arabic{part}}{#1}}{\thepart\space #1}}%
  \else
    \phantomsection\addcontentsline{toc}{part}{#1}%
  \fi
  \markboth{}{}%
  \ifusepartsimage
    \ifdefempty{\thepartsimage}{}{\ThisCenterWallPaper{1}{\thepartsimage}}%
  \fi
  \begingroup
    \centering\interlinepenalty\@M\normalfont
    \vspace*{2.23cm}% Keep the ornamental heading at the original A4 height.
    {\huge\bfseries\color{structurecolor}%
      \ifnum\c@secnumdepth>-2\relax \VIVID@text{}{\partname~}\thepart\\\fi
      \pgfornament[scale=.3]{72}\enspace #2\enspace\pgfornament[scale=.3]{73}\\[-5pt]
      \pgfornament[scale=.5]{85}\par}
    \vskip 20pt
    \begin{tcolorbox}[vivid part]
      \normalsize\color{black}\startcontents
      \printcontents{l}{0}[1]{}
    \end{tcolorbox}
  \endgroup
  \@endpart}

\definecolor{mlred}{RGB}{253,243,242}
\definecolor{mred}{RGB}{220,53,69}
\definecolor{bg}{rgb}{0.99,0.99,0.99}
\definecolor{mlblue}{RGB}{236,243,255}
\definecolor{mblue}{RGB}{0,123,255}
\definecolor{lsp}{RGB}{0,174,247}
\definecolor{mlblue3}{RGB}{44, 49, 51} % mycmd颜色
\definecolor{mlblue2}{RGB}{35, 41, 55}

%%%%%%%%%%%%%%%%代码抄录定制类%%%%%%%%%%%%%%%%%%%

\ifVividFast
  \ExplSyntaxOn
  \ior_new:N \g__vivid_preview_ior
  \cs_new_protected:Npn \__vivid_preview:
    {
      \group_begin:
        \small\ttfamily\raggedright
        \parindent=0pt \parskip=0pt
        \ior_open:Nn \g__vivid_preview_ior {\kvtcb@listingfile}
        \ior_str_map_inline:Nn \g__vivid_preview_ior
          {
            \noindent\strut
            \tl_set:Nn \l_tmpa_tl {##1}
            \tl_replace_all:Nnn \l_tmpa_tl {~} {\hskip\fontdimen2\font\relax}
            \tl_use:N \l_tmpa_tl \par
          }
        \ior_close:N \g__vivid_preview_ior
      \group_end:
    }
  \tcbset{listing~engine/vivid~plain/.code=
    {\cs_set_eq:NN \tcbuselistinglisting \__vivid_preview:}}
  \ExplSyntaxOff
\fi
\newcommand{\md}[1]{{\color{purple}#1}}
\newcommand{\keypoint}[1]{\textbf{\textcolor{red}{#1}}}
\lstdefinestyle{mystyle}{
  basicstyle=%
    \ttfamily
    \lst@ifdisplaystyle\small\fi
}

\lstset{basicstyle=\ttfamily,style=mystyle,breaklines=true}

\definecolor{lightgrey}{rgb}{0.9,0.9,0.9}
\definecolor{frenchplum}{RGB}{190,20,83}
\lstset{language=[LaTeX]TeX,
	texcsstyle=*\color{red!40!orange},
	numbers=none,
	breaklines=true,
	keywordstyle=\color{red!40!orange},
	commentstyle=\color{gray},
  emph={equation,itemize,assumption,solution,math,tcolorbox,lstlisting,dinglist,ctex,
    VIVIDpaper,microtype,fontspec,base,lemma,description,bibstyle,warning,XeLaTeX,
    minted,exercise,amsthm,booktabs,device,proposition,ascolorbox5,mode,gather,
    python,iiint,amsmath,example,conclusion,type1cm,mycmd2,ascolorbox1,corollary,
    sBox,shell,note,macboxd,toc,cite,ascolorbox4,aligned,FiraMono,scheme,color,
    problem,macbox,pgfornament,xunicode,ascolorbox0,table,PDFLaTeX,titlestyle,
    property,iint,theorem,figure,introduction,nginx,ascolorbox3,chinesefont,
    definition,citestyle,ascolorbox10,fontenc,fig,ascolorbox16,axiom,vim,code,
    enumerate,ascolorbox17,lang,int,ascolorbox19,img,times,BibTeX,image,tabular,
    proof,postulate,align,xeCJK,ascolorbox11,natbib,remark,esint,listings},
  morekeywords={DeclareSymbolFont,SetSymbolFont,toprule,midrule,bottomrule,institute,
    version,includegraphics,setmainfont,setsansfont,setmonofont,setCJKmainfont,
    setCJKsansfont,setCJKmonofont,RequirePackage,figref,tabref,email,maketitle,
    keywords,definecolor,extrainfo,logo,cover,subtitle,appendix,chapter,hypersetup,
    mainmatter,frontmatter,tableofcontents,VIVIDpar,heiti,kaishu,lstset,pagecolor,
    zhnumber,marginpar,part,equote,marginnote,bioinfo,datechange,listofchange,lvert,
    lastpage,songti,fangsong,setCJKfamilyfont,textbf},
	emphstyle={\color{cyan}},
    breakatwhitespace=true,
	frame=single,
	rulecolor=\color{structurecolor},
	framerule=0pt,
	columns=flexible,
}

%%--------------------------------------------------%%

% Emphasis and mathematical cards
\newcommand{\emb}[2][Magenta]{{\bfseries\color{#1}\uuline{#2}}}

% Numbered cards. Legacy [title][label][prefix text] arguments remain valid.
\newcounter{property}[section]
\newcounter{assumption}
\newcounter{exam}[chapter]
\renewcommand{\theexam}{\thechapter.\arabic{exam}}
\newcommand{\VIVID@step}[2]{%
  \refstepcounter{#1}\ifblank{#2}{}{\label{#2}}}
\newcommand{\VIVID@tab}[3]{%
  \node[rectangle,inner sep=1.5mm,anchor=west,font=\normalsize\bfseries,
    fill=#1,text=#2,drop shadow={opacity=.3,shadow xshift=.1cm}]
    at ([yshift=-3mm]frame.north west) {#3};}
\newcommand{\VIVID@tail}[1]{%
  \fill[#1] ([yshift=2mm]frame.south east) rectangle
    ($(frame.south east)!.1!(frame.south west)$);}
\tcbset{
  vivid card/.style n args={4}{
    arc=0mm,breakable,enhanced,colback=lightergray,boxrule=0pt,top=8mm,
    vivid shadow={black!20!white},fontupper=\normalsize,
    overlay unbroken={\VIVID@tab{#1}{#2}{#4}\VIVID@tail{#1}},
    overlay first={\VIVID@tab{#3}{white}{#4}},
    overlay last={\VIVID@tail{#1}}}}
\newtcolorbox{wwproposition3}[2][]{
  vivid card={structurecolor}{white}{DeepPink}{\propertyname~\theproperty. ~#2},#1}
\newtcolorbox{wwproposition}[2][]{
  vivid card={DeepPink}{white}{DeepPink}{\assumptionname~\theassumption. ~#2},#1}
\newtcolorbox{wwproposition4}[2][]{
  vivid card={structurecolor}{white}{DeepPink}{#2},#1}
\newtcolorbox{wwexample}[3][]{
  vivid card={Emerald}{black}{Emerald}{\examplename~\theexam. ~#2},
  before upper pre={\VIVID@step{exam}{#3}},#1}
\NewDocumentEnvironment{example}{O{} O{} O{}}%
  {\smallskip\begin{wwexample}{#1}{#2}#3}{\end{wwexample}}
\NewDocumentEnvironment{property}{O{} O{} O{}}%
  {\smallskip\begin{wwproposition3}[before upper pre={\VIVID@step{property}{#2}}]{#1}#3}{\end{wwproposition3}}
\NewDocumentEnvironment{assumption}{O{} O{} O{}}%
  {\smallskip\begin{wwproposition}[before upper pre={\VIVID@step{assumption}{#2}}]{#1}#3}{\end{wwproposition}}
\NewDocumentEnvironment{anymark1}{O{} O{} O{}}%
  {\smallskip\begin{wwproposition4}{#1}{#2}#3}{\end{wwproposition4}}

% Annotation and conclusion cards share a continuous two-point rule.
\tcbset{vivid annotation/.style n args={2}{
  arc=0mm,breakable,enhanced,colback=lightergray,boxrule=0pt,top=6mm,
  fontupper=\normalsize,borderline west={2pt}{1pt}{#1},
  overlay unbroken and first={
    \node[anchor=west,inner sep=1mm,font=\bfseries\rmfamily,
      fill=lightergray,text=magenta5] at ([xshift=4.5pt,yshift=-3mm]frame.north west)
      {#2};}}}
\newtcolorbox{anybox}[2][]{vivid annotation={magenta5}{#2},#1}
\newtcolorbox{keypointbox}[2][]{vivid annotation={structurecolor}{\conclusionname~#2},#1}
\NewDocumentEnvironment{anymark}{O{} O{} O{}}%
  {\smallskip\begin{anybox}{#1}{#2} #3}{\end{anybox}}
\NewDocumentEnvironment{conclusion}{O{} O{} O{}}%
  {\smallskip\begin{keypointbox}{#1}{#2} #3}{\end{keypointbox}}

\RequirePackage{mdframed}
\newmdenv[topline=false,bottomline=false,rightline=false,leftline=true,linewidth=2pt,
leftmargin=5pt,rightmargin=5pt,linecolor=magenta5,backgroundcolor=brown!8,
shadow=true,shadowsize=2pt,shadowcolor=gray!50,
]{mybox1}

\definecolor{Mark}{RGB}{39,38,112}
\definecolor{mark}{RGB}{203,203,220}
\newtcolorbox{marker}[1][]{
    enhanced,before skip=2mm,
    after skip=3mm,fontupper=\rmfamily\sffamily,
    boxrule=0.4pt,left=5mm,right=2mm,top=1mm,bottom=1mm,
    colback=mark,colframe=tcbcolback!80!black,
    sharp corners,rounded corners=southeast,
    arc is angular,arc=3mm,underlay={
        \path[fill=tcbcolback!80!black] ([yshift=3mm]interior.south east)--++(-0.4,-0.1)--++(0.1,-0.2);
        \path[draw=tcbcolframe,shorten <=-0.05mm,shorten >=-0.05mm] ([yshift=3mm]interior.south east)--++(-0.4,-0.1)--++(0.1,-0.2);
        \path[fill=Mark,draw=none] (interior.south west) rectangle node[white]{\Huge\bfseries !} ([xshift=4mm]interior.north west);
    },
    vivid shadow,#1
}

\tcbset{VIVID answers/.style={}}
\ifdefstring{\VIVID@result}{noanswer}
  {\tcbset{VIVID answers/.style={lowerbox=ignored}}}{}
\newcounter{reidaibangou}
\newtcolorbox{reidai}[1][]{breakable,enhanced,vfill before first,
    top=2pt,left=\VIVID@text{44pt}{66pt},right=4pt,bottom=2pt,arc=0mm,
    before upper pre={\refstepcounter{reidaibangou}},VIVID answers,
    colframe=blue!30!gray,
    boxrule=1pt,
    underlay={
        \node[inner sep=1pt,blue!50!black,fill=blue!10!white]at ([xshift=\VIVID@text{22pt}{33pt},yshift=-9pt]interior.north west) {\bfseries\rmfamily \exercisename~\thereidaibangou};},
    segmentation code={%
        \draw[dashed] (segmentation.west)--(segmentation.east);
        \node[inner sep=1pt,blue!50!black,fill=blue!10!white] at ([xshift=\VIVID@text{22pt}{33pt},yshift=-8pt]segmentation.south west) {\bfseries\rmfamily \solutionname};},
    before upper app={\setlength{\parindent}{1mm}},
    before lower={\setlength{\parindent}{1mm}},#1
}

\definecolor{safecolor}{rgb}{0.2, 0.4, 0.8}
\newtcolorbox{kousiki}[2][]{enhanced,left=22pt,right=22pt,arc=0.2mm,
    fonttitle=\rmfamily\bfseries\large,coltitle=white,
    colbacktitle=blue!50!black,
    attach boxed title to top left={},
    boxed title style={skin=enhancedfirst jigsaw,
        arc=0.2mm,bottom=1pt,top=1pt,boxrule=0mm},
    boxrule=0.5pt,colback=safecolor!5!,
    colframe=safecolor,sharp corners=northwest,
    vivid shadow,title=#2,
    fontupper=\rmfamily,#1}

\RequirePackage{varwidth}
\newcommand{\eqskip}{\hspace{2.0em}}
\newcommand{\titem}{\hspace{0.5em} - }
\newcommand{\exitem}{\hspace{1.0em} - }
\newcommand{\yskip}{\vspace{0.6em}}
\newcommand{\bxskip}{\vspace{-1.5em}}
\newcommand{\lskip}{\hspace{2.0em}}
\newcommand{\rcyskip}{\vspace*{-4pt}}
\newcommand{\eqyskip}{\vspace*{0.5em}}
\newcommand{\xskip}{}
\newcommand{\oskip}{}
\newcommand{\ra}{\, \Rightarrow \,}
\newcommand{\RA}{\quad \Rightarrow \quad}
\newcommand{\dd}{\mathrm{d}}
\newcommand{\ee}{\mathrm{e}}
\newcommand{\opdt}{\frac{\mathrm{d}}{\mathrm{d}t}}
\newcommand{\ddt}[1]{\frac{\mathrm{d}#1}{\mathrm{d}t}}
\newcommand{\dddt}[1]{\frac{\mathrm{d}^2#1}{\mathrm{d}t^2}}
\newcommand{\avg}[1]{\left< #1 \right>}
\newcommand{\tspace}{\text{ }}
\newcommand{\sunit}[1]{\text{ #1}}
\newcommand{\tmax}{\text{max}}
\newcommand{\tmin}{\text{min}}
\newcommand{\rad}{\text{ rad}}
\newcommand{\radps}{\text{ rad s$^{-1}$}}
\newcommand{\jpkgk}{\text{ J kg$^{-1}$ K$^{-1}$}}
\newcommand{\jpkgC}{\text{ J kg$^{-1}$ $^\circ\text{C}^{-1}$}}
\newcommand{\mps}{\text{ m s$^{-1}$}}
\newcommand{\cmps}{\text{ cm s$^{-1}$}}
\newcommand{\mpss}{\text{ m s$^{-2}$}}
\newcommand{\kgmpss}{\text{ kg m s$^{-2}$}}
\newcommand{\Vpm}{\text{ V m$^{-1}$}}
\newcommand{\Vpcm}{\text{ V cm$^{-1}$}}
\newcommand{\NpC}{\text{ N C$^{-1}$}}
\newcommand{\muF}{\text{ $\mu$F}}
\newcommand{\pF}{\text{ pF}}
\newcommand{\OC}{\text{$^\circ\text{C}$}}
\newcommand{\halflife}{t_{1/2}}
\newcommand{\fnet}{F_\text{net}}
\newcommand{\ec}{4\pi\epsilon_0}
\newcommand{\Mp}{m_\text{p}}
\newcommand{\Mn}{m_\text{n}}
\newcommand{\eoe}{\hfill $\square$}
\newcommand{\teoe}{\tag*{$\square$}}
\newcommand{\feoe}{\vspace*{-\baselineskip}\hfill $\square$}
\newcommand{\up}{\mathrel{\rotatebox[origin=c]{22.5}{$\nearrow$}}}
\newcommand{\down}{\mathrel{\rotatebox[origin=c]{-22.5}{$\searrow$}}}

\DeclareTColorBox{simplesquarebox}{ o m O{.5} O{} }%
{empty, left=2mm, right=2mm, top=-1mm, attach boxed title to top left={xshift=1.2em}, boxed title style={empty,left=-2mm,right=-2mm}, colframe=black, coltitle=black, coltext=black, breakable,
    underlay unbroken={\draw[black,line width=#3pt](title.east) -- (title.east-|frame.east) -- (frame.south east) -- (frame.south west) -- (title.west-|frame.west) -- (title.west); },
    underlay first={\draw[black,line width=#3pt](title.east) -- (title.east-|frame.east) -- (frame.south east) ;
        \draw[black,line width=#3pt] (frame.south west) -- (title.west-|frame.west) -- (title.west); },
    underlay middle={\draw[black,line width=#3pt](frame.north east) -- (frame.south east) ;
        \draw[black,line width=#3pt](frame.south west) -- (frame.north west) ;},
    underlay last={\draw[black,line width=#3pt](frame.north east) -- (frame.south east) -- (frame.south west) -- (frame.north west) ;},
    fonttitle=\rmfamily, IfValueTF={#1}{title=\VIVID@text{【#2】}{[#2]}\VIVID@text{〈#1〉}{ (#1)}}{title=\VIVID@text{【#2】}{[#2]}},#4}

\definecolor{DeepBlue}{RGB}{43,59,83}
\definecolor{Deepblue}{RGB}{75,101,134}
\definecolor{Blue}{RGB}{113,151,172}
\definecolor{Wine}{RGB}{136,63,75}
\definecolor{Pink}{RGB}{226,209,211}
\definecolor{Deepviolet}{RGB}{77,49,78}
\definecolor{Violet}{RGB}{103,76,120}
\DeclareTColorBox{ascolorbox1}{ o m O{}}%
{enhanced,colback=white, skin=enhancedlast jigsaw,breakable, attach boxed title to top left={xshift=-4mm,yshift=-0.5mm}, fonttitle=\bfseries\rmfamily, varwidth boxed title=0.85\linewidth, colbacktitle=Violet,colframe=Violet,
    boxed title style={empty,arc=0pt,outer arc=0pt,boxrule=0pt},
    underlay boxed title={%
        \fill[Violet] (title.north west) -- (title.north east) -- +(\tcboxedtitleheight-1mm,-\tcboxedtitleheight+1mm)
        -- ([xshift=4mm,yshift=0.5mm]frame.north east) -- +(0mm,-1mm) -- (title.south west) -- cycle;
        \fill[Deepviolet] ([yshift=-0.5mm]frame.north west)
        -- +(-0.4,0) -- +(0,-0.3) -- cycle;
        \fill[Deepviolet] ([yshift=-0.5mm]frame.north east)
        -- +(0,-0.3) -- +(0.4,0) -- cycle;  },
    IfValueTF={#1}{title=#2\VIVID@text{〈#1〉}{ (#1)}}{title=#2},#3}

\definecolor{xianhong}{RGB}{217,65,128}
\definecolor{Cyan}{RGB}{0,140,210}
\definecolor{huanglv}{RGB}{255, 128, 0}
\definecolor{kafeihuang}{RGB}{255, 0, 0}
\DeclareTColorBox{ascolorbox3}{ m O{black} O{}}%
{empty, breakable, title={#1},attach boxed title to top left, boxed title style={empty,size=minimal, toprule=2pt, top=4pt,
        underlay ={\draw[#2,line width=3pt]
            ([yshift=-1.6pt]frame.north west)--([yshift=-1.6pt]frame.north east);}},
    coltitle=black,fonttitle=\large\bfseries,
    before=\par\medskip\noindent,parbox=false,boxsep=0pt,left=0pt,right=3mm,top=4pt,
    breakable,pad at break=0mm,
    underlay unbroken={\draw[#2,line width=1pt]
        ([yshift=-1pt]title.north east)--([xshift=-0.5pt,yshift=-1pt]title.north-|frame.east)
        --([xshift=-0.5pt]frame.south east)--(frame.south west) ;
        \draw[#2,line width=.5pt]
        ([yshift=-2.5pt]title.north east)--([xshift=-2pt,yshift=-2.5pt]title.north-|frame.east)
        --([yshift=1.5pt,xshift=-2pt]frame.south east)--([yshift=1.5pt]frame.south west);},
    underlay first={\draw[#2,line width=1pt]
        ([yshift=-1pt]title.north east)--([xshift=-0.5pt,yshift=-1pt]title.north-|frame.east)
        --([xshift=-0.5pt]frame.south east) ;
        \draw[#2,line width=.5pt]
        ([yshift=-2.5pt]title.north east)--([xshift=-2pt,yshift=-2.5pt]title.north-|frame.east)
        --([xshift=-2pt]frame.south east) ;},
    underlay middle={\draw[#2,line width=1pt]
        ([xshift=-0.5pt]frame.north east)
        --([xshift=-0.5pt]frame.south east) ;
        \draw[#2,line width=.5pt]
        ([xshift=-2pt]frame.north east)
        --([xshift=-2pt]frame.south east);},
    underlay last={\draw[#2,line width=1pt]
        ([xshift=-0.5pt]frame.north east)
        --([xshift=-0.5pt]frame.south east)--(frame.south west) ;
        \draw[#2,line width=.5pt]
        ([xshift=-2pt]frame.north east)
        --([yshift=1.5pt,xshift=-2pt]frame.south east)--([yshift=1.5pt]frame.south west);},
    #3}

\definecolor{Rot}{RGB}{136,63,75}
\definecolor{Bviolet}{RGB}{93,44,108}
\definecolor{Shenlan}{RGB}{39,38,112}
\definecolor{zihong}{RGB}{138,49,103}
\definecolor{qianhong}{RGB}{216,204,219}
\definecolor{huihei}{RGB}{17,25,68}
\definecolor{lanhei}{RGB}{36,63,120}
\definecolor{heilv}{RGB}{43,106,131}
\definecolor{Jiuhong}{RGB}{145,46,63}
\definecolor{huibai}{RGB}{231,231,231}
\DeclareTColorBox{ascolorbox4}{ o m O{3} O{}}%
{enhanced, colback=white, colframe=white,
    attach boxed title to top left={xshift=1cm,yshift=-\tcboxedtitleheight/2}, fonttitle=\bfseries,varwidth boxed title=0.85\linewidth, coltitle=black, fonttitle=\sffamily,
    enlarge top by=2mm, enlarge bottom by=2mm, breakable, sharp corners,
    boxed title style={colback=white,left=0mm,right=0mm},
    borderline={.75pt}{#3pt}{black,dotted},
    underlay unbroken={\draw[black,line width=.5pt]
        (title.east|-frame.north east)--([xshift=-#3*4pt]frame.north east)
        arc [start angle=180, end angle=270, radius=#3*4pt]
        -- ([yshift=#3*4pt]frame.south east)
        arc [start angle=90, end angle=180, radius=#3*4pt]
        -- ([xshift=#3*4pt]frame.south west)
        arc [start angle=0, end angle=90, radius=#3*4pt]
        -- ([yshift=-#3*4pt]frame.north west)
        arc [start angle=270, end angle=360, radius=#3*4pt]
        -- (frame.north west-|title.west) ;
        \filldraw[fill=gray,draw=gray]
        (frame.north east) -- +(0pt,-#3*2pt) -- +(-#3*2pt,-#3*2pt) -- +(-#3*2pt,0pt) -- cycle;
        \filldraw[fill=gray,draw=gray]
        (frame.south east) -- +(-#3*2pt,0pt) -- +(-#3*2pt,#3*2pt) -- +(0pt,#3*2pt) -- cycle;
        \filldraw[fill=gray,draw=gray]
        (frame.south west) -- +(0pt,#3*2pt) -- +(#3*2pt,#3*2pt) -- +(#3*2pt,0pt) -- cycle;
        \filldraw[fill=gray,draw=gray]
        (frame.north west) -- +(0pt,-#3*2pt) -- +(#3*2pt,-#3*2pt) -- +(#3*2pt,0pt) -- cycle;
    },
    underlay first={\draw[black,line width=.5pt]
        (title.east|-frame.north east)--([xshift=-#3*4pt]frame.north east)
        arc [start angle=180, end angle=270, radius=#3*4pt]
        -- (frame.south east) ;
        \draw[black,line width=.5pt]
        (frame.south west)
        -- ([yshift=-#3*4pt]frame.north west)
        arc [start angle=270, end angle=360, radius=#3*4pt]
        -- (frame.north west-|title.west) ;
        \filldraw[fill=gray,draw=gray]
        (frame.north east) -- +(0pt,-#3*2pt) -- +(-#3*2pt,-#3*2pt) -- +(-#3*2pt,0pt) -- cycle;
        \filldraw[fill=gray,draw=gray]
        (frame.north west) -- +(0pt,-#3*2pt) -- +(#3*2pt,-#3*2pt) -- +(#3*2pt,0pt) -- cycle;
    },
    underlay middle={\draw[black,line width=.5pt]
        (frame.north east)--(frame.south east) ;
        \draw[black,line width=.5pt]
        (frame.south west)--(frame.north west) ;
    },
    underlay last={\draw[black,line width=.5pt]
        (frame.north east) -- ([yshift=#3*4pt]frame.south east)
        arc [start angle=90, end angle=180, radius=#3*4pt]
        -- ([xshift=#3*4pt]frame.south west)
        arc [start angle=0, end angle=90, radius=#3*4pt]
        -- (frame.north west);
        \filldraw[fill=gray,draw=gray]
        (frame.south east) -- +(-#3*2pt,0pt) -- +(-#3*2pt,#3*2pt) -- +(0pt,#3*2pt) -- cycle;
        \filldraw[fill=gray,draw=gray]
        (frame.south west) -- +(0pt,#3*2pt) -- +(#3*2pt,#3*2pt) -- +(#3*2pt,0pt) -- cycle;
    },
    IfValueTF={#1}{title=\VIVID@text{【#2】}{[#2]}\VIVID@text{〈#1〉}{ (#1)}}{title=\VIVID@text{【#2】}{[#2]}},vivid detail,#4}

\DeclareTColorBox{ascolorbox5}{ O{} m O{Bviolet} O{} }%
{enhanced,colback=white, colframe=white, coltext=#3, attach boxed title to top left={xshift=1mm,yshift=0mm}, fonttitle=\bfseries\rmfamily,varwidth boxed title=0.85\linewidth, colbacktitle=Bviolet, breakable,
    enlarge top by=3mm, enlarge bottom by=3mm,
    boxed title style={empty,arc=0pt,outer arc=0pt,boxrule=0pt},
    underlay boxed title={\fill[#3] (title.north west)
        -- (title.north east) --node[right=3mm]{{#1}}+(0,-\tcboxedtitleheight+.5mm)
        -- ([xshift=-1mm,yshift=.5mm]frame.north east)
        -- +(0mm,-.5mm) -- (title.south west) -- cycle;
        \draw[#3] ([yshift=-.5mm]title.south west) --
        ([xshift=-1mm,yshift=-.5mm]frame.north east);},
    underlay unbroken={\draw[#3, ultra thick] ([xshift=1mm,yshift=-.3mm]frame.south west)
        -- ([xshift=-1mm,yshift=-.3mm]frame.south east);
        \draw[#3] ([xshift=1mm,yshift=.5mm]frame.south west)
        -- ([xshift=-1mm,yshift=.5mm]frame.south east);
        \draw[#3,thick,Bviolet,dotted] ([yshift=\tcboxedtitleheight+1mm]frame.north west)
        -- ([yshift=\tcboxedtitleheight+1mm]frame.north east)
        -- ([yshift=-2mm]frame.south east) -- ([yshift=-2mm]frame.south west) -- cycle;},
    underlay first={\draw[#3,thick,Bviolet,dotted] ([yshift=\tcboxedtitleheight+1mm]frame.north west)
        -- ([yshift=\tcboxedtitleheight+1mm]frame.north east)
        -- (frame.south east);
        \draw[#3,thick,zihong,dotted] (frame.south west)
        -- ([yshift=\tcboxedtitleheight+1mm]frame.north west);},
    underlay middle={\draw[#3,thick,Bviolet,dotted] (frame.north east) -- (frame.south east);
        \draw[#3,thick,Bviolet,dotted] (frame.south west) -- (frame.north west);},
    underlay last={\draw[#3,thick,Bviolet,dotted] (frame.north east) -- ([yshift=-2mm]frame.south east)
        -- ([yshift=-2mm]frame.south west) -- (frame.north west);
        \draw[#3, zihong,ultra thick] ([xshift=1mm,yshift=-.3mm]frame.south west)
        -- ([xshift=-1mm,yshift=-.3mm]frame.south east);
        \draw[#3] ([xshift=1mm,yshift=.5mm]frame.south west)
        -- ([xshift=-1mm,yshift=.5mm]frame.south east);},
    title={#2},#4}

\DeclareTColorBox{ascolorbox9}{m O{3} O{} }%
{enhanced, colframe=white,
    attach boxed title to top left={xshift=-1mm,yshift=0mm}, fonttitle=\bfseries,hbox boxed title, colbacktitle=black!45!white, coltitle=black,
    enlarge top by=2mm, enlarge bottom by=2mm,
    arc=0mm, boxrule=.001pt, interior style={left color=qianhong, right color=Shenlan!50!white},
    boxed title style={size=small,colback=white},
    segmentation code={\path[thick, dotted, draw=black]
        ([xshift=5pt]segmentation.west) -- ([xshift=-5pt]segmentation.east);},
    underlay ={\draw[Shenlan,line width=1pt]
        ([xshift=32pt]frame.north west)--(frame.north east)
        -- (frame.south east)
        -- (frame.south west)
        -- (frame.north west);
        \draw[Bviolet, line width=1pt]
        ([yshift=4pt]title.east|-frame.north east)--([yshift=4pt]frame.north east);
        \draw[zihong, line width=1pt]
        ([xshift=4pt,yshift=8pt]title.east|-frame.north east)--([yshift=8pt]frame.north east);
        \draw[xianhong, line width=1pt]
        ([xshift=8pt,yshift=12pt]title.east|-frame.north east)--([yshift=12pt]frame.north east);
        \fill[top color=qianhong, bottom color=Shenlan]
        ([xshift=.5pt]frame.north east) -- ++ (-1mm,0mm) -- ++ (0pt,12.5pt) -- ++ (1mm,0mm) -- cycle;
        \foreach \n in {1,...,#2}{%
            \filldraw[xianhong]
            ([xshift=-(\linewidth-\tcboxedtitlewidth)*4*\n/(#2*4+1),yshift=12pt]frame.north east) circle (2pt);
            \filldraw[zihong]
            ([xshift=-(\linewidth-\tcboxedtitlewidth)*(-1+4*\n)/(#2*4+1),yshift=8pt]frame.north east) circle (2pt);
            \filldraw[Bviolet]
            ([xshift=-(\linewidth-\tcboxedtitlewidth)*(-2+4*\n)/(#2*4+1),yshift=4pt]frame.north east) circle (2pt);
            \filldraw[Shenlan]
            ([xshift=-(\linewidth-\tcboxedtitlewidth)*(-3+4*\n)/(#2*4+1)]frame.north east) circle (2pt);}
    },
    title=\color{Bviolet}{#1},vivid detail,#3}

\DeclareTColorBox{ascolorbox10}{ o m O{.8} O{} }%
{enhanced, interior hidden, colframe=white,
    attach boxed title to top left={xshift=6mm,yshift*=-1.5mm}, fonttitle=\rmfamily, coltitle=black,
    , left=1mm, right=1mm,breakable,top=0mm,
    boxed title style={empty,left=-2mm,right=-2mm},
    underlay unbroken and first={\draw[Jiuhong,line width=1pt, dotted]
        ([xshift=3pt,yshift=-3pt]title.east) -- ([yshift=-3pt]title.east-|frame.east);
        \draw[lanhei,line width=#3pt]
        (title.east) -- (title.east-|frame.east);
        \draw[black!40!white,line width=1pt, dotted]
        ([xshift=-3pt,yshift=-3pt]title.west) -- ([yshift=-3pt]title.west-|frame.west);
        \draw[black,line width=#3pt]
        (title.west) -- (title.west-|frame.west);
    },
    underlay unbroken and last={\draw[lanhei,line width=#3pt]
        (frame.south west) -- (frame.south east);
        \draw[Jiuhong,line width=1pt, dotted]
        ([yshift=3pt]frame.south west) -- ([yshift=3pt]frame.south east);
    },
    IfValueTF={#1}{title=\VIVID@text{【#2】}{[#2]}\VIVID@text{〈#1〉}{ (#1)}}{title=\color{lanhei}\VIVID@text{【#2】}{[#2]}},vivid detail,#4}

\DeclareTColorBox{ascolorbox11}{ o m O{4} O{} }%
{enhanced, colback=Jiuhong!30!white, colframe=white,
    attach boxed title to top left={xshift=1cm,yshift=-3mm}, fonttitle=\rmfamily,varwidth boxed title=0.85\linewidth,
    boxed title style={empty,left=-2mm,right=-2mm}, coltitle=Bviolet,breakable,colback=Jiuhong!20!white,
    underlay unbroken={\draw[kafeihuang,line width=.5pt]
        ([yshift=-#3*0.5pt]title.east)--([yshift=-#3*0.5pt]title.east-|frame.east) -- ++ (0pt,#3pt) -- ++ (-#3pt,0pt)
        -- ([xshift=-#3pt]frame.south east) - ++ (#3pt,0pt) -- ++ (#3pt,#3pt)
        -- ([yshift=#3pt]frame.south west) - ++ (0pt,-#3pt) -- ++ (#3pt,-#3pt)
        -- ([xshift=#3pt,yshift=#3*0.5pt]title.west-|frame.west) - ++ (-#3pt,0pt) -- ++ (-#3pt,-#3pt)
        -- ([yshift=-#3*0.5pt]title.west) ;
        \draw[Bviolet,line width=.5pt]
        ([yshift=#3*0.5pt]title.east)--([xshift=-#3*2pt,yshift=#3*0.5pt]title.east-|frame.east) -- ++ (0pt,-#3*2pt)
        --  ++ (#3*2pt,0pt)
        -- ([yshift=#3*2pt]frame.south east) -- ++ (-#3*2pt,0pt)
        -- ([xshift=-#3*2pt]frame.south east)
        -- ([xshift=#3*2pt]frame.south west) -- ++ (0pt,#3*2pt)
        -- ([yshift=#3*2pt]frame.south west)
        -- ([yshift=-#3*1.5pt]title.west-|frame.west) -- ++ (#3*2pt,0pt)
        -- ++ (0pt,#3*2pt)
        -- ([yshift=#3*0.5pt]title.west);},
    underlay first={\draw[kafeihuang,line width=.5pt]
        ([yshift=-#3*0.5pt]title.east)--([yshift=-#3*0.5pt]title.east-|frame.east) -- ++ (0pt,#3pt) -- ++ (-#3pt,0pt)
        -- ([xshift=-#3pt]frame.south east);
        \draw[kafeihuang,line width=.5pt]
        ([xshift=#3pt]frame.south west)
        -- ([xshift=#3pt,yshift=#3*0.5pt]title.west-|frame.west) - ++ (-#3pt,0pt) -- ++ (-#3pt,-#3pt)
        -- ([yshift=-#3*0.5pt]title.west) ;
        \draw[Bviolet,line width=.5pt]
        ([yshift=#3*0.5pt]title.east)--([xshift=-#3*2pt,yshift=#3*0.5pt]title.east-|frame.east)
        -- ++ (0pt,-#3*2pt)
        -- ++ (#3*2pt,0pt)
        -- (frame.south east);
        \draw[Bviolet,line width=.5pt]
        (frame.south west)
        -- ([yshift=-#3*1.5pt]title.west-|frame.west) -- ++ (#3*2pt,0pt)
        -- ++ (0pt,#3*2pt)
        -- ([yshift=#3*0.5pt]title.west);},
    underlay middle={\draw[kafeihuang,line width=.5pt]
        ([xshift=-#3pt]frame.north east)
        -- ([xshift=-#3pt]frame.south east);
        \draw[kafeihuang,line width=.5pt]
        ([xshift=#3pt]frame.north west)
        -- ([xshift=#3pt]frame.south west);
        \draw[Bviolet,line width=.5pt]
        (frame.north east)
        -- (frame.south east);
        \draw[Bviolet,line width=.5pt]
        (frame.north west)
        -- (frame.south west);},
    underlay last={\draw[kafeihuang,line width=.5pt]
        ([xshift=-#3pt]frame.north east)
        -- ([xshift=-#3pt]frame.south east) - ++ (#3pt,0pt) -- ++ (#3pt,#3pt)
        -- ([yshift=#3pt]frame.south west) - ++ (0pt,-#3pt) -- ++ (#3pt,-#3pt)
        -- ([xshift=#3pt]frame.north west);
        \draw[Bviolet,line width=.5pt]
        (frame.north east)
        -- ([yshift=#3*2pt]frame.south east) -- ++ (-#3*2pt,0pt)
        -- ([xshift=-#3*2pt]frame.south east)
        -- ([xshift=#3*2pt]frame.south west) -- ++ (0pt,#3*2pt)
        -- ([yshift=#3*2pt]frame.south west)
        -- (frame.north west);},
    IfValueTF={#1}{title={#2\VIVID@text{〈#1〉}{ (#1)}}}{title=\VIVID@text{【#2】}{[#2]}},vivid detail,#4}

\definecolor{Ro}{RGB}{217,65,128}
\definecolor{Bla}{RGB}{0,140,210}
\definecolor{Gru}{RGB}{134,150,0}
\definecolor{Ge}{RGB}{186,134,0}
\definecolor{bla}{RGB}{231,231,231}
\definecolor{White}{RGB}{43,58,82}
\DeclareTColorBox{ascolorbox17}{ o m O{gray} O{}}%
{enhanced, colback=bla, colframe=white,
    attach boxed title to top left={xshift=1.5cm,yshift=-\tcboxedtitleheight/2}, fonttitle=\bfseries,varwidth boxed title=0.85\linewidth, coltitle=black, fonttitle=\rmfamily,
    enlarge top by=2mm, enlarge bottom by=2mm, breakable,
    boxed title style={colback=Ro,left=0mm,right=0mm},
    underlay unbroken={
        \draw[fill=Bla, draw=Bla]
        (frame.north west) -- ++ (10mm,0mm) -- ++ (-.5mm,-.5mm) -- ++ (-9mm,0mm) -- ++ (0mm, -9mm) -- ++ (-.5mm,-.5mm) -- cycle;
        \draw[fill=Bla, draw=Bla]
        (frame.south east) -- ++ (-10mm,0mm) -- ++ (.5mm,.5mm) -- ++ (9mm,0mm) -- ++ (0mm, 9mm) -- ++ (.5mm,.5mm) -- cycle;
        \draw[#3, thick] (title.east) -- (frame.north east) -- ([yshift=11mm]frame.south east)-- ++ (-1.2mm,-1.2mm) -- ([xshift=-1.2mm,yshift=1.2mm]frame.south east) -- ++ (-8.6mm,0mm) -- ++ (-1.2mm,-1.2mm) -- (frame.south west) -- ([yshift=-11mm]frame.north west)-- ++ (1.2mm,1.2mm) -- ([xshift=1.2mm,yshift=-1.2mm]frame.north west) -- ++ (8.6mm,0mm) -- ++ (1.2mm,1.2mm) -- (title.west);},
    underlay first={
        \draw[fill=Bviolet, draw=Bviolet]
        (frame.north west) -- ++ (10mm,0mm) -- ++ (-.5mm,-.5mm) -- ++ (-9mm,0mm) -- ++ (0mm, -9mm) -- ++ (-.5mm,-.5mm) -- cycle;
        \draw[#3, thick] (title.east) -- (frame.north east) -- (frame.south east);
        \draw[#3, thick] (frame.south west) -- ([yshift=-11mm]frame.north west)-- ++ (1.2mm,1.2mm) -- ([xshift=1.2mm,yshift=-1.2mm]frame.north west) -- ++ (8.6mm,0mm) -- ++ (1.2mm,1.2mm) -- (title.west);},
    underlay middle={
        \draw[Bviolet, thick] (frame.north east) -- (frame.south east);
        \draw[#3, thick] (frame.north west) -- (frame.south west);},
    underlay last={
        \draw[fill=Bviolet, draw=Bviolet]
        (frame.south east) -- ++ (-10mm,0mm) -- ++ (.5mm,.5mm) -- ++ (9mm,0mm) -- ++ (0mm, 9mm) -- ++ (.5mm,.5mm) -- cycle;
        \draw[#3, thick] (frame.north east) -- ([yshift=11mm]frame.south east)-- ++ (-1.2mm,-1.2mm) -- ([xshift=-1.2mm,yshift=1.2mm]frame.south east) -- ++ (-8.6mm,0mm) -- ++ (-1.2mm,-1.2mm) -- (frame.south west) -- (frame.north west);},
    IfValueTF={#1}{title=#2\VIVID@text{〈#1〉}{ (#1)}}{title=\color{white}#2},vivid detail,#4}

\DeclareTColorBox{ascolorbox19}{ o m O{2} O{}}%
{enhanced, colback=qianhong, colframe=white,
    attach boxed title to top left={xshift=5mm,yshift=-\tcboxedtitleheight/2}, fonttitle=\bfseries,varwidth boxed title=0.85\linewidth, coltitle=Bla, fonttitle=\rmfamily,
    enlarge top by=2mm, enlarge bottom by=2mm, breakable, top=3mm, bottom=3mm,
    boxed title style={colback=white,left=0mm,right=0mm,top=-1mm,bottom=-1mm},
    underlay unbroken={\draw[black!40!white,line width=.5pt]
        (title.east|-frame.north east)--([xshift=-#3pt]frame.north east)
        -- ++ (0,-#3pt);
        \draw[black!40!white,line width=.5pt]
        ([xshift=-#3*4.5pt]frame.north east) -- ++ (0,-#3*3.5pt) -- ++ (#3pt,0);
        \draw[black!40!white,line width=.5pt]
        ([yshift=-#3pt]title.east|-frame.north east)--([yshift=-#3pt,xshift=-#3*6pt]frame.north east);
        \draw[black!40!white,line width=.5pt]
        (title.west|-frame.north west)--([xshift=#3pt]frame.north west)
        -- ([xshift=#3pt,yshift=#3*6pt]frame.south west);
        \draw[black!40!white,line width=.5pt]
        ([yshift=-#3pt]title.west|-frame.north west)--([yshift=-#3pt]frame.north west)
        -- ([yshift=#3pt]frame.south west) -- ++ (#3pt,0);
        \draw[black!40!white,line width=.5pt]
        ([yshift=#3*4.5pt]frame.south west) -- ++ (#3*3.5pt,0) -- ++ (0,-#3pt);
        \draw[black,line width=.5pt]
        ([xshift=-#3pt,yshift=-#3pt]frame.north east) -- ++ (#3pt,0) -- ([yshift=#3pt]frame.south east) -- ([xshift=#3*6pt,yshift=#3pt]frame.south west);
        \draw[black,line width=.5pt]
        ([xshift=-#3*3.5pt,yshift=-#3*3.5pt]frame.north east) -- ++ (0,-#3pt) -- ++ (#3*3.5pt,0);
        \draw[black,line width=.5pt]
        ([xshift=-#3pt,yshift=-#3*6pt]frame.north east) -- ([xshift=-#3pt]frame.south east) -- ([xshift=#3pt]frame.south west) -- ++ (0,#3pt);
        \draw[black,line width=.5pt]
        ([xshift=#3*4.5pt]frame.south west) -- ++ (0,#3*3.5pt) -- ++ (-#3pt,0);
        \fill[Bla,line width=.5pt]
        ([xshift=-#3pt,yshift=-#3pt]frame.north east) -- ++ (0,-#3*2.5pt) -- ++ (-#3*2.5pt,0) -- ++ (0,#3*2.5pt) -- cycle;
        \fill[Bla,line width=.5pt]
        ([xshift=#3pt,yshift=#3pt]frame.south west) -- ++ (0,#3*2.5pt) -- ++ (#3*2.5pt,0) -- ++ (0,-#3*2.5pt) -- cycle;
    },
    underlay first={\draw[black!40!white,line width=.5pt]
        (title.east|-frame.north east)--([xshift=-#3pt]frame.north east)
        -- ++ (0,-#3pt);
        \draw[black!40!white,line width=.5pt]
        ([xshift=-#3*4.5pt]frame.north east) -- ++ (0,-#3*3.5pt) -- ++ (#3pt,0);
        \draw[black!40!white,line width=.5pt]
        ([yshift=-#3pt]title.east|-frame.north east)--([yshift=-#3pt,xshift=-#3*6pt]frame.north east);
        \draw[black!40!white,line width=.5pt]
        (title.west|-frame.north west)--([xshift=#3pt]frame.north west)
        -- ([xshift=#3pt]frame.south west);
        \draw[black!40!white,line width=.5pt]
        ([yshift=-#3pt]title.west|-frame.north west)--([yshift=-#3pt]frame.north west)
        -- (frame.south west);
        \draw[black,line width=.5pt]
        ([xshift=-#3pt,yshift=-#3pt]frame.north east) -- ++ (#3pt,0) -- (frame.south east);
        \draw[black,line width=.5pt]
        ([xshift=-#3*3.5pt,yshift=-#3*3.5pt]frame.north east) -- ++ (0,-#3pt) -- ++ (#3*3.5pt,0);
        \draw[black,line width=.5pt]
        ([xshift=-#3pt,yshift=-#3*6pt]frame.north east) -- ([xshift=-#3pt]frame.south east);
        \fill[Ro,line width=.5pt]
        ([xshift=-#3pt,yshift=-#3pt]frame.north east) -- ++ (0,-#3*2.5pt) -- ++ (-#3*2.5pt,0) -- ++ (0,#3*2.5pt) -- cycle;
    },
    underlay middle={\draw[black!40!white,line width=.5pt]
        (frame.north west)--(frame.south west) ;
        \draw[black!40!white,line width=.5pt]
        ([xshift=#3pt]frame.north west)--([xshift=#3pt]frame.south west) ;
        \draw[black,line width=.5pt]
        (frame.north east)--(frame.south east) ;
        \draw[black,line width=.5pt]
        ([xshift=-#3pt]frame.north east)--([xshift=-#3pt]frame.south east) ;
    },
    underlay last={
        \draw[black!40!white,line width=.5pt]
        ([xshift=#3pt]frame.north west) -- ([xshift=#3pt,yshift=#3*6pt]frame.south west);
        \draw[black!40!white,line width=.5pt]
        (frame.north west) -- ([yshift=#3pt]frame.south west) -- ++ (#3pt,0);
        \draw[black!40!white,line width=.5pt]
        ([yshift=#3*4.5pt]frame.south west) -- ++ (#3*3.5pt,0) -- ++ (0,-#3pt);
        \draw[black,line width=.5pt]
        (frame.north east) -- ([yshift=#3pt]frame.south east) -- ([xshift=#3*6pt,yshift=#3pt]frame.south west);
        \draw[black,line width=.5pt]
        ([xshift=-#3pt]frame.north east) -- ([xshift=-#3pt]frame.south east) -- ([xshift=#3pt]frame.south west) -- ++ (0,#3pt);
        \draw[black,line width=.5pt]
        ([xshift=#3*4.5pt]frame.south west) -- ++ (0,#3*3.5pt) -- ++ (-#3pt,0);
        \fill[fill=Ro,line width=.5pt]
        ([xshift=#3pt,yshift=#3pt]frame.south west) -- ++ (0,#3*2.5pt) -- ++ (#3*2.5pt,0) -- ++ (0,-#3*2.5pt) -- cycle;
    },
    IfValueTF={#1}{title=\VIVID@text{【#2】}{[#2]}\VIVID@text{〈#1〉}{ (#1)}}{title=\VIVID@text{【#2】}{[#2]}},vivid detail,#4}

% ascbox

\definecolor{Jiu}{RGB}{129,0,39}
\definecolor{Kafei}{RGB}{159,36,44}
\definecolor{Juhong}{RGB}{246,76,82}
\definecolor{Lv}{RGB}{23,159,142}
\definecolor{qianlv}{RGB}{199,231,228}
\tcbset{ascbox@ascolorbox/.style={after skip=1.5mm, before skip=2mm,leftright skip=2mm},
    ascboxsizeset@ascolorbox/.style={top=0mm,bottom=0mm,right=-1mm,left=2mm,leftright skip=4mm},
    titleunderline@ascolorbox/.style={underlay pre={\draw[thin,draw=Juhong] ([yshift=.7mm,xshift=3mm]frame.south west) -- ([yshift=.7mm,xshift=20mm]frame.south east);}}}

\tcbset{rectangle@ascboxA/.style={underlay={\fill[Lv] ([xshift=.5mm,yshift=.5mm]frame.#1) -- ++ (-1mm,0mm) -- ++ (0mm,-1mm) -- ++ (1mm,0mm) -- cycle;}},
    rectangle@ascboxA/.default={north east},
    horizontalline@ascboxA/.style={underlay={\draw ([xshift=1mm]frame.#1 west) -- ([xshift=-1mm]frame.#1 east);}},
    horizontalline@ascboxA/.default={north}}

\DeclareTCBox{\ascboxA}{ O{} }%
{enhanced,ascbox@ascolorbox,colframe=white,colback=qianlv,top=-.5mm,bottom=-.5mm,left=1mm,right=1mm,
    rectangle@ascboxA,rectangle@ascboxA={north west},rectangle@ascboxA={south west},rectangle@ascboxA={south east},horizontalline@ascboxA,horizontalline@ascboxA={south},
    #1}

\DeclareTCBox{\ascboxB}{ s O{A} O{} s }%
{empty,ascbox@ascolorbox,ascboxsizeset@ascolorbox,
    before app={%
        \def\shapeA@ascboxB##1{\pathA[thick, Lv!##1!qianlv] ([xshift=-1mm,yshift=-1mm]frame.north west) -- ++ (3mm,0) -- ++ (0,-3mm) -- ++ (-3mm,0) -- cycle;}%
        \def\shapeB@ascboxB##1{\pathB[thick, Lv!##1!Juhong] ([xshift=-2mm]frame.north west) -- ++ (3mm,0) -- ++ (0,-3mm) -- ++ (-3mm,0) -- cycle;}%
        \ifx A#2\def\pathA{\draw}\def\pathB{\draw}%
        \def\firstshape@ascboxB##1{\shapeA@ascboxB{##1}}\def\secondshape@ascboxB##1{\shapeB@ascboxB{##1}}%
        \fi
        \ifx B#2\def\pathA{\fill}\def\pathB{\draw}%
        \def\firstshape@ascboxB##1{\shapeA@ascboxB{##1}}\def\secondshape@ascboxB##1{\shapeB@ascboxB{##1}}%
        \fi
        \ifx C#2\def\pathA{\draw}\def\pathB{\fill}%
        \def\firstshape@ascboxB##1{\shapeB@ascboxB{##1}}\def\secondshape@ascboxB##1{\shapeA@ascboxB{##1}}%
        \fi
        \ifx D#2\def\pathA{\fill}\def\pathB{\fill}%
        \def\firstshape@ascboxB##1{\shapeA@ascboxB{##1}}\def\secondshape@ascboxB##1{\shapeB@ascboxB{##1}}%
        \fi
        \ifx E#2\def\pathA{\fill}\def\pathB{\fill}%
        \def\firstshape@ascboxB##1{\shapeB@ascboxB{##1}}\def\secondshape@ascboxB##1{\shapeA@ascboxB{##1}}%
        \fi
    },
    IfBooleanTF={#4}
    {}{titleunderline@ascolorbox},
    IfBooleanTF={#1}
    {underlay={\firstshape@ascboxB{40}\secondshape@ascboxB{70}}}%
    {underlay={\firstshape@ascboxB{70}\secondshape@ascboxB{40}}},vivid detail,#3}

\DeclareTCBox{\ascboxE}{ s O{A} O{} s }%
{empty,ascbox@ascolorbox,ascboxsizeset@ascolorbox,
before app={%
\def\shapeA@ascboxE##1{\star@ascbox{-.5}{.5}{2mm}\pathA[thick,black!##1!white] (A) -- ($ (AB)!.2!(O) $) -- (B) -- ($ (BC)!.2!(O) $) -- (C) -- ($ (CD)!.2!(O) $) -- (D) -- ($ (DE)!.2!(O) $) -- (E) -- ($ (EA)!.2!(O) $) -- cycle;}%
\def\shapeB@ascboxE##1{\star@ascbox{.5}{-1}{1.5mm}\pathB[thick,black!##1!white] (A) -- ($ (AB)!.2!(O) $) -- (B) -- ($ (BC)!.2!(O) $) -- (C) -- ($ (CD)!.2!(O) $) -- (D) -- ($ (DE)!.2!(O) $) -- (E) -- ($ (EA)!.2!(O) $) -- cycle;}%
\ifx A#2\def\pathA{\draw}\def\pathB{\draw}%
\def\firstshape@ascboxE##1{\shapeA@ascboxE{##1}}\def\secondshape@ascboxE##1{\shapeB@ascboxE{##1}}%
\fi%
\ifx B#2\def\pathA{\filldraw}\def\pathB{\draw}%
\def\firstshape@ascboxE##1{\shapeA@ascboxE{##1}}\def\secondshape@ascboxE##1{\shapeB@ascboxE{##1}}%
\fi%
\ifx C#2\def\pathA{\draw}\def\pathB{\filldraw}%
\def\firstshape@ascboxE##1{\shapeA@ascboxE{##1}}\def\secondshape@ascboxE##1{\shapeB@ascboxE{##1}}%
\fi%
\ifx D#2\def\pathA{\filldraw}\def\pathB{\filldraw}%
\def\firstshape@ascboxE##1{\shapeA@ascboxE{##1}}\def\secondshape@ascboxE##1{\shapeB@ascboxE{##1}}%
\fi%
\ifx E#2\def\pathA{\filldraw}\def\pathB{\filldraw}%
\def\firstshape@ascboxE##1{\shapeB@ascboxE{##1}}\def\secondshape@ascboxE##1{\shapeA@ascboxE{##1}}%
\fi%
},
IfBooleanTF={#4}%
{}{titleunderline@ascolorbox},
IfBooleanTF={#1}%
{underlay={\firstshape@ascboxE{40}\secondshape@ascboxE{70}}}%
{underlay={\firstshape@ascboxE{70}\secondshape@ascboxE{40}}},vivid detail,#3}

\newcommand{\star@ascbox}[3]{\coordinate (O) at ([xshift=#1mm,yshift=#2mm]frame.west);
    \coordinate (A) at ($ (O) + (90:#3) $);
    \coordinate (B) at ($ (O) + (162:#3) $);
    \coordinate (C) at ($ (O) + (234:#3) $);
    \coordinate (D) at ($ (O) + (306:#3) $);
    \coordinate (E) at ($ (O) + (18:#3) $);
    \coordinate (AB) at ($ (A)!.5!(B) $);
    \coordinate (BC) at ($ (B)!.5!(C) $);
    \coordinate (CD) at ($ (C)!.5!(D) $);
    \coordinate (DE) at ($ (D)!.5!(E) $);
    \coordinate (EA) at ($ (E)!.5!(A) $);
}

\DeclareTCBox{\ascboxJ}{ s O{A} O{} s }%
{empty,ascbox@ascolorbox,ascboxsizeset@ascolorbox,
    before app={%
        \def\shapeA@ascboxJ##1{\pathA[black!##1!white] ([xshift=-2mm,yshift=-2.3mm]frame.west) rectangle ++ (1.5mm,1mm);}%
        \def\shapeB@ascboxJ##1{\pathB[black!##1!white] ([xshift=-2mm,yshift=-.7mm]frame.west) rectangle ++ (3mm,1mm);}%
        \def\shapeC@ascboxJ##1{\pathC[black!##1!white] ([xshift=-2mm,yshift=.9mm]frame.west) rectangle ++ (4.5mm,1mm);}%
        \ifx A#2\def\pathA{\draw}\def\pathB{\draw}\def\pathC{\draw}\fi%
        \ifx B#2\def\pathA{\filldraw}\def\pathB{\draw}\def\pathC{\draw}\fi%
        \ifx C#2\def\pathA{\draw}\def\pathB{\filldraw}\def\pathC{\draw}\fi%
        \ifx D#2\def\pathA{\draw}\def\pathB{\draw}\def\pathC{\filldraw}\fi%
        \ifx E#2\def\pathA{\filldraw}\def\pathB{\filldraw}\def\pathC{\draw}\fi%
        \ifx F#2\def\pathA{\filldraw}\def\pathB{\draw}\def\pathC{\filldraw}\fi%
        \ifx G#2\def\pathA{\draw}\def\pathB{\filldraw}\def\pathC{\filldraw}\fi%
        \ifx H#2\def\pathA{\filldraw}\def\pathB{\filldraw}\def\pathC{\filldraw}\fi%
    },
    IfBooleanTF={#4}%
    {}{titleunderline@ascolorbox},
    IfBooleanTF={#1}%
    {underlay={\shapeA@ascboxJ{20}\shapeB@ascboxJ{45}\shapeC@ascboxJ{70}}}%
    {underlay={\shapeA@ascboxJ{70}\shapeB@ascboxJ{45}\shapeC@ascboxJ{20}}},vivid detail,#3}

\definecolor{Green}{RGB}{0, 128, 0}
\newcommand{\cmt}{\noindent\hspace{-0.25em}\textcolor{cyan}{\ding{226}} \hspace{0.2em}}
\newcommand{\sol}{\noindent\hspace{-0.12em}\textcolor{cyan}{\ding{45}} \hspace{0.2em}}
\newcommand{\solc}{\noindent\hspace{-0.12em}\textcolor{cyan}{\ding{45}} \hspace{0.2em}}

%问题环境定制
\newcounter{question}[section]
\renewcommand{\thequestion}{\arabic{section}.\arabic{question}}
\newcommand{\questions}[1]{%
    \refstepcounter{question}
    \noindent{\textcolor{magenta}{\textsf{\textbf{\VIVID@text{问题}{Question} \thequestion }}} \hspace*{1pt} #1 %
}}

% Terminal styles share geometry and token colours.
\lstdefinestyle{vivid-terminal}{
  language=Python,frame=none,mathescape,numbers=none,breaklines=true,
  columns=fixed,basewidth=.5em,tabsize=4,showspaces=false,showstringspaces=false,
  keywordstyle=\small\ttfamily\bfseries\color{orange},
  morekeywords={Out,In,maketitle,pip,matplotlib,pandas,numpy,np,dtype}}
\lstdefinestyle{vivid-dark}{
  style=vivid-terminal,basicstyle=\small\ttfamily\bfseries\color{white},
  emphstyle=\color{white},stringstyle=\color{white},commentstyle=\color{cyan!30}}
\lstdefinestyle{python2}{style=vivid-dark,backgroundcolor=\color{mlblue3}}
\lstdefinestyle{python3}{style=vivid-dark,backgroundcolor=\color{macosbox@bgdark}}
\lstdefinestyle{python4}{
  style=vivid-terminal,backgroundcolor=\color{macosbox@bg},
  emphstyle=\small\ttfamily\bfseries\color{frenchplum},
  stringstyle=\small\ttfamily\bfseries\color{magenta},
  commentstyle=\small\ttfamily\bfseries\color{cyan}}
\lstdefinestyle{pythonx}{
  style=vivid-dark,emph={main,Pool},emphstyle=\color{orange},
  keywordstyle=\color{cyan},backgroundcolor=\color{black}}
\definecolor{gptc1}{RGB}{52, 53, 64}
\newtcolorbox{gptbox}[1][]{%
    enhanced,
    adjusted title,
    toptitle=1mm,
    bottomtitle=1mm,
    colback=black,
    coltitle=black,
    boxrule=.5mm,
    boxrule=0mm,
    title= \textbf{\ttfamily \color{white} #1 \hspace*{\fill} \textbf{\ttfamily \VIVID@text{复制代码}{Copy code}}}
}

\lstdefinestyle{linux}{
    language = sh , % 语言选Python
    frame=b,
    aboveskip=3mm,
    belowskip=3mm,
    showstringspaces=false,
    columns=flexible,
    framerule=1pt,
    rulecolor=\color{black!35},
    backgroundcolor=\color{gray!5},
    basicstyle={\small\ttfamily},
    numbers=left,
    numberstyle=\tiny\color{black},
    comment=[l]{\#},
    commentstyle=\color{green!60},
    stringstyle=\color{blue},
    breaklines=true,
    breakatwhitespace=true,
    tabsize=3,
    morekeywords={bind-utils},
    classoffset=0,
    morekeywords={root@localhost,},keywordstyle=\color{orange},
    classoffset=1,
    morekeywords={yum,bind-utils},keywordstyle=\color{blue},
    classoffset=0,
}

\tcbset{
    myexample/.style={
        enhanced,
        width=\linewidth,
        colback=white, % 背景颜色 red!5!white
        colframe=gray!20, % 外框的颜色
        fonttitle=\bfseries,
        breakable,
        arc=2pt,
        drop shadow={gray!15,opacity=1},
        titlerule=0pt,
        title style={fill=white},
        coltitle=gray,
        drop shadow,
        highlight math style={reset,colback=white,colframe=black}
    }
}
\newtcolorbox{sBox}{myexample}

\DeclareTColorBox{ascolorbox102}{ o m O{.8} O{} }%
{enhanced, interior hidden, colframe=white,height=0cm,
    attach boxed title to top left={xshift=6mm,yshift*=-1.5mm}, fonttitle=\rmfamily, coltitle=black,
    , left=1mm, right=1mm,breakable,top=0mm,
    boxed title style={empty,left=-2mm,right=-2mm},
    underlay unbroken and last={\draw[lanhei,line width=#3pt]
        (frame.south west) -- (frame.south east);
        \draw[Jiuhong,line width=1pt, dotted]
        ([yshift=3pt]frame.south west) -- ([yshift=3pt]frame.south east);
    },
    IfValueTF={#1}{title=#2\VIVID@text{〈#1〉}{ (#1)}}{title=\color{lanhei}#2},#4}

\DeclareTColorBox{ascolorbox101}{ o m O{.8} O{} }%
{enhanced, interior hidden, colframe=white,leftright skip=1mm,
    attach boxed title to top left={xshift=6mm,yshift*=-1.5mm}, fonttitle=\rmfamily, coltitle=black,height=0cm,
    , left=1mm, right=1mm,breakable,top=0mm,
    boxed title style={empty,left=-2mm,right=-2mm},
    underlay unbroken and first={\draw[Jiuhong,line width=1pt, dotted]
        ([xshift=3pt,yshift=-3pt]title.east) -- ([yshift=-3pt]title.east-|frame.east);
        \draw[lanhei,line width=#3pt]
        (title.east) -- (title.east-|frame.east);
        \draw[black!40!white,line width=1pt, dotted]
        ([xshift=-3pt,yshift=-3pt]title.west) -- ([yshift=-3pt]title.west-|frame.west);
        \draw[black,line width=#3pt]
        (title.west) -- (title.west-|frame.west);
    },
    IfValueTF={#1}{title=\VIVID@text{【#2】}{[#2]}\VIVID@text{〈#1〉}{ (#1)}}{title=\color{lanhei}\VIVID@text{【#2】}{[#2]}},#4}

\newcommand{\hdrule}[1]{\begin{ascolorbox101}{#1}\end{ascolorbox101}}
\newcommand{\btrule}[1]{\begin{ascolorbox102}{#1}\end{ascolorbox102}}

\newtcolorbox{mycmd2}[1]{colback=black,
    colupper=white,
    colback=mlblue3,
    frame style={opacity=0.25},
    colframe=mlblue3,
    center title,
    left = 2pt,
    width=\linewidth,
    listing only,
    drop shadow,
    right = 2pt,
    top = 1mm,
    boxsep =1pt,
    arc=2pt,
    fonttitle=\small\ttfamily\bfseries,
    title ={\faCode \hspace*{\fill} #1 \hspace*{\fill}\faRemove\\\VIVID@text{文件(F)\quad 动作(A)\quad 编辑(E)\quad 查看(V)\quad 帮助(H)}{File\quad Actions\quad Edit\quad View\quad Help}\hspace*{\fill}},
    listing options={style=tcblatex,language=sh},}

\definecolor{macosbox@top}{RGB}{237,237,237}
\definecolor{macosbox@bot}{RGB}{189,189,189}
\definecolor{macosbox@bord}{RGB}{182,176,176}
\definecolor{macosbox@bg}{RGB}{240,240,240}
\definecolor{macosbox@bgdark}{RGB}{55,56,58}
\definecolor{macosbox@borddark}{RGB}{13,13,15}
\definecolor{macosbox@topdark}{RGB}{96,96,98}
\definecolor{macosbox@botdark}{RGB}{44,45,47}

\tcbset{vivid terminal/.style n args={3}{
  enhanced,colupper=#1,coltitle=#1,colback=macosbox@bg#2,boxrule=0mm,
  frame style={draw=macosbox@bord#2,fill=macosbox@bord#2},
  title style={top color=macosbox@top#2,bottom color=macosbox@bot#2},
  vivid shadow=black,title={%
    \textcolor[RGB]{236,96,92}{\faCircle}
    \textcolor[RGB]{247,188,44}{\faCircle}
    \textcolor[RGB]{88,204,65}{\faCircle}%
    \hspace*{\fill}\hspace*{-10mm}\texttt{#3}\hspace*{\fill}}}}
\newtcolorbox{macbox}[2][]{vivid terminal={black}{}{#2},#1}
\newtcolorbox{macboxd}[2][]{vivid terminal={white}{dark}{#2},#1}

% Optional Pygments backend for existing documents. Keep the same code
% body and line selection in both modes: vividcode[4,8]{python}.
\ifdefstring{\VIVID@cod}{minted}{
  \RequirePackage{minted}
  \BeforeBeginEnvironment{minted}{\begin{mdframed}[
    backgroundcolor=gray!5,hidealllines=true,innerrightmargin=0pt,
    skipabove=2pt,leftmargin=3mm,innerbottommargin=0pt]}
  \AfterEndEnvironment{minted}{\end{mdframed}}
  \setminted{breaklines,breakanywhere,escapeinside=||,linenos=true,
    framesep=3pt,frame=bottomline,framerule=2pt,rulecolor=\color{black!35},
    highlightcolor=green!30,style=emacs}
  \setminted[vim]{highlightcolor=orange!10,style=colorful}
  \setminted[shell]{bgcolor=blue!10,breakautoindent=false,framesep=1pt,framerule=1pt,style=default}
  \newenvironment{vividcode}[2][]{%
    \VerbatimEnvironment
    \ifblank{#1}{\begin{minted}{#2}}%
      {\begin{minted}[highlightcolor=cyan!40,highlightlines={#1}]{#2}}%
  }{\end{minted}}
}{
  \lstdefinelanguage{VividNginx}{
    morekeywords={worker_processes,events,http,server,listen,worker_connections,
      include,keepalive_timeout,server_name,error_page},morecomment=[l]{\#}}
  \lstdefinestyle{vivid-python}{language=Python}
  \lstdefinestyle{vivid-shell}{language=sh,backgroundcolor=\color{blue!10},framerule=1pt}
  \lstdefinestyle{vivid-nginx}{language=VividNginx}
  \lstdefinestyle{vivid-vim}{language={}}
  \lstdefinestyle{vivid-java}{language=Java}
  \lstdefinestyle{vivid-html}{language=HTML}
  \lstdefinestyle{vivid-javascript}{language={},morekeywords={const,let,var,function,return,if,else}}
  \newcommand{\VIVID@lineNumber}[1]{%
    \normalfont\footnotesize\color{black}#1%
    \@for\VIVID@line:=\VIVID@highlights\do{%
      \ifnum\VIVID@line=\value{lstnumber}\relax
        \rlap{\kern\lst@numbersep\color{cyan!40}\rule[-\dp\strutbox]{\linewidth}{\baselineskip}}%
      \fi}}
  \lstnewenvironment{vividcode}[2][]{%
    \def\VIVID@highlights{#1}%
    \lstset{basicstyle=\ttfamily,numbers=left,numberstyle=\VIVID@lineNumber,
      xleftmargin=8mm,numbersep=5pt,firstnumber=1,columns=fullflexible,
      keepspaces=true,showstringspaces=false,breakatwhitespace=false,
      frame=b,framerule=2pt,framesep=3pt,rulecolor=\color{black!35},
      backgroundcolor=\color{gray!5},keywordstyle=\color{magenta!80!blue},
      commentstyle=\color{green!55!black},stringstyle=\color{red!80!black},
      style=vivid-#2}%
  }{}
}

\newtcolorbox{warning}[1][]{%
	enhanced jigsaw,
	breakable,
	borderline west={1.5pt}{0pt}{mred},
	sharp corners,
	boxrule=0pt,
	fonttitle={\small\bfseries},
	coltitle={black},
	title={{\color{mred} \faExclamationTriangle} \VIVID@text{警告：}{Warning:}\ },
	colbacktitle=mlred,
	colback=bg,
	left=2mm,
	right=2mm,
	#1}

% Ornamental frame
\definecolor{framegolden}{HTML}{455a64} % 控制外框颜色
\definecolor{framegray}{HTML}{e0e0e0} % 控制填充颜色
\newdimen\ys@frame@linewidth
\newdimen\ys@frame@radius
\newdimen\ys@frame@sep
\def\ys@frame@fill@opacity{0.2}

\pgfdeclarehorizontalshading{ys@fade@circle}{500bp}
{color(0bp)=(pgftransparent!100); color(25bp)=(pgftransparent!100);
color(45bp)=(pgftransparent!0); color(55bp)=(pgftransparent!0);
color(75bp)=(pgftransparent!100); color(100bp)=(pgftransparent!100)}
\pgfdeclarefading{ys circle}{\pgfuseshading{ys@fade@circle}}

\def\ys@frame@star@list@t{%
  -0.7071\ys@frame@radius+0.2133\ys@frame@sep/%
    -0.7071\ys@frame@radius+0.2133\ys@frame@sep/%
    frame.north east,%
  0.7071\ys@frame@radius-0.2133\ys@frame@sep/%
    -0.7071\ys@frame@radius+0.2133\ys@frame@sep/%
    frame.north west}
\def\ys@frame@star@list@b{%
  0.7071\ys@frame@radius-0.2133\ys@frame@sep/%
    0.7071\ys@frame@radius-0.2133\ys@frame@sep/%
    frame.south west,%
  -0.7071\ys@frame@radius+0.2133\ys@frame@sep/%
    0.7071\ys@frame@radius-0.2133\ys@frame@sep/%
    frame.south east}
\edef\ys@frame@star@list{\ys@frame@star@list@t,\ys@frame@star@list@b}

%region outer
\def\ys@frame@remove@middleline#1#2{}
\def\ys@frame@draw@middleline#1#2{%
  \clip ([xshift=-\ys@frame@linewidth,#1]frame.north west)--
        ([xshift=\ys@frame@linewidth,#1]frame.north east)--
        ([xshift=\ys@frame@linewidth,#2]frame.south east)--
        ([xshift=-\ys@frame@linewidth,#2]frame.south west)--cycle;}
\def\ys@frame@unbrokenouter{%
  \path[draw=framegolden,fill=framegray,fill opacity=\ys@frame@fill@opacity,line width=\ys@frame@linewidth]
    ([xshift=\ys@frame@radius]frame.north west)--([xshift=-\ys@frame@radius]frame.north east)
    arc(-180:-90:\ys@frame@radius)--
    ([yshift=-\ys@frame@radius]frame.north east)--([yshift=\ys@frame@radius]frame.south east)
    arc(90:180:\ys@frame@radius)--
    ([xshift=-\ys@frame@radius]frame.south east)--([xshift=\ys@frame@radius]frame.south west)
    arc(0:90:\ys@frame@radius)--
    ([yshift=\ys@frame@radius]frame.south west)--([yshift=-\ys@frame@radius]frame.north west)
    arc(-90:0:\ys@frame@radius)--cycle;}
\def\ys@frame@firstouter{%
  \ys@frame@remove@middleline{yshift=.5\ys@frame@linewidth}{yshift=.7\ys@frame@linewidth}%
  \path[draw=framegolden,fill=framegray,fill opacity=\ys@frame@fill@opacity,line width=\ys@frame@linewidth]
    ([xshift=\ys@frame@radius]frame.north west)--([xshift=-\ys@frame@radius]frame.north east)
    arc(-180:-90:\ys@frame@radius)--
    ([yshift=-\ys@frame@radius]frame.north east)--
    (frame.south east)--
    (frame.south west)--
    ([yshift=-\ys@frame@radius]frame.north west)
    arc(-90:0:\ys@frame@radius)--cycle;}
\def\ys@frame@middleouter{%
  \ys@frame@remove@middleline{yshift=-.7\ys@frame@linewidth}{yshift=.7\ys@frame@linewidth}%
  \path[draw=framegolden,fill=framegray,fill opacity=\ys@frame@fill@opacity,line width=\ys@frame@linewidth]
    (frame.north west)--(frame.north east)--(frame.south east)--
    (frame.south west)--cycle;}
\def\ys@frame@lastouter{%
  \ys@frame@remove@middleline{yshift=-.7\ys@frame@linewidth}{yshift=-.5\ys@frame@linewidth}%
  \path[draw=framegolden,fill=framegray,fill opacity=\ys@frame@fill@opacity,line width=\ys@frame@linewidth]
    (frame.north west)--(frame.north east)--
    ([yshift=\ys@frame@radius]frame.south east)
    arc(90:180:\ys@frame@radius)--
    ([xshift=-\ys@frame@radius]frame.south east)--([xshift=\ys@frame@radius]frame.south west)
    arc(0:90:\ys@frame@radius)--
    ([yshift=\ys@frame@radius]frame.south west)--
    (frame.north west)--cycle;}
%endregion
%region inner
\def\ys@frame@unbrokeninner{%
\path[draw=framegolden,line width=.5\ys@frame@linewidth,line cap=round]
([xshift=\ys@frame@radius+2\ys@frame@linewidth,yshift=-\ys@frame@sep]frame.north west)
  --([xshift=\ys@frame@radius+5\ys@frame@linewidth,yshift=-\ys@frame@sep]frame.north west) --++(45:2\ys@frame@linewidth)--++(-45:2\ys@frame@linewidth)
  ([xshift=\ys@frame@radius+6\ys@frame@linewidth,yshift=-\ys@frame@sep]frame.north west)--++(-45:2\ys@frame@linewidth)--++(45:2\ys@frame@linewidth) %第一节
  --([xshift=-\ys@frame@radius-8.828\ys@frame@linewidth,yshift=-\ys@frame@sep]frame.north east)--++(-45:2\ys@frame@linewidth)--++(45:2\ys@frame@linewidth)
  ([xshift=-\ys@frame@radius-7.828\ys@frame@linewidth,yshift=-\ys@frame@sep]frame.north east)--++(45:2\ys@frame@linewidth)--++(-45:2\ys@frame@linewidth) %第二节
  --([xshift=-\ys@frame@radius-2\ys@frame@linewidth,yshift=-\ys@frame@sep]frame.north east)
  %%
([yshift=-\ys@frame@radius-2\ys@frame@linewidth,xshift=-\ys@frame@sep]frame.north east)
--([yshift=-\ys@frame@radius-5\ys@frame@linewidth,xshift=-\ys@frame@sep]frame.north east) --++(-135:2\ys@frame@linewidth)--++(-45:2\ys@frame@linewidth)
([yshift=-\ys@frame@radius-6\ys@frame@linewidth,xshift=-\ys@frame@sep]frame.north east)--++(-45:2\ys@frame@linewidth)--++(-135:2\ys@frame@linewidth) %第一节
--([yshift=\ys@frame@radius+8.828\ys@frame@linewidth,xshift=-\ys@frame@sep]frame.south east)--++(-45:2\ys@frame@linewidth)--++(-135:2\ys@frame@linewidth)
([yshift=\ys@frame@radius+7.828\ys@frame@linewidth,xshift=-\ys@frame@sep]frame.south east)--++(-135:2\ys@frame@linewidth)--++(-45:2\ys@frame@linewidth) %第二节
%
  --([yshift=\ys@frame@radius+2\ys@frame@linewidth,xshift=-\ys@frame@sep]frame.south east)
%
([xshift=\ys@frame@radius+2\ys@frame@linewidth,yshift=\ys@frame@sep]frame.south west)
--([xshift=\ys@frame@radius+5\ys@frame@linewidth,yshift=\ys@frame@sep]frame.south west) --++(-45:2\ys@frame@linewidth)--++(45:2\ys@frame@linewidth)
([xshift=\ys@frame@radius+6\ys@frame@linewidth,yshift=\ys@frame@sep]frame.south west)--++(45:2\ys@frame@linewidth)--++(-45:2\ys@frame@linewidth) %第一节
--([xshift=-\ys@frame@radius-8.828\ys@frame@linewidth,yshift=\ys@frame@sep]frame.south east)--++(45:2\ys@frame@linewidth)--++(-45:2\ys@frame@linewidth)
([xshift=-\ys@frame@radius-7.828\ys@frame@linewidth,yshift=\ys@frame@sep]frame.south east)--++(-45:2\ys@frame@linewidth)--++(45:2\ys@frame@linewidth) %第二节
  --([xshift=-\ys@frame@radius-2\ys@frame@linewidth,yshift=\ys@frame@sep]frame.south east)
%
([yshift=-\ys@frame@radius-2\ys@frame@linewidth,xshift=\ys@frame@sep]frame.north west)
--([yshift=-\ys@frame@radius-5\ys@frame@linewidth,xshift=\ys@frame@sep]frame.north west) --++(-45:2\ys@frame@linewidth)--++(-135:2\ys@frame@linewidth)
([yshift=-\ys@frame@radius-6\ys@frame@linewidth,xshift=\ys@frame@sep]frame.north west)--++(-135:2\ys@frame@linewidth)--++(-45:2\ys@frame@linewidth) %第一节
--([yshift=\ys@frame@radius+8.828\ys@frame@linewidth,xshift=\ys@frame@sep]frame.south west)--++(-135:2\ys@frame@linewidth)--++(-45:2\ys@frame@linewidth)
([yshift=\ys@frame@radius+7.828\ys@frame@linewidth,xshift=\ys@frame@sep]frame.south west)--++(-45:2\ys@frame@linewidth)--++(-135:2\ys@frame@linewidth) %第二节
  --([yshift=\ys@frame@radius+2\ys@frame@linewidth,xshift=\ys@frame@sep]frame.south west);}
\def\ys@frame@firstinner{%
  \path[draw=framegolden,line width=.5\ys@frame@linewidth,line cap=round]
  ([xshift=\ys@frame@radius+2\ys@frame@linewidth,yshift=-\ys@frame@sep]frame.north west)
  --([xshift=\ys@frame@radius+5\ys@frame@linewidth,yshift=-\ys@frame@sep]frame.north west) --++(45:2\ys@frame@linewidth)--++(-45:2\ys@frame@linewidth)
  ([xshift=\ys@frame@radius+6\ys@frame@linewidth,yshift=-\ys@frame@sep]frame.north west)--++(-45:2\ys@frame@linewidth)--++(45:2\ys@frame@linewidth) %第一节
  --([xshift=-\ys@frame@radius-8.828\ys@frame@linewidth,yshift=-\ys@frame@sep]frame.north east)--++(-45:2\ys@frame@linewidth)--++(45:2\ys@frame@linewidth)
  ([xshift=-\ys@frame@radius-7.828\ys@frame@linewidth,yshift=-\ys@frame@sep]frame.north east)--++(45:2\ys@frame@linewidth)--++(-45:2\ys@frame@linewidth) %第二节
  --([xshift=-\ys@frame@radius-2\ys@frame@linewidth,yshift=-\ys@frame@sep]frame.north east)
  %%
([yshift=-\ys@frame@radius-2\ys@frame@linewidth,xshift=-\ys@frame@sep]frame.north east)
--([yshift=-\ys@frame@radius-5\ys@frame@linewidth,xshift=-\ys@frame@sep]frame.north east) --++(-135:2\ys@frame@linewidth)--++(-45:2\ys@frame@linewidth)
([yshift=-\ys@frame@radius-6\ys@frame@linewidth,xshift=-\ys@frame@sep]frame.north east)--++(-45:2\ys@frame@linewidth)--++(-135:2\ys@frame@linewidth) %第一节
--([xshift=-\ys@frame@sep]frame.south east)

        ([yshift=-\ys@frame@radius-2\ys@frame@linewidth,xshift=\ys@frame@sep]frame.north west)
        --([yshift=-\ys@frame@radius-5\ys@frame@linewidth,xshift=\ys@frame@sep]frame.north west) --++(-45:2\ys@frame@linewidth)--++(-135:2\ys@frame@linewidth)
        ([yshift=-\ys@frame@radius-6\ys@frame@linewidth,xshift=\ys@frame@sep]frame.north west)--++(-135:2\ys@frame@linewidth)--++(-45:2\ys@frame@linewidth) %第一节
          --([xshift=\ys@frame@sep]frame.south west);}
\def\ys@frame@middleinner{%
  \path[draw=framegolden,line width=.5\ys@frame@linewidth,line cap=round]
    ([xshift=-\ys@frame@sep]frame.north east)--([xshift=-\ys@frame@sep]frame.south east)
    ([xshift=\ys@frame@sep]frame.north west)--([xshift=\ys@frame@sep]frame.south west);}
\def\ys@frame@lastinner{%
  \path[draw=framegolden,line width=.5\ys@frame@linewidth,line cap=round]
    ([xshift=-\ys@frame@sep]frame.north east)
    --([yshift=\ys@frame@radius+8.828\ys@frame@linewidth,xshift=-\ys@frame@sep]frame.south east)--++(-45:2\ys@frame@linewidth)--++(-135:2\ys@frame@linewidth)
    ([yshift=\ys@frame@radius+7.828\ys@frame@linewidth,xshift=-\ys@frame@sep]frame.south east)--++(-135:2\ys@frame@linewidth)--++(-45:2\ys@frame@linewidth) %第二节
    %
      --([yshift=\ys@frame@radius+2\ys@frame@linewidth,xshift=-\ys@frame@sep]frame.south east)
%
    ([xshift=\ys@frame@radius+2\ys@frame@linewidth,yshift=\ys@frame@sep]frame.south west)
    --([xshift=\ys@frame@radius+5\ys@frame@linewidth,yshift=\ys@frame@sep]frame.south west) --++(-45:2\ys@frame@linewidth)--++(45:2\ys@frame@linewidth)
    ([xshift=\ys@frame@radius+6\ys@frame@linewidth,yshift=\ys@frame@sep]frame.south west)--++(45:2\ys@frame@linewidth)--++(-45:2\ys@frame@linewidth) %第一节
    --([xshift=-\ys@frame@radius-8.828\ys@frame@linewidth,yshift=\ys@frame@sep]frame.south east)--++(45:2\ys@frame@linewidth)--++(-45:2\ys@frame@linewidth)
    ([xshift=-\ys@frame@radius-7.828\ys@frame@linewidth,yshift=\ys@frame@sep]frame.south east)--++(-45:2\ys@frame@linewidth)--++(45:2\ys@frame@linewidth) %第二节
      --([xshift=-\ys@frame@radius-2\ys@frame@linewidth,yshift=\ys@frame@sep]frame.south east)
%
    ([xshift=\ys@frame@sep]frame.north west)
    --([yshift=\ys@frame@radius+8.828\ys@frame@linewidth,xshift=\ys@frame@sep]frame.south west)--++(-135:2\ys@frame@linewidth)--++(-45:2\ys@frame@linewidth)
    ([yshift=\ys@frame@radius+7.828\ys@frame@linewidth,xshift=\ys@frame@sep]frame.south west)--++(-45:2\ys@frame@linewidth)--++(-135:2\ys@frame@linewidth) %第二节
      --([yshift=\ys@frame@radius+2\ys@frame@linewidth,xshift=\ys@frame@sep]frame.south west);}
%endregion
%region corner
\def\ys@frame@unbrokencorner{%
  \path[draw=framegolden,line width=1.5\ys@frame@linewidth,line cap=round]
    ([xshift=\ys@frame@radius-2.7\ys@frame@linewidth,yshift=-\ys@frame@sep]frame.north west)
      --([xshift=\ys@frame@sep,yshift=-\ys@frame@sep]frame.north west)
      --([xshift=\ys@frame@sep,yshift=-\ys@frame@radius+2.7\ys@frame@linewidth]frame.north west)
    ([xshift=-\ys@frame@radius+2.7\ys@frame@linewidth,yshift=-\ys@frame@sep]frame.north east)
      --([xshift=-\ys@frame@sep,yshift=-\ys@frame@sep]frame.north east)
      --([xshift=-\ys@frame@sep,yshift=-\ys@frame@radius+2.7\ys@frame@linewidth]frame.north east)
    ([xshift=-\ys@frame@radius+2.7\ys@frame@linewidth,yshift=\ys@frame@sep]frame.south east)
      --([xshift=-\ys@frame@sep,yshift=\ys@frame@sep]frame.south east)
      --([xshift=-\ys@frame@sep,yshift=\ys@frame@radius-2.7\ys@frame@linewidth]frame.south east)
    ([xshift=\ys@frame@radius-2.7\ys@frame@linewidth,yshift=\ys@frame@sep]frame.south west)
      --([xshift=\ys@frame@sep,yshift=\ys@frame@sep]frame.south west)
      --([xshift=\ys@frame@sep,yshift=\ys@frame@radius-2.7\ys@frame@linewidth]frame.south west);}
\def\ys@frame@firstcorner{%
  \path[draw=framegolden,line width=1.5\ys@frame@linewidth,line cap=round]
    ([xshift=\ys@frame@radius-2.7\ys@frame@linewidth,yshift=-\ys@frame@sep]frame.north west)
      --([xshift=\ys@frame@sep,yshift=-\ys@frame@sep]frame.north west)
      --([xshift=\ys@frame@sep,yshift=-\ys@frame@radius+2.7\ys@frame@linewidth]frame.north west)
    ([xshift=-\ys@frame@radius+2.7\ys@frame@linewidth,yshift=-\ys@frame@sep]frame.north east)
      --([xshift=-\ys@frame@sep,yshift=-\ys@frame@sep]frame.north east)
      --([xshift=-\ys@frame@sep,yshift=-\ys@frame@radius+2.7\ys@frame@linewidth]frame.north east);}

\def\ys@frame@lastcorner{%
  \path[draw=framegolden,line width=1.5\ys@frame@linewidth,line cap=round]
    ([xshift=-\ys@frame@radius+2.7\ys@frame@linewidth,yshift=\ys@frame@sep]frame.south east)
      --([xshift=-\ys@frame@sep,yshift=\ys@frame@sep]frame.south east)
      --([xshift=-\ys@frame@sep,yshift=\ys@frame@radius-2.7\ys@frame@linewidth]frame.south east)
    ([xshift=\ys@frame@radius-2.7\ys@frame@linewidth,yshift=\ys@frame@sep]frame.south west)
      --([xshift=\ys@frame@sep,yshift=\ys@frame@sep]frame.south west)
      --([xshift=\ys@frame@sep,yshift=\ys@frame@radius-2.7\ys@frame@linewidth]frame.south west);}
%endregion
\def\ys@frame@star#1#2#3{%
  \begin{scope}[shift={([xshift=#1,yshift=#2]#3)},scale=\ys@frame@ratio*0.1]
    \path[draw=framegolden,fill=white,
      line width=.7\ys@frame@linewidth,line join=round]
      (1,1)..controls(0.3,0.5) and (-0.3,0.5)..
      (-1,1)..controls(-0.5,0.3) and (-0.5,-0.3)..
      (-1,-1)..controls(-0.3,-0.5) and (0.3,-0.5)..
      (1,-1)..controls(0.5,-0.3) and (0.5,0.3)..(1,1)--cycle;
    \path[scale=0.45,fill=framegolden,line join=round]
      (1,1)..controls(0.3,0.7) and (-0.3,0.7)..
      (-1,1)..controls(-0.7,0.3) and (-0.7,-0.3)..
      (-1,-1)..controls(-0.3,-0.7) and (0.3,-0.7)..
      (1,-1)..controls(0.7,-0.3) and (0.7,0.3)..(1,1)--cycle;
  \end{scope}}
\def\ys@unbroken{%
  \ys@frame@unbrokenouter
  \foreach \ii/\jj/\kk in \ys@frame@star@list {\ys@frame@star{\ii}{\jj}{\kk}}%
  \ys@frame@unbrokeninner\ys@frame@unbrokencorner}
\def\ys@first{%
  \ys@frame@firstouter
  \foreach \ii/\jj/\kk in \ys@frame@star@list@t {\ys@frame@star{\ii}{\jj}{\kk}}%
  \ys@frame@firstinner\ys@frame@firstcorner}
\def\ys@frame@segmentation{%
  \draw[color=framegolden,path fading=ys circle]
    ([xshift=5\ys@frame@radius]segmentation.west) to[ornament=88]
    ([xshift=-5\ys@frame@radius]segmentation.east);}

\tcbset{
  % 控制是否在断点处的线不画出来
  ys/frame/not at break/.code=\let\ys@frame@remove@middleline\ys@frame@draw@middleline,
  ys/frame/fill opacity/.store in=\ys@frame@fill@opacity,
  ys/frame/draw at break/.code=\let\ys@frame@remove@middleline\@gobbletwo,
  % 控制线宽
  ys/frame/line width/.code={\pgfmathsetlength\ys@frame@linewidth{#1}},
  ys/frame/line width=1.4pt,
  % 控制圆弧大小，应为数字，而非长度
  ys/frame/radius/.code={\pgfmathparse{#1}\let\ys@frame@ratio\pgfmathresult
    \pgfmathsetlength\ys@frame@radius{(#1)*1em}%
    \pgfmathsetlength\ys@frame@sep{(#1)*0.5ex}},
  ys/frame/radius=2,
  ys/frame/unbroken/.style={interior code=\ys@unbroken,
    interior titled code=\ys@unbroken},
  ys/frame/first/.style={interior code=\ys@first,interior titled code=\ys@first},
  ys/frame/middle/.style={interior code={\ys@frame@middleouter\ys@frame@middleinner}},
  ys/frame/last/.style={interior code={\ys@frame@lastouter
    \foreach \ii/\jj/\kk in \ys@frame@star@list@b {\ys@frame@star{\ii}{\jj}{\kk}}
    \ys@frame@lastinner\ys@frame@lastcorner}},
  ys/frame style/unbroken/.style={
    boxsep=2\ys@frame@sep,
    left={.8\ys@frame@radius},right={.8\ys@frame@radius},
    ys/frame/unbroken,title hidden,
    segmentation code=\ys@frame@segmentation
  },
  ys/frame style/first/.style={ys/frame/first,title hidden,segmentation code=\ys@frame@segmentation},
  ys/frame style/middle/.style={ys/frame/middle,segmentation code=\ys@frame@segmentation},
  ys/frame style/last/.style={ys/frame/last,segmentation code=\ys@frame@segmentation},
  ys style/.style={frame hidden,
    ys/frame style/unbroken,
    extras first={ys/frame style/first},
    extras middle={ys/frame style/middle},
    extras last={ys/frame style/last},
  },
}
\ifVividFast
  \newtcolorbox{ysbox}{breakable,pad at break=2mm,colframe=framegolden,
    colback=white,boxsep=2\ys@frame@sep,left=.8\ys@frame@radius,right=.8\ys@frame@radius}
\else
  \newtcolorbox{ysbox}{enhanced,ys style,breakable,pad at break=2mm,
    ys/frame/not at break,ys/frame/fill opacity=0}
\fi
\endinput

