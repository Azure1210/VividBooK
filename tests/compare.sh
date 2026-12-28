#!/usr/bin/env bash
# Optional press proofs. Run via "make compare" from the project root.
set -euo pipefail
mkdir -p build/comparison docs/comparison
work=build/comparison
dest=docs/comparison
font=$(kpsewhich YinshuiHei-Bold.ttf || kpsewhich FandolHei-Bold.otf)
roman=$(kpsewhich texgyreheros-bold.otf)
paper='#E9EFF4'
ink='#102840'
primary='#15558B'
accent='#AD492D'

render_page() {
  local doc=$1 page=$2 out=$3
  pdftoppm -singlefile -scale-to 1000 -f "$page" -l "$page" -png "$doc" "$out"
}
pair() {
  local id=$1 title=$2 old=$3 new=$4
  render_page docs/pdf/VividBook-v6.pdf "$old" "$work/old"
  render_page docs/pdf/VividBook-zh.pdf "$new" "$work/new"
  magick -size 1540x1144 "xc:$paper" \
    -font "$roman" -pointsize 24 -fill "$accent" -annotate +45+64 "$id" \
    -font "$font" -pointsize 30 -fill "$ink" -annotate +102+65 "$title" \
    -pointsize 22 -fill "$primary" -annotate +561+65 "原版    /    P. $old" \
    -annotate +1307+65 "第七版    /    P. $new" \
    "$work/old.png" -geometry +43+99 -composite \
    "$work/new.png" -geometry +793+99 -composite \
    -depth 8 -strip "$work/$id.png"
}
board() {
  local name=$1
  shift
  magick "$@" -append -depth 8 -strip "$dest/$name.png"
}
pair 01 封面 1 1
pair 02 总目录 4 4
pair 03 分部与局部目录 5 5
pair 04 章首页与题辞 6 6
pair 05 定理与证明 9 13
pair 06 教学提示与花框 26 15
pair 07 代码窗口 28 16
pair 08 附录 31 19
pair 09 参考文献 32 21
board navigation "$work/01.png" "$work/02.png" "$work/03.png"
board teaching "$work/04.png" "$work/05.png" "$work/06.png"
board reference "$work/07.png" "$work/08.png" "$work/09.png"
magick montage "$work"/0[1-9].png -tile 3x3 -geometry '740x+1+1' -background white \
  -depth 8 -strip "$dest/overview.png"

# Show whole fragments so that continuation edges and numbering can be inspected.
fragments() {
  local job=$1 first=$2 last=$3 caption=$4
  pdftoppm -f "$first" -l "$last" -scale-to 810 -png "build/xe/$job.pdf" "$work/$job"
  magick montage "$work/$job"-[0-9]*.png -tile 3x1 -geometry +15+10 -background "$paper" \
    -depth 8 "$work/$job.png"
  magick -size 1810x84 "xc:$paper" -font "$font" -fill "$ink" -pointsize 27 \
    -annotate +26+55 "$caption" "$work/$job.png" -background "$paper" -gravity West \
    -append -depth 8 -strip "$work/$job-proof.png"
}
fragments regression 6 8 '三页定理    /    首段、续页与末段'
fragments teaching 1 2 '两页定理    /    列表、嵌套框、公式与脚注'
fragments source 2 3 '两页代码    /    高亮范围跨越分页处'
magick "$work/teaching-proof.png" "$work/source-proof.png" -crop 1205x+0+0 +repage \
  +append -resize 1810x -depth 8 -strip "$work/splits.png"
magick "$work/regression-proof.png" "$work/splits.png" -background "$paper" -gravity West \
  -append -depth 8 -strip "$dest/pagination.png"
