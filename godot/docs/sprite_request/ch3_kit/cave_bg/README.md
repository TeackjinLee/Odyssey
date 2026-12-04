# 3장 동굴 안 그림 (Codex 요청)

칸 그림으로 짠 동굴은 질이 낮아 배경 한 장 + 움직이는 소품 + 불꽃 애니메이션으로 바꿨다(2026-11-07).
첨부는 모두 같다: `ref/layout.png`(사용자가 준 배치 시안), `ref/exterior_style.png`(밖 배경 — 화풍 맞춤), `ref/hero_style_ref.png`(크기).

| 요청 | 글 | 받은 것 → 고른 것 |
|---|---|---|
| 동굴 안 배경 1536×1024(불꽃·바위·말뚝·포도주·문 없음) | `bg.txt` | `results/bg_1·2.png` → 2번을 `results/bg.png` |
| 소품 3×2(바위·말뚝·달군 말뚝 / 곤봉·포도주·연 포도주) | `props.txt` | `results/props_1.png` → `results/props.png` |
| 우리 문짝 2칸(닫힘·열림), 첨부에 문 틈 확대 `ref/gate_gap.png` | `gate.txt` | `results/gate_1·2.png` → 2번(밧줄 경첩·리벳이 그림 울타리와 맞음)을 `results/gate.png` |
| 화덕 불꽃 8장 4×2(384×512) | `fire.txt` | `results/fire_1·2.png` → 2번(불길이 장마다 더 달라 살아 있음)을 `results/fire.png` |
| 돌 부서지는 먼지 구름 8장 4×2(한 번 재생) | `dust.txt` | `results/dust_1·2.png` → 2번(땅을 따라 넓게 퍼짐)을 `results/dust.png` → `assets/fx/rock_dust.*`(가로 116) |

```bash
cd godot/docs/sprite_request/ch3_kit/cave_bg && ./run.sh bg 2 && ./run.sh props && ./run.sh fire 2 && ./run.sh gate 2 && ./run.sh dust 2   # 이미 있으면 건너뜀
cd godot && python3 tools/install_cave_bg.py && godot --headless --path . --import
```

- Codex가 소품·불꽃에 반투명 빛무리를 넣어 와서, 설치 도구가 알파를 끊고(번짐 지움) 게임 크기로 줄인다(`WIDTH`·`FIRE_K`).
- 걷는 바닥·덩어리·우리 울타리·가림 조각 다각형은 `install_cave_bg.py`에 그림 픽셀로 있다. 배경을 바꾸면 다시 딴다.
- 문짝은 받은 기울기(약 17°)가 문 틈(40°)과 달라, 설치 도구가 밑변 두 점(`GATE_EDGE`)을 넘기고 게임이 그 밑변을 문 틈에 맞춰 기울인다(`GATE_K` 세로 배율).
