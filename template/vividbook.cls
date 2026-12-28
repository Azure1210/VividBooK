%% VividBook 7.0 — derived from VividBook by vavidbook (2023–2024).
%% Distributed under LPPL 1.3c or later. See License.
\NeedsTeXFormat{LaTeX2e}[2024-11-01]
\ProvidesExplClass{vividbook}{2026-12-26}{7.0}{Unicode books in Chinese and English}

\msg_new:nnn { vividbook } { engine }
  { VividBook~requires~XeLaTeX~or~LuaLaTeX. }
\bool_lazy_or:nnF { \sys_if_engine_xetex_p: } { \sys_if_engine_luatex_p: }
  { \msg_fatal:nn { vividbook } { engine } }

% Resolve load-time choices before ctexbook or any font package is loaded.
\bool_new:N \l__vivid_zh_bool
\bool_new:N \l__vivid_twoside_bool
\bool_new:N \l__vivid_recto_bool
\bool_new:N \l__vivid_shared_bool
\bool_new:N \l__vivid_draft_bool
\str_new:N \l__vivid_paper_str
\str_new:N \l__vivid_font_str
\str_new:N \l__vivid_cjk_str
\str_new:N \l__vivid_math_str
\str_new:N \l__vivid_bib_str
\str_new:N \l__vivid_theorems_str
\bool_new:N \l__vivid_units_bool
\bool_new:N \l__vivid_boxes_bool
\bool_new:N \l__vivid_code_bool
\bool_new:N \l__vivid_answers_bool
\str_new:N \l__vivid_theme_str
\str_new:N \l__vivid_box_theme_str

\DeclareKeys [ vividbook ]
  {
    language .choice: ,
    language / zh .code:n = \bool_set_true:N  \l__vivid_zh_bool ,
    language / en .code:n = \bool_set_false:N \l__vivid_zh_bool ,
    language .initial:n = zh , language .usage = load ,
    paper .choices:nn = { a4, a5, b5, tablet }
      { \str_set_eq:NN \l__vivid_paper_str \l_keys_choice_str } ,
    paper .initial:n = a4 , paper .usage = load ,
    twoside .bool_set:N = \l__vivid_twoside_bool , twoside .usage = load ,
    openright .bool_set:N = \l__vivid_recto_bool , openright .usage = load ,
    counters .choice: , counters .usage = load ,
    counters / shared .code:n = \bool_set_true:N \l__vivid_shared_bool ,
    counters / independent .code:n = \bool_set_false:N \l__vivid_shared_bool ,
    mode .choice: ,
    mode / draft .code:n = \bool_set_true:N  \l__vivid_draft_bool ,
    mode / final .code:n = \bool_set_false:N \l__vivid_draft_bool ,
    mode .initial:n = final , mode .usage = load ,
    font .choices:nn = { auto, termes, libertinus, modern, custom }
      { \str_set_eq:NN \l__vivid_font_str \l_keys_choice_str } ,
    font .initial:n = auto , font .usage = load ,
    cjk-font .choices:nn = { auto, yinshui, fandol, custom }
      { \str_set_eq:NN \l__vivid_cjk_str \l_keys_choice_str } ,
    cjk-font .initial:n = auto , cjk-font .usage = load ,
    math-font .choices:nn = { auto, termes, libertinus, modern, custom }
      { \str_set_eq:NN \l__vivid_math_str \l_keys_choice_str } ,
    math-font .initial:n = auto , math-font .usage = load ,
    bibliography .choices:nn = { none, numeric, authoryear, gb7714 }
      { \str_set_eq:NN \l__vivid_bib_str \l_keys_choice_str } ,
    bibliography .initial:n = none , bibliography .usage = load ,
    theorems .choices:nn = { chapter, section, none }
      { \str_set_eq:NN \l__vivid_theorems_str \l_keys_choice_str } ,
    theorems .initial:n = chapter , theorems .usage = load ,
    units .bool_set:N = \l__vivid_units_bool , units .usage = load ,
    boxes .bool_set:N = \l__vivid_boxes_bool , boxes .usage = load , boxes .initial:n = true ,
    code .bool_set:N = \l__vivid_code_bool , code .usage = load ,
    answers .bool_set:N = \l__vivid_answers_bool , answers .initial:n = true ,
    theme .choices:nn = { classic, azure, emerald, violet, amber, monochrome, minimal }
      { \str_set_eq:NN \l__vivid_theme_str \l_keys_choice_str } ,
    theme .initial:n = classic ,
    box-theme .choices:nn = { auto, classic, modern, textbook, ornate, minimal }
      { \str_set_eq:NN \l__vivid_box_theme_str \l_keys_choice_str } ,
    box-theme .initial:n = auto
  }
\msg_new:nnn { vividbook } { unknown-key }
  { Unknown~VividBook~key~'#1'.~See~the~7.0~key~table~in~README.md. }
\DeclareUnknownKeyHandler [ vividbook ]
  { \msg_error:nnn { vividbook } { unknown-key } {#1} }
\ProcessKeyOptions [ vividbook ]
\bool_new:N \l__vivid_classic_bool
\str_if_eq:VnT \l__vivid_theme_str {classic} {\bool_set_true:N \l__vivid_classic_bool}

% Only native graphics formats are used. Skip the driver's EPS converter
% when the build has explicitly disabled shell execution.
\sys_if_engine_luatex:T
  { \sys_if_shell:F { \ProvideDocumentCommand \DoNotLoadEpstopdf { } { } } }
\PassOptionsToPackage { no-math } { fontspec }
\exp_args:Ne \PassOptionsToClass
  {
    UTF8, \bool_if:NTF \l__vivid_recto_bool {openright}{openany}, \bool_if:NTF \l__vivid_classic_bool {10pt}{11pt}, zihao=false,
    \str_if_eq:VnTF \l__vivid_paper_str {tablet}{a5paper}{\l__vivid_paper_str paper},
    \bool_if:NTF \l__vivid_twoside_bool { twoside } { oneside },
    \bool_if:NTF \l__vivid_zh_bool { scheme=chinese } { scheme=plain,linespread=1.15 },
    fontset=none
  } { ctexbook }
\LoadClass{ctexbook}

% Load amsthm (when requested) between amsmath and unicode-math.
\RequirePackage{vividbook-language}
\RequirePackage{vividbook-design}
\RequirePackage{amsmath}
\str_if_eq:VnF \l__vivid_theorems_str { none }
  { \RequirePackage{vividbook-theorems} }
\RequirePackage{vividbook-fonts}
\RequirePackage{vividbook-layout}
\bool_lazy_or:nnT {\l__vivid_boxes_bool}{\l__vivid_code_bool}
  { \RequirePackage{vividbook-boxes} }
\bool_if:NT \l__vivid_code_bool  { \RequirePackage{vividbook-code} }
\str_if_eq:VnF \l__vivid_bib_str { none }
  { \RequirePackage{vividbook-bib} }

\RequirePackage[pdfusetitle,colorlinks,linktoc=all]{hyperref}
\RequirePackage{bookmark}
\hypersetup
  {
    linkcolor=VividLink, citecolor=VividLink, urlcolor=VividPrimary,
    bookmarksnumbered=true, bookmarksopen=true,
    pdflang=\bool_if:NTF \l__vivid_zh_bool { zh-CN } { en }
  }
\vivid_autoref_setup:
\endinput
