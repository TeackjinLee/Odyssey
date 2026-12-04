#!/bin/zsh
# 3장 동굴 밖 배경 그림 요청(Codex). 후보 N장(기본 2)을 results/cand_<i>.png로 받는다. 고른 것은 results/exterior.png로 복사.
cd "$(dirname "$0")"
top="$(git rev-parse --show-toplevel)/godot"
one() {
  i=$1
  [ -f results/cand_$i.png ] && return
  $top/tools/codex_image.sh --skip-git-repo-check -s read-only -i ref/layout.png -i ref/hero_style_ref.png - < prompt.txt > results/job_$i.log 2>&1
  sid=$(grep -m1 "^session id:" results/job_$i.log | awk '{print $3}')
  p=$(ls -t ~/.codex/generated_images/$sid/*.png(N) | head -1)
  [ -n "$p" ] && cp $p results/cand_$i.png && echo "cand_$i ok" || echo "cand_$i 없음"
}
for i in $(seq 1 ${N:-2}); do one $i & done
wait
