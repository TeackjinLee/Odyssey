#!/usr/bin/env python3
"""챕터 3 동굴 안 배경(Codex가 그린 한 장)과 소품·불 그림을 게임 폴더로 옮긴다.

받은 그림: docs/sprite_request/ch3_kit/cave_bg/results/ (요청 글·run.sh는 같은 폴더)
  bg.png    동굴 안 전체(1536×1024, 불꽃·움직이는 소품 없음)
  props.png 소품 3×2 칸(바위·말뚝·달군 말뚝 / 곤봉·포도주·연 포도주), 투명 배경
  fire.png  화덕 불꽃 8장 4×2 칸(384×512), 투명 배경
  dust.png  돌이 떨어져 부서지는 먼지 구름 8장 4×2 칸(384×512, 한 번만 재생), 투명 배경 → assets/fx/rock_dust.*
  gate.png  우리 문짝 2칸(닫힘·열림), 투명 배경 — 받은 기울기가 문 틈과 달라 게임이 밑변(끝 → 경첩)을 문 틈에 맞춰 기울인다

만드는 것: assets/env/cave/
  cave_bg.png           바닥이 되는 배경 한 장
  cave_ov_<이름>.png     앞을 가리는 조각(바위·선반·석순) — 배경에서 오려 낸 것. 인물이 뒤로 가면 가린다
  cave_<소품>.png        움직이는 소품(투명, 번짐 테두리는 지움)
  cave_fire.png          화덕 불꽃 8장 가로 띠 · cave_torch_fire.png 횃불용 작은 것
  cave_bg.json          위 그림들의 자리 + 걷는 바닥·막는 덩어리 다각형(배경 픽셀) — chapter3_cyclops.gd가 읽는다

다각형은 배경 그림 위에서 손으로 땄다(그림을 다시 받으면 여기를 고친다).
godot/ 안에서:  python3 tools/install_cave_bg.py
"""
import json
import shutil
from pathlib import Path

from PIL import Image, ImageDraw

ROOT = Path(__file__).resolve().parent.parent
SRC = ROOT / "docs/sprite_request/ch3_kit/cave_bg/results"
OUT = ROOT / "assets/env/cave"

# 걷는 바닥(벽 고리 안쪽 + 입구 굴 안쪽 조금 — 거인이 밖에서 들어오고 숫양이 나가는 곳)
WALK = [(700, 200), (705, 110), (860, 110), (865, 200), (960, 215), (1060, 240), (1160, 268), (1260, 300), (1380, 330),
        (1440, 400), (1470, 480), (1460, 560), (1440, 620), (1380, 660), (1300, 720), (1190, 780), (1040, 840), (920, 878),
        (740, 892), (560, 878), (440, 880), (330, 852), (230, 812), (150, 770), (125, 700), (120, 620), (70, 592), (55, 530),
        (100, 480), (112, 330), (250, 240), (360, 228), (450, 210), (475, 262), (530, 272), (600, 222)]
# 막는 덩어리(밑동). 화덕·침상도 막는다
SOLID = {
    "shelf": [(115, 470), (118, 340), (240, 262), (365, 300), (365, 420), (180, 505)],
    "rock_a": [(440, 420), (520, 378), (625, 378), (648, 405), (560, 450), (450, 452)],
    "rock_b": [(902, 420), (960, 392), (1032, 408), (1032, 442), (960, 458), (902, 446)],
    "rock_c": [(978, 620), (1050, 588), (1142, 598), (1146, 632), (1060, 652), (985, 646)],
    "rock_d": [(912, 780), (1010, 738), (1122, 758), (1112, 802), (1000, 817), (920, 806)],
    "stalagmite": [(828, 672), (868, 652), (906, 670), (870, 692)],
    "hearth": [(600, 512), (632, 452), (730, 426), (828, 452), (862, 512), (820, 560), (730, 582), (640, 560)],
    "bed": [(1100, 440), (1270, 330), (1452, 410), (1442, 472), (1290, 562), (1110, 502)],
}
# 앞을 가리는 조각: 배경에서 오릴 윤곽 + 인물과 앞뒤를 가를 밑선 y
OVERLAY = {
    "shelf": ([(118, 505), (118, 335), (160, 318), (235, 262), (280, 238), (322, 243), (362, 262), (368, 420), (200, 508)], 480),
    "rock_a": ([(430, 452), (438, 380), (470, 352), (505, 348), (520, 318), (560, 302), (602, 312), (628, 350), (648, 402),
                (612, 418), (560, 432), (520, 452)], 436),
    "rock_b": ([(898, 448), (904, 394), (934, 348), (986, 340), (1016, 368), (1042, 414), (1032, 448), (960, 458)], 440),
    "rock_c": ([(972, 645), (998, 560), (1050, 522), (1100, 528), (1126, 578), (1148, 622), (1100, 648), (1030, 654)], 632),
    "rock_d": ([(904, 800), (934, 750), (990, 688), (1040, 678), (1072, 718), (1112, 748), (1128, 790), (1060, 818), (960, 818)], 800),
    "stalagmite": ([(818, 684), (844, 650), (854, 574), (870, 562), (886, 620), (908, 670), (880, 694)], 680),
}
# 양 우리: 울타리 기둥 줄(왼 → 뒤 → 오른 모서리, 문 틈, 앞 문설주 → 앞) — 칸 막기는 게임이 이 선을 따라 한다
PEN = {"fence": [(640, 757), (340, 597), (130, 715), (217, 767), (312, 815), (407, 845), (527, 852)], "gate": [(640, 757), (527, 852)]}
# 우리 앞 울타리는 칸마다 조각내 가림 조각으로 만든다(우리 안 양이 울타리 뒤에 보이게) — 기둥 밑동 사이, 기둥 높이 90
for _i, (_a, _b) in enumerate(zip(PEN["fence"][2:-1], PEN["fence"][3:])):
    OVERLAY[f"fence_{_i}"] = ([(_a[0] - 14, _a[1] + 6), (_a[0] - 14, _a[1] - 92), (_b[0] + 14, _b[1] - 92), (_b[0] + 14, _b[1] + 6)],
                              (_a[1] + _b[1]) // 2)
# 소품 칸(3×2, 512) 이름
PROPS = ["boulder", "stake_cold", "stake_hot", "club", "wine_closed", "wine_open"]
# 게임에서의 가로 크기(px) — 받은 그림이 크게 와서 여기서 줄인다(사람 60px 기준)
WIDTH = {"boulder": 210, "stake_cold": 230, "stake_hot": 230, "club": 170, "wine_closed": 62, "wine_open": 62}
FIRE_K = {"cave_fire": 0.55, "cave_torch_fire": 0.15}   # 화덕 불꽃·횃불 불꽃 크기
TORCHES = [(620, 150), (921, 140), (1276, 255)]
# 문짝 그림(칸 안 좌표)의 밑변: 열린 끝 아래 · 경첩 아래 — 손으로 잼(gate_2: 1774×887, 칸 887)
GATE_EDGE = {"gate_closed": ((146, 803), (729, 699)), "gate_open": ((248, 585), (729, 757))}
HEARTH_FIRE = (730, 520)   # 불꽃 밑동
DUST_W = 116   # 먼지 구름 가장 넓을 때 게임 가로(px) — 떨어지는 돌 반지름 26의 두 배 남짓


def shrink(im: Image.Image, k: float) -> Image.Image:
    """줄이고 다시 알파를 딱 끊는다(가장자리 반투명 없이)"""
    im = im.resize((max(1, round(im.width * k)), max(1, round(im.height * k))), Image.LANCZOS)
    return hard_alpha(im, 128)


def hard_alpha(im: Image.Image, cut: int) -> Image.Image:
    """Codex가 넣은 번짐(반투명 빛무리)을 지운다: 알파 cut 밑은 0, 위는 255"""
    a = im.getchannel("A").point(lambda v: 255 if v >= cut else 0)
    im = im.copy()
    im.putalpha(a)
    return im


def main() -> None:
    OUT.mkdir(parents=True, exist_ok=True)
    bg = Image.open(SRC / "bg.png").convert("RGBA")
    bg.save(OUT / "cave_bg.png")
    meta = {"bg": {"file": "cave_bg.png", "size": list(bg.size)}, "walk": WALK, "solid": SOLID, "pen": PEN,
            "torches": TORCHES, "hearth_fire": HEARTH_FIRE, "overlays": {}, "props": {}}
    for name, (poly, base) in OVERLAY.items():
        mask = Image.new("L", bg.size, 0)
        ImageDraw.Draw(mask).polygon(poly, fill=255)
        piece = Image.new("RGBA", bg.size, (0, 0, 0, 0))
        piece.paste(bg, (0, 0), mask)
        box = mask.getbbox()
        piece.crop(box).save(OUT / f"cave_ov_{name}.png")
        meta["overlays"][name] = {"file": f"cave_ov_{name}.png", "pos": [box[0], box[1]], "base": base}
    sheet = hard_alpha(Image.open(SRC / "props.png").convert("RGBA"), 160)
    for i, name in enumerate(PROPS):
        cell = sheet.crop(((i % 3) * 512, (i // 3) * 512, (i % 3 + 1) * 512, (i // 3 + 1) * 512))
        box = cell.getbbox()
        cell = shrink(cell.crop(box), WIDTH[name] / (box[2] - box[0]))
        cell.save(OUT / f"cave_{name}.png")
        # 기준점: 아래 가운데(바닥에 닿는 곳)
        meta["props"][name] = {"file": f"cave_{name}.png", "anchor": [cell.width // 2, cell.height - 6], "size": [cell.width, cell.height]}
    fire = hard_alpha(Image.open(SRC / "fire.png").convert("RGBA"), 150)
    frames = [fire.crop(((i % 4) * 384, (i // 4) * 512, (i % 4 + 1) * 384, (i // 4 + 1) * 512)) for i in range(8)]
    box = None
    for f in frames:
        b = f.getbbox()
        box = b if box is None else (min(box[0], b[0]), min(box[1], b[1]), max(box[2], b[2]), max(box[3], b[3]))
    for name, k in FIRE_K.items():
        fr = [shrink(f.crop(box), k) for f in frames]
        fw, fh = fr[0].size
        strip = Image.new("RGBA", (fw * 8, fh), (0, 0, 0, 0))
        for i, f in enumerate(fr):
            strip.paste(f, (i * fw, 0))
        strip.save(OUT / f"{name}.png")
        meta[name] = {"file": f"{name}.png", "frame": [fw, fh], "frames": 8, "anchor": [fw // 2, fh - 2]}
        print(name, fw, fh)
    dust = hard_alpha(Image.open(SRC / "dust.png").convert("RGBA"), 150)
    frames = [dust.crop(((i % 4) * 384, (i // 4) * 512, (i % 4 + 1) * 384, (i // 4 + 1) * 512)) for i in range(8)]
    box = None
    for f in frames:
        b = f.getbbox()
        if b:
            box = b if box is None else (min(box[0], b[0]), min(box[1], b[1]), max(box[2], b[2]), max(box[3], b[3]))
    k = DUST_W / (box[2] - box[0])
    fr = [shrink(f.crop(box), k) for f in frames]
    fw, fh = fr[0].size
    strip = Image.new("RGBA", (fw * 8, fh), (0, 0, 0, 0))
    for i, f in enumerate(fr):
        strip.paste(f, (i * fw, 0))
    fx = ROOT / "assets/fx"
    strip.save(fx / "rock_dust.png")
    # 기준점: 구름 밑동(가장 넓은 장의 아래쪽) — 받은 그림은 칸 아래 60px 위에 밑동을 둔다
    (fx / "rock_dust.json").write_text(json.dumps({"frame": [fw, fh], "frames": 8, "fps": 12, "anchor": [fw // 2, fh - 3]}) + "\n")
    print("rock_dust", fw, fh)
    gate = hard_alpha(Image.open(SRC / "gate.png").convert("RGBA"), 160)
    cw = gate.width // 2
    for i, name in enumerate(["gate_closed", "gate_open"]):
        cell = gate.crop((i * cw, 0, (i + 1) * cw, gate.height))
        box = cell.getbbox()
        cell.crop(box).save(OUT / f"cave_{name}.png")
        free, hinge = GATE_EDGE[name]
        meta["props"][name] = {"file": f"cave_{name}.png", "free": [free[0] - box[0], free[1] - box[1]],
                               "hinge": [hinge[0] - box[0], hinge[1] - box[1]]}
    (OUT / "cave_bg.json").write_text(json.dumps(meta, ensure_ascii=False) + "\n")
    print("배경 1장, 가림 조각 %d, 소품 %d, 불꽃 2벌" % (len(OVERLAY), len(PROPS)))


if __name__ == "__main__":
    main()
