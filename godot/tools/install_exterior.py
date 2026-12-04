#!/usr/bin/env python3
"""챕터 3 동굴 밖 배경(Codex가 그린 한 장)에서 배를 오려 내 따로 움직일 수 있게 한다.

받은 그림: docs/sprite_request/ch3_kit/exterior/results/exterior.png (1536×1024, 배·바닷가·절벽길·입구)
만드는 것: assets/env/cave/
  exterior.png       배를 지우고 그 자리를 바다(가까운 물결을 옮겨 옴)·모래로 메운 바닥 그림
  exterior_ship.png  오려 낸 배(돛·노·널판 포함, 투명) — 끝에 부하를 태우고 바다로 미끄러진다
  exterior.json      배 그림 자리(배경 픽셀)
배 윤곽은 그림 위에서 손으로 땄고, 그 안에서 물빛(푸른) 픽셀은 빼서 배만 남긴다.
godot/ 안에서:  python3 tools/install_exterior.py
"""
import json
from pathlib import Path

from PIL import Image, ImageDraw, ImageFilter

ROOT = Path(__file__).resolve().parent.parent
SRC = ROOT / "docs/sprite_request/ch3_kit/exterior/results/exterior.png"
OUT = ROOT / "assets/env/cave"

# 배 윤곽(돛대 끝 → 돛 → 이물 → 널판 → 노 끝 → 고물, 그림 왼쪽 밖까지)
SHIP = [(0, 590), (30, 512), (130, 408), (142, 408), (150, 425), (246, 445), (252, 505), (280, 522), (304, 524), (324, 548),
        (322, 600), (306, 640), (290, 656), (312, 722), (312, 752), (272, 772), (240, 768), (232, 745), (220, 775), (205, 778),
        (150, 800), (110, 800), (78, 790), (40, 800), (0, 800)]
# 널판 끝이 놓인 모래(배가 떠나면 드러난다)
SAND = [(214, 770), (250, 722), (290, 706), (330, 700), (330, 790), (230, 800)]


def is_water(p) -> bool:
    r, g, b = p[:3]
    return b > r + 15 and g >= r and b > g + 8


def is_foam(p) -> bool:
    """물결 거품(희고 푸른 끼): 옮겨 올 바다에 넣어 메운 곳이 밋밋하지 않게"""
    r, g, b = p[:3]
    return min(r, g, b) > 120 and b >= r and g >= r - 6


def main() -> None:
    im = Image.open(SRC).convert("RGBA")
    px = im.load()
    rough = Image.new("L", im.size, 0)
    ImageDraw.Draw(rough).polygon(SHIP, fill=255)
    sand = Image.new("L", im.size, 0)
    ImageDraw.Draw(sand).polygon(SAND, fill=255)
    # 배만: 윤곽 안에서 물빛이 아닌 픽셀(바깥선 한 겹 포함)
    mask = Image.new("L", im.size, 0)
    mp, rp = mask.load(), rough.load()
    for y in range(im.height):
        for x in range(im.width):
            if rp[x, y] and (not is_water(px[x, y]) or px[x, y][0] > px[x, y][1] + 4):
                mp[x, y] = 255
    mask = mask.filter(ImageFilter.MaxFilter(5))
    mask = Image.composite(mask, Image.new("L", im.size, 0), rough)
    box = mask.getbbox()
    ship = Image.new("RGBA", im.size, (0, 0, 0, 0))
    ship.paste(im, (0, 0), mask)
    ship.crop(box).save(OUT / "exterior_ship.png")
    # 메우기: 지운 픽셀마다 가까운 바다(위쪽·왼쪽)에서 물결을 옮겨 온다. 모래 자리는 오른쪽 모래에서
    bg = im.copy()
    # 옮겨 올 수 있는 바다: 물빛 픽셀을 깎아(바위 그늘처럼 물빛을 닮은 작은 덩어리는 사라짐) 넓은 바다만 남긴다
    sea = Image.new("L", im.size, 0)
    wp = sea.load()
    for y in range(im.height):
        for x in range(min(im.width, 700)):
            if is_water(px[x, y]) or is_foam(px[x, y]):
                wp[x, y] = 255
    sea = sea.filter(ImageFilter.MinFilter(9))
    bp, mp, sp, wp = bg.load(), mask.load(), sand.load(), sea.load()
    sea_off = [(0, -300), (0, -380), (-60, -330), (40, -360), (0, -220), (-20, -260), (30, -310), (0, -340), (0, 120), (60, 140)]
    sand_off = [(70, 30), (90, 50), (60, 60), (110, 40)]
    todo = []
    for y in range(box[1], box[3]):
        for x in range(box[0], box[2]):
            if not mp[x, y]:
                continue
            offs = sand_off if sp[x, y] else sea_off
            for dx, dy in offs:
                sx, sy = x + dx, y + dy
                if 0 <= sx < im.width and 0 <= sy < im.height and not mp[sx, sy] and (sp[x, y] or wp[sx, sy]):
                    bp[x, y] = px[sx, sy]
                    break
            else:
                todo.append((x, y))
    # 못 메운 몇 점: 이미 메운 이웃(위·왼쪽·아래·오른쪽, 4칸 건너)을 옮긴다
    done = set()
    for _ in range(6):
        rest = []
        for x, y in todo:
            for dx, dy in [(0, -4), (-4, 0), (0, 4), (4, 0), (-4, -4), (4, 4)]:
                q = (x + dx, y + dy)
                if 0 <= q[0] < im.width and 0 <= q[1] < im.height and (not mp[q] or q in done):
                    bp[x, y] = bp[q]
                    done.add((x, y))
                    break
            else:
                rest.append((x, y))
        todo = rest
    bg.save(OUT / "exterior.png")
    (OUT / "exterior.json").write_text(json.dumps({"ship": {"file": "exterior_ship.png", "pos": [box[0], box[1]]}}) + "\n")
    print("배", box)


if __name__ == "__main__":
    main()
