# 3장 동굴 밖 배경 (Codex 요청)

배 → 바닷가 → 좁은 절벽길 → 동굴 입구를 한 장으로 그린 놀이 배경. 칸 그림으로 짠 밖 길은 질이 낮아 바꿨다(2026-11-07).

- 요청 글 `prompt.txt`, 첨부 `ref/layout.png`(사용자가 준 흐름 시안), `ref/hero_style_ref.png`(화풍·크기).
- 받기: `./run.sh` (후보 `N`장, 기본 2 → `results/cand_<i>.png`). 고른 것을 `results/exterior.png`로 복사(지금은 cand_2).
- 넣기: `cd godot && python3 tools/install_exterior.py && godot --headless --path . --import` — 배를 오려 `exterior_ship.png`로 따로 두고,
  배 자리는 가까운 넓은 바다(물빛·거품, 바위 그늘은 깎아 뺌)와 오른쪽 모래를 옮겨 메운 `exterior.png`를 만든다(끝에 배가 떠난다).
  배 윤곽 `SHIP`·널판 밑 모래 `SAND`는 도구 안의 그림 픽셀이다.
- 그림을 바꾸면 `chapter3_cyclops.gd`의 `EXT_WALK`(걷는 다각형, 그림 픽셀)·`EXT_START`·`EXT_ENTER`·`EXT_TORCHES`를 다시 딴다.
  길 빛깔(주황 모래색)로 덩어리를 찍어 보고 다각형을 그림 위에 겹쳐 확인했다.
- 크기 기준: 사람 60px, 길 폭 110~170px, 바닥 칸 64×32 — 게임 월드와 1:1.
