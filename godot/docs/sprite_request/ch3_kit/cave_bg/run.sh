#!/bin/zsh
# 3장 동굴 안 그림 요청(Codex): ./run.sh <bg|props|fire> [후보 수, 기본 1] → results/<요청>_<i>.png
cd "$(dirname "$0")"
top="$(git rev-parse --show-toplevel)/godot"
job=$1; n=${2:-1}
one() {
  i=$1; out=results/${job}_$i.png
  [ -f $out ] && return
  $top/tools/codex_image.sh --skip-git-repo-check -s read-only -i ref/layout.png -i ref/exterior_style.png -i ref/hero_style_ref.png $([ $job = gate ] && echo "-i ref/gate_gap.png") - < $job.txt > results/${job}_$i.log 2>&1
  sid=$(grep -m1 "^session id:" results/${job}_$i.log | awk '{print $3}')
  p=$(ls -t ~/.codex/generated_images/$sid/*.png(N) | head -1)
  [ -n "$p" ] && cp $p $out && echo "$out ok" || echo "$out 없음"
}
for i in $(seq 1 $n); do one $i & done
wait
