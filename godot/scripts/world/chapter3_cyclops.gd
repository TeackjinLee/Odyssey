class_name Chapter3Cyclops
extends IsoLevel
## CHAPTER 3 — 외눈박이 거인 (docs/maps/CH3_CYCLOPS.md).
## 바닷가 동굴에 들어가 치즈 선반을 살피면 → 폴리페모스가 돌아와 큰 바위를 직접 밀어 굴려 입구를 막는다(연출) →
## 1막 첫날 밤(NIGHT_TIME초): 거인이 동굴을 돌며 보고·냄새 맡고·소리를 듣는다. 부하도 노린다(잡히면 끌려감) —
## 부하를 그림자에 세우고(위치 사수), 거인이 숨은 쪽으로 오면 옮기고, 미끼 돌로 고개를 돌린다 → 다음 날 저녁 →
## 거인의 시야 부채꼴을 피해 포도주 항아리를 가져와 건넨다(들고 있으면 거인이 치지 않음) → 「우티스(아무도 아니다)」 대화,
## 거인이 취해 침상에 눕는다 → 동쪽 구석의 올리브 말뚝을 들고(느려지고 뛸 수 없음) 화덕에서 끝을 달궈 잠든 외눈을 찌른다
## (곁에서 뛰면 뒤척이며 움켜쥠) → 5막 날뛰기(RAMPAGE_TIME초): 눈 먼 거인이 소리 난 곳으로 돌진해 내려친다(뛰거나 가까이 걷거나
## 움직이는 부하) — 멈춰 서고 미끼 돌로 돌리고 구르기로 피한다 → 지쳐서 바위를 끌어 치우고 입구에 앉아 지킨다(가까이 가거나 뛰면 잡음) →
## 양 우리 문을 열고 큰 숫양 배 밑에 매달려 빠져나간다(연출) → 「나는 오디세우스다」 → 클리어.
## 칼로는 거인을 이길 수 없다(Cyclops는 actors 그룹 밖). 영양·부하는 챕터 2에서 이어받는다(Game.carry_for(3)).
## 체크포인트: 첫날 밤(cave) · 포도주(wine) · 거인이 잠듦(sleep) · 외눈을 찌름(blind).
## 단계(step): 0 살피기 · 1 밤 · 2 포도주 · 3 말뚝 · 4 날뛰기 · 5 탈출 · 6 끝.
##
## 동굴 안·밖 모두 Codex가 그린 배경 한 장씩(칸 그림 없음): 안 assets/env/cave/cave_bg.png(tools/install_cave_bg.py → cave_bg.json에
## 걷는 바닥·막는 덩어리 다각형·가림 조각·소품·불꽃), 밖 exterior.png. 두 그림은 같은 격자의 떨어진 곳에 깔고, 밖 입구에 닿으면 안으로 옮긴다.
## 아래 격자 좌표는 안 그림 픽셀을 바꾼 값이다(그림 픽셀 = 월드 - CAVE_ORIGIN). 배치 시안 docs/references/environment/ch3_cyclops__cave-layout-v2.webp.
## 뒤 가운데 = 입구, 왼쪽 뒤 = 치즈 선반·항아리·포도주, 가운데 = 화덕, 오른쪽 뒤 = 말뚝·곤봉, 오른쪽 = 거인 침상, 왼쪽 앞 = 양 우리(문은 오른쪽 앞).
## 거인 그림 assets/sprites/polyphemus*.

const CAVE_JSON := "res://assets/env/cave/cave.json"
const BG_JSON := "res://assets/env/cave/cave_bg.json"
## 동굴 안 배경 그림의 왼쪽 위 월드 좌표
const CAVE_ORIGIN := Vector2(-736, 400)
## 동굴 밖(배 → 바닷가 → 절벽길 → 입구): 따로 떨어진 곳에 그린 배경 한 장(docs/sprite_request/ch3_kit/exterior/).
## 걸을 수 있는 곳은 그림 위 다각형(그림 픽셀), 입구에 닿으면 어두워졌다 동굴 안 입구로 옮긴다
const EXT_TEX := "res://assets/env/cave/exterior.png"
const EXT_ORIGIN := Vector2(-736, 1600)
## (바닷가 → 좁은 바위 틈 → 입구 앞 마당, 선은 그림 위에서 길 빛깔을 따라 땄다)
const EXT_WALK: Array = [
	Vector2(250, 862), Vector2(196, 815), Vector2(214, 770), Vector2(250, 722), Vector2(370, 700), Vector2(480, 684), Vector2(512, 666), Vector2(544, 640), Vector2(640, 620),
	Vector2(720, 604), Vector2(766, 586), Vector2(780, 560), Vector2(848, 540), Vector2(896, 522), Vector2(896, 440), Vector2(930, 412), Vector2(960, 396), Vector2(992, 380),
	Vector2(1008, 362), Vector2(1024, 348), Vector2(1040, 318), Vector2(1088, 300), Vector2(1136, 285), Vector2(1184, 268), Vector2(1240, 256), Vector2(1380, 256), Vector2(1422, 290),
	Vector2(1440, 330), Vector2(1400, 355), Vector2(1360, 370), Vector2(1200, 388), Vector2(1184, 404), Vector2(1136, 420), Vector2(985, 436), Vector2(985, 530), Vector2(976, 560),
	Vector2(962, 590), Vector2(930, 610), Vector2(896, 628), Vector2(832, 645), Vector2(784, 660), Vector2(736, 676), Vector2(656, 690), Vector2(640, 708), Vector2(608, 728),
	Vector2(600, 752), Vector2(450, 772), Vector2(402, 790), Vector2(384, 806), Vector2(368, 824), Vector2(352, 850), Vector2(330, 872)]
const EXT_START := Vector2(300, 800)
const EXT_ENTER := Vector2(1290, 276)
const EXT_TORCHES := [Vector2(1137, 180), Vector2(1437, 195)]
## 탈출 뒤(그림 픽셀): 숫양에서 내리는 곳 · 눈 먼 거인이 서서 돌을 던지는 입구 · 배에 오르는 널판 끝
const EXT_EXIT := Vector2(1262, 306)
const EXT_GIANT := Vector2(1312, 262)
const EXT_BOARD := Vector2(270, 752)
## 배로 달리는 동안: 눈 먼 거인이 발소리를 따라 쫓아온다(오디세우스 걷기 72보다 빠르고 뛰기 118보다 느림 — 뛰어야 멀어진다).
## 처음 RUN_HEAD초는 입구에서 포효만(먼저 달아날 틈), 가까우면(RUN_REACH) 움켜잡기·곤봉, 멀면(RUN_FAR) 멈춰 바위를 던진다
const RUN_CHASE := 88.0
## 멀어지면 성큼성큼 빨라진다(뒤 150에서 300까지 88 → 116, 더듬어 비틀거려 실제로는 뛰기 118보다 조금 느림) — 화면 가까이 따라붙는다
const RUN_CHASE_FAR := 116.0
## 카메라: 오디세우스에서 거인 쪽으로 이만큼(0~1) 당겨 둘이 함께 보이게(거인이 RUN_CAM_R 안일 때)
const RUN_CAM_K := 0.38
const RUN_CAM_R := 560.0
const RUN_HEAD := 1.8
const RUN_REACH := 84.0
const RUN_FAR := 200.0
## 바위 던지는 틈(초)·한 번에 던지는 돌 수
const RUN_THROW := 2.8
const RUN_ROCKS := 2
## 배(그림 픽셀): 오려 낸 배 그림 정보 · 갑판 위 설 자리(오디세우스, 부하들) · 떠날 때 미끄러지는 빠르기(px/초)
const EXT_JSON := "res://assets/env/cave/exterior.json"
const EXT_DECK := [Vector2(206, 676), Vector2(178, 688), Vector2(232, 664), Vector2(152, 698)]
const SAIL_V := Vector2(-34, -10)
const CAVE_ARRIVE := Vector2(21.5, 21.0)
## 숨는 자리: 왼쪽 벽 그늘(창고 아래)
const HIDE := Vector2(20.5, 39.8)
const LOOK_AT := Vector2(20.3, 34.0)
const WINE_AT := Vector2(18.4, 29.8)
const WINE_SPR := Vector2(17.6, 29.3)
const HEARTH_C := Vector2(27.9, 29.1)
const HEAT_AT := Vector2(30.8, 31.7)
const STAKE_SPR := Vector2(27.5, 16.2)
const STAKE_AT := Vector2(28.9, 17.2)
const CLUB_SPR := Vector2(40.5, 25.1)
const BED_C := Vector2(34.3, 18.5)
const BED_SIDE := Vector2(34.4, 24.7)
const STAB_AT := Vector2(30.0, 20.0)
const GATE_AT := Vector2(36.5, 41.3)
const PEN_C := Vector2(29.4, 41.2)
const GIANT_OUT := Vector2(16.6, 16.2)
const GIANT_IN := Vector2(20.9, 20.5)
const GUARD_AT := Vector2(21.7, 18.0)
## 입구 바위: 막은 자리 · 낮에 굴려 둔 자리(동굴 안 입구 오른쪽)
const ROCK_SHUT := Vector2(19.0, 18.6)
const ROCK_ASIDE := Vector2(23.9, 17.5)
const EXIT_AT := Vector2(16.4, 16.0)
## 입구 굴(그림 픽셀): 바위로 막으면 이 안 칸이 막힌다
const ARCH := Rect2(696, 100, 172, 108)
## 거인이 지키는 자리(포도주 전): [격자, 바라볼 격자 방향]
const POSTS := [[Vector2(30.2, 26.1), Vector2(1, 1)], [Vector2(29.2, 35.8), Vector2(0, 1)], [Vector2(23.9, 19.8), Vector2(1, 0.6)]]
## 1막 밤: 버틸 시간, 순찰 자리(창고 구석 숨는 자리 쪽도 들른다 — 그때 부하를 옮겨야 한다), 둘째 숨을 곳
const NIGHT_TIME := 90.0
const NIGHT_POSTS := [[Vector2(28.9, 25.4), Vector2(-1, 1)], [Vector2(19.7, 31.5), Vector2(-1, 0)], [Vector2(21.7, 37.6), Vector2(-1, 1)],
	[Vector2(33.3, 35.4), Vector2(-0.4, 1)], [Vector2(26.4, 19.2), Vector2(-1, 1)]]
## 둘째 숨을 곳: 오른쪽 벽 그늘(침상 아래)
const HIDE2 := Vector2(40.9, 21.6)
## 봇이 날뛰기에서 거인을 피해 가는 구석들
const FAR_SPOTS := [Vector2(16.1, 27.0), Vector2(24.5, 16.9), Vector2(38.0, 40.1), Vector2(42.1, 25.4), Vector2(21.9, 38.1), Vector2(40.3, 28.4)]
## 5막 날뛰기를 버틸 시간(진짜 이름을 댔으면 더 길다 — 거인이 형제들을 부르지 못하는 속임이 없음)
const RAMPAGE_TIME := 75.0
const RAMPAGE_TIME_NAMED := 95.0
## 달군 말뚝이 식는 시간(초) — 식으면 다시 화덕에서 달궈야 한다
const HOT_TIME := 13.0
## 날뛰는 거인이 벽에 부딪히면 천장에서 돌이 떨어진다: 예고 시간·반지름·피해·개수
const ROCK_WARN := 1.1
const ROCK_R := 26.0
const ROCK_DMG := 26.0
const ROCK_COUNT := 4
## 숫양 배 밑: 거인이 더듬는 동안(GRIP_TIME초) 손힘이 GRIP_DRAIN/초로 빠진다. 상호작용 키 한 번에 GRIP_TAP만큼 다시 움켜쥔다
const GRIP_TIME := 4.5
const GRIP_DRAIN := 0.42
const GRIP_TAP := 0.11
## 3막 포도주: 건넬 잔 수, 잔을 건넬 수 있는 거리(거인 발밑에서)
const CUPS := 3
const GIVE_RADIUS := 64.0
const CARRY_SPEED := 46.0
const RIDE_SPEED := 30.0

static var _cave: Dictionary = {}
static var _bg: Dictionary = {}

var step := -1
var ending_done := false
var giant: Cyclops
var carrying := ""
var gate_open := false
## 입구 바위: 발밑 틀(y 정렬) + 그 안에서 굴러가며 도는 그림
var boulder: Node2D
var boulder_spr: Sprite2D
## 우리 문: 기둥 사이 가로대(코드로 그림) · 여닫을 때 막히는 칸
var gate_node: Node2D
var _gate_cells: Array = []
var _gate_span := Vector2.ZERO
var _gate_hinge := Vector2.ZERO
var _gate_open_span := Vector2.ZERO
var _arch_cells: Array = []
var _aside_cells: Array = []
var wine_sprite: Sprite2D
var stake_sprite: Sprite2D
var hearth_light: PointLight2D
var out_light: PointLight2D
var look_point: Interactable
var wine_point: Interactable
var give_point: Interactable
var stake_point: Interactable
var heat_point: Interactable
var stab_point: Interactable
var gate_point: Interactable
var ram_point: Interactable
var ram: Animal
var sheep: Array = []
var _carry_spr: Sprite2D
var _walk0 := 72.0
var _run0 := 118.0
var _restored := false
var _sword_cd := 0.0
var _riding := false
var _ride_path := PackedVector2Array()
var _ride_said := false
var _flock: Array = []
var _night_t := 0.0
var _rage_t := 0.0
var _hide_at := Vector2.ZERO
## 지금 동굴 밖 배경에 있는지(카메라 범위·어둡기가 다르다)
var outside := false
var _ext_size := Vector2.ZERO
var lost: Array = []
var _hot_t := 0.0
## 떨어지는 돌: [위치, 남은 예고 시간]
var _rocks: Array = []
## 배로 달리기: 다음 돌 던지기까지 남은 시간
var _throw_t := 0.0
## 거인이 쫓기 시작할 때까지 남은 시간 · 다음 길 다시 찾기까지
var _chase_t := 0.0
var _chase_re := 0.0
## 쫓기는 동안 카메라가 따라가는 점(오디세우스와 거인 사이)
var _cam_focus: Node2D
## 배: 오려 낸 그림 · 탄 사람들 · 떠나는 빠르기(0이면 멈춤)
var ship_spr: Sprite2D
var _riders: Array = []
var _sail := 0.0
## 숫양 매달리기: 남은 더듬기 시간(0이면 아님)·손힘(0~1)
var _grip_t := 0.0
var _grip := 1.0
var _grip_bot := 0.0
## 손힘 막대(화면 아래 가운데)
var _grip_ui: CanvasLayer
var _grip_fill: ColorRect
var cups := 0
## 2잔째 이름을 물을 때 진짜 이름을 댔는지
var told_name := false
var _choice: CanvasLayer
var _spot_cd := 0.0
var _tuts: Array = []
var _tut_cur: Array = []
var _tut_t := 0.0
var _tut_gap := 0.0


static func cave() -> Dictionary:
	if _cave.is_empty():
		_cave = JSON.parse_string(FileAccess.get_file_as_string(CAVE_JSON))
	return _cave


static func g(v: Vector2) -> Vector2:
	return Iso.grid_to_world(v)


## 동굴 바닥 아틀라스(줄: cave_stone·cave_dust·cave_straw)
func _make_tileset() -> TileSet:
	var ts := TileSet.new()
	ts.tile_shape = TileSet.TILE_SHAPE_ISOMETRIC
	ts.tile_layout = TileSet.TILE_LAYOUT_DIAMOND_DOWN
	ts.tile_size = Vector2i(64, 32)
	var src := TileSetAtlasSource.new()
	var fa: Dictionary = cave()["floor_atlas"]
	src.texture = AssetLibrary.texture("res://assets/env/cave/" + String(fa["file"]))
	src.texture_region_size = Vector2i(64, 32)
	_source_id = ts.add_source(src)
	var rows: Array = fa["rows"]
	for r in rows.size():
		FLOOR_ROWS[rows[r]] = r
		for v in int(fa["variants"]):
			src.create_tile(Vector2i(v, r))
	return ts


static func bgd() -> Dictionary:
	if _bg.is_empty():
		_bg = JSON.parse_string(FileAccess.get_file_as_string(BG_JSON))
	return _bg


## 안 그림 픽셀 → 월드
static func cpx(p) -> Vector2:
	return CAVE_ORIGIN + Vector2(p[0], p[1])


static func _wpoly(arr: Array) -> PackedVector2Array:
	var out := PackedVector2Array()
	for p in arr:
		out.append(cpx(p))
	return out


func _bg_sprite(file: String, at: Vector2, anchor: Vector2) -> Sprite2D:
	var s := Sprite2D.new()
	s.texture = AssetLibrary.texture("res://assets/env/cave/" + file)
	s.centered = false
	s.offset = -anchor
	s.position = at
	world.add_child(s)
	return s


## 불꽃 띠(8장) → 움직이는 그림. 빛을 받지 않아(어둠 속에서도 밝게) 타오른다
func _flame(key: String, at: Vector2, k := 1.0, fps := 12.0) -> AnimatedSprite2D:
	var m: Dictionary = bgd()[key]
	var tex: Texture2D = AssetLibrary.texture("res://assets/env/cave/" + String(m["file"]))
	var sf := SpriteFrames.new()
	sf.set_animation_speed("default", fps)
	var fw: int = m["frame"][0]
	var fh: int = m["frame"][1]
	for i in int(m["frames"]):
		var at_t := AtlasTexture.new()
		at_t.atlas = tex
		at_t.region = Rect2(i * fw, 0, fw, fh)
		sf.add_frame("default", at_t)
	var f := AnimatedSprite2D.new()
	f.sprite_frames = sf
	f.centered = false
	f.offset = -Vector2(m["anchor"][0], m["anchor"][1])
	f.position = at
	f.scale = Vector2(k, k)
	var mat := CanvasItemMaterial.new()
	mat.light_mode = CanvasItemMaterial.LIGHT_MODE_UNSHADED
	f.material = mat
	f.play("default")
	f.frame = randi() % 8
	f.speed_scale = randf_range(0.9, 1.15)
	world.add_child(f)
	return f


# ── 지형 ─────────────────────────────────────────────
func build() -> void:
	Lines.use("res://data/dialogue/ch3.json")
	chapter_title = Lines.t("meta.chapter_title")
	area_name = Lines.t("meta.area")
	death_text = Lines.t("meta.death")
	var d := bgd()
	var bgsize := Vector2(d["bg"]["size"][0], d["bg"]["size"][1])
	# 격자: 안 그림 + 밖 그림을 다 덮게
	var ext_size := Vector2(1536, 1024)
	var far := Vector2.ZERO
	for corner in [CAVE_ORIGIN + Vector2(bgsize.x, 0), CAVE_ORIGIN + bgsize, CAVE_ORIGIN + Vector2(0, bgsize.y),
			EXT_ORIGIN + Vector2(ext_size.x, 0), EXT_ORIGIN + ext_size, EXT_ORIGIN + Vector2(0, ext_size.y)]:
		var gc := Iso.world_to_grid(corner)
		far = Vector2(maxf(far.x, gc.x), maxf(far.y, gc.y))
	W = ceili(far.x) + 1
	H = ceili(far.y) + 1
	fill(Rect2i(0, 0, W, H), "cave_stone")   # 바닥 칸은 _apply_floor에서 모두 지운다(그림이 바닥)
	canvas_mod.color = Color(0.62, 0.55, 0.6)
	var bg := Sprite2D.new()
	bg.texture = AssetLibrary.texture("res://assets/env/cave/" + String(d["bg"]["file"]))
	bg.centered = false
	bg.position = CAVE_ORIGIN
	bg.z_index = -9
	add_child(bg)
	# 걷는 바닥: 바닥 다각형 안이고 막는 덩어리 밖인 칸
	var walk_poly := _wpoly(d["walk"])
	var solids: Array = []
	for k in d["solid"]:
		solids.append(_wpoly(d["solid"][k]))
	var walk := {}
	var cave_rect := Rect2(CAVE_ORIGIN, bgsize)
	for x in W:
		for y in H:
			var c := Vector2i(x, y)
			var p := g(Vector2(c) + Vector2(0.5, 0.5))
			if not cave_rect.has_point(p) or not Geometry2D.is_point_in_polygon(p, walk_poly):
				continue
			if solids.any(func(sp: PackedVector2Array): return Geometry2D.is_point_in_polygon(p, sp)):
				continue
			walk[c] = true
	# 양 우리 울타리: 기둥 줄을 따라 칸을 막는다(문 틈은 따로 — 여닫음)
	var fence: Array = d["pen"]["fence"]
	var fence_cells := {}
	for i in fence.size() - 1:
		_line_cells(cpx(fence[i]), cpx(fence[i + 1]), fence_cells)
	var gate_pts: Array = d["pen"]["gate"]
	var gc2 := {}
	_line_cells(cpx(gate_pts[0]), cpx(gate_pts[1]), gc2)
	for c in gc2:
		if not fence_cells.has(c) and walk.has(c):
			_gate_cells.append(c)
	for c in fence_cells:
		walk.erase(c)
	# 입구 굴 칸·굴려 둔 바위 자리 칸
	var arch := Rect2(CAVE_ORIGIN + ARCH.position, ARCH.size)
	for c in walk:
		var p := g(Vector2(c) + Vector2(0.5, 0.5))
		if arch.has_point(p) and p.y > arch.position.y + arch.size.y - 40.0:
			_arch_cells.append(c)
		var rel := p - g(ROCK_ASIDE)
		if absf(rel.x) < 80.0 and absf(rel.y) < 34.0:
			_aside_cells.append(c)
	_build_exterior(walk)
	# 막기: 걷는 칸에 닿은 칸만 충돌 모양, 나머지는 길찾기에서만
	for x in W:
		for y in H:
			var c := Vector2i(x, y)
			if walk.has(c):
				continue
			var edge := false
			for dd in [Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1), Vector2i(1, 1), Vector2i(-1, -1), Vector2i(1, -1), Vector2i(-1, 1)]:
				if walk.has(c + dd):
					edge = true
					break
			if edge:
				set_solid(c)
			else:
				solid[c] = true
	# 앞을 가리는 조각(바위·선반·석순): 밑선 y로 인물과 앞뒤를 가른다
	for k in d["overlays"]:
		var o: Dictionary = d["overlays"][k]
		var s := _bg_sprite(String(o["file"]), cpx([o["pos"][0], o["base"]]), Vector2(0, float(o["base"]) - float(o["pos"][1])))
		occluders.append(s)
	# 화덕 불: 큰 불꽃 둘(겹쳐 일렁임)·불티·연기·깜빡이는 빛
	var hf := cpx(d["hearth_fire"])
	var f1 := _flame("cave_fire", hf, 0.78, 12.0)
	var f2 := _flame("cave_fire", hf + Vector2(8, -2), 0.56, 9.0)
	f2.flip_h = true
	f2.modulate = Color(1, 1, 1, 0.85)
	add_embers(f1, Vector2(0, -60), 1.4)
	add_smoke(f1, Vector2(0, -190), 0.9)
	hearth_light = add_light(hf + Vector2(0, -40), Color(1.0, 0.55, 0.25), 1.45, 2.8)
	# 횃불
	for t in d["torches"]:
		var tp := cpx(t) + Vector2(0, -14)
		_flame("cave_torch_fire", tp, 0.8, 14.0)
		add_light(tp + Vector2(0, -10), Color(1.0, 0.6, 0.3), 0.9, 1.1)
	# 말뚝·곤봉·포도주
	stake_sprite = _prop("stake_cold", g(STAKE_SPR))
	stake_sprite.flip_h = true   # 오른쪽 뒷벽을 따라 눕힌다
	_prop("club", g(CLUB_SPR)).flip_h = true
	wine_sprite = _prop("wine_closed", g(WINE_SPR))
	# 우리 문(기둥 사이 가로대 셋)
	gate_node = Node2D.new()
	_gate_hinge = cpx(gate_pts[0])
	_gate_span = cpx(gate_pts[1]) - _gate_hinge
	gate_node.position = _gate_hinge + _gate_span * 0.5   # 앞뒤 가르기는 문 틈 가운데 높이로
	world.add_child(gate_node)
	var back: Vector2 = cpx(fence[1]) - cpx(fence[0])
	_gate_open_span = back.normalized() * _gate_span.length() * 0.95
	_set_gate(false)
	# 입구 바위: 처음엔 옆으로 굴려 둔 상태(거인이 돌아오며 닫는다)
	boulder = Node2D.new()
	world.add_child(boulder)
	boulder_spr = Sprite2D.new()
	var bm: Dictionary = d["props"]["boulder"]
	boulder_spr.texture = AssetLibrary.texture("res://assets/env/cave/" + String(bm["file"]))
	boulder_spr.position = Vector2(0, -float(bm["size"][1]) * 0.5 + 6.0)   # 그림 가운데를 돌림 축으로
	boulder.add_child(boulder_spr)
	_place_boulder(false)
	out_light = add_light(cpx([782, 150]), Color(0.55, 0.65, 1.0), 0.8, 2.0, false)


func _prop(prop_name: String, at: Vector2) -> Sprite2D:
	var m: Dictionary = bgd()["props"][prop_name]
	return _bg_sprite(String(m["file"]), at, Vector2(m["anchor"][0], m["anchor"][1]))


func _set_prop_tex(s: Sprite2D, prop_name: String) -> void:
	var m: Dictionary = bgd()["props"][prop_name]
	s.texture = AssetLibrary.texture("res://assets/env/cave/" + String(m["file"]))
	s.offset = -Vector2(m["anchor"][0], m["anchor"][1])


## a → b 선이 지나는 칸을 모은다
func _line_cells(a: Vector2, b: Vector2, into: Dictionary) -> void:
	var n := maxi(2, ceili(a.distance_to(b) / 6.0))
	for i in n + 1:
		var p := a.lerp(b, float(i) / n)
		var gc := Iso.world_to_grid(p)
		into[Vector2i(floori(gc.x), floori(gc.y))] = true


## 우리 문짝(Codex 그림): 밑변(열린 끝 → 경첩)이 to(열린 끝 → 경첩, 월드)에 놓이게 기울여 붙인다.
## 세로는 그대로 세우고(GATE_K배) 가로·기울기만 맞춘다 — 받은 그림의 기울기가 그림 속 문 틈과 달라서
const GATE_K := 0.24


func _gate_draw(prop_name: String, to: Vector2) -> void:
	for ch in gate_node.get_children():
		ch.queue_free()
	var m: Dictionary = bgd()["props"][prop_name]
	var free := Vector2(m["free"][0], m["free"][1])
	var hinge := Vector2(m["hinge"][0], m["hinge"][1])
	var e := hinge - free
	var a := to.x / e.x
	var c := (to.y - e.y * GATE_K) / e.x
	var sp := Sprite2D.new()
	sp.texture = AssetLibrary.texture("res://assets/env/cave/" + String(m["file"]))
	sp.centered = false
	sp.offset = -hinge
	sp.transform = Transform2D(Vector2(a, c), Vector2(0, GATE_K), _gate_hinge - gate_node.position + Vector2(0, -4))
	gate_node.add_child(sp)


## 동굴 밖 배경 그림을 동굴과 떨어진 곳(EXT_ORIGIN)에 깔고, 격자를 그만큼 넓혀 다각형 밖은 막는다
## (길에 닿은 칸만 충돌 모양을 만들고, 나머지는 길찾기에서만 막아 칸 수천 개의 모양을 만들지 않는다)
func _build_exterior(walk: Dictionary) -> void:
	if EXT_WALK.is_empty() or not ResourceLoader.exists(EXT_TEX):
		return
	var tex: Texture2D = load(EXT_TEX)
	_ext_size = tex.get_size()
	var bg := Sprite2D.new()
	bg.texture = tex
	bg.centered = false
	bg.position = EXT_ORIGIN
	bg.z_index = -9
	add_child(bg)
	var poly := PackedVector2Array(EXT_WALK)
	var rect := Rect2(EXT_ORIGIN, _ext_size)
	for x in W:
		for y in H:
			var c := Vector2i(x, y)
			var p := g(Vector2(c) + Vector2(0.5, 0.5))
			if rect.has_point(p) and Geometry2D.is_point_in_polygon(p - EXT_ORIGIN, poly):
				walk[c] = true
	# 배: 배경에서 오려 낸 그림을 같은 자리에 둔다(끝에 부하를 태우고 떠난다). 사람보다 늘 뒤
	if ResourceLoader.exists(EXT_JSON):
		var sj: Dictionary = JSON.parse_string(FileAccess.get_file_as_string(EXT_JSON))["ship"]
		ship_spr = Sprite2D.new()
		ship_spr.texture = AssetLibrary.texture("res://assets/env/cave/" + String(sj["file"]))
		ship_spr.centered = false
		ship_spr.position = EXT_ORIGIN + Vector2(sj["pos"][0], sj["pos"][1])
		ship_spr.z_index = -8
		add_child(ship_spr)
	for t in EXT_TORCHES:
		add_light(EXT_ORIGIN + Vector2(t), Color(1.0, 0.6, 0.3), 1.1, 1.6)
	add_light(EXT_ORIGIN + EXT_ENTER, Color(1.0, 0.62, 0.35), 0.7, 2.6, false)


## 바닥: 칸 그림은 쓰지 않는다(안·밖 모두 배경 그림이 바닥)
func _apply_floor() -> void:
	super._apply_floor()
	ground.clear()


## 카메라 범위: 동굴 밖이면 배경 그림 안, 안이면 동굴 격자 안
func _set_camera_limits() -> void:
	var r: Rect2
	if outside:
		r = Rect2(EXT_ORIGIN, _ext_size)
		camera.limit_left = int(r.position.x)
		camera.limit_right = int(r.end.x)
		camera.limit_top = int(r.position.y)
		camera.limit_bottom = int(r.end.y)
		return
	var sz: Array = bgd()["bg"]["size"]
	r = Rect2(CAVE_ORIGIN, Vector2(sz[0], sz[1]))
	camera.limit_left = int(r.position.x)
	camera.limit_right = int(r.end.x)
	camera.limit_top = int(r.position.y)
	camera.limit_bottom = int(r.end.y)


func _set_zone(out: bool) -> void:
	outside = out and _ext_size != Vector2.ZERO
	canvas_mod.color = Color(0.78, 0.76, 0.86) if outside else Color(0.62, 0.55, 0.6)
	if camera:
		_set_camera_limits()
		snap_camera()


## 동굴 밖에서 입구에 닿음: 어두워졌다가 동굴 안 입구로
func _enter_cave() -> void:
	Game.cutscene = true
	if Game.hud:
		Game.hud.fade_to(1.0, 0.5)
	get_tree().create_timer(0.6 if Game.hud else 0.0).timeout.connect(func():
		player.global_position = g(CAVE_ARRIVE)
		for i in squad.members.size():
			squad.members[i].global_position = g(CAVE_ARRIVE + Vector2(-1.0 + i * 1.0, -0.8))
		_set_zone(false)
		Game.cutscene = false
		_refresh_marker()
		if Game.hud:
			Game.hud.fade_to(0.0, 0.8))


func _boulder_tex(_closed: bool) -> void:
	pass


func _set_gate(open: bool) -> void:
	gate_open = open
	# 열면 문짝이 경첩 기둥에서 우리 안쪽(뒤 울타리 쪽)으로 젖혀진다
	_gate_draw("gate_open" if open else "gate_closed", -(_gate_open_span if open else _gate_span))
	for c in _gate_cells:
		set_solid(c, not open)


## closed: 입구를 막음(굴 칸도 막힘) / 아니면 동굴 안 입구 오른쪽에 굴려 둠(거인이 직접 굴려 닫고 연다)
func _place_boulder(closed: bool) -> void:
	boulder_spr.rotation = 0.0
	boulder.position = g(ROCK_SHUT if closed else ROCK_ASIDE)
	for c in _arch_cells:
		set_solid(c, closed)
	for c in _aside_cells:
		set_solid(c, not closed)
	if out_light:
		out_light.enabled = not closed


# ── 인물 ─────────────────────────────────────────────
func start() -> void:
	var carry := Game.carry_for(3)
	player = Player.new()
	outside = _ext_size != Vector2.ZERO
	player.position = EXT_ORIGIN + EXT_START if outside else g(CAVE_ARRIVE)
	world.add_child(player)
	_walk0 = player.walk_speed
	_run0 = player.run_speed
	if carry.has("food"):
		player.nutrition.load_state(carry["food"])
	var crew: Array = carry.get("crew", Lines.list("names.crew"))
	if crew.is_empty():
		crew = Lines.list("names.crew")
	for i in crew.size():
		var c := Companion.new()
		c.setup(crew[i][0], crew[i][1])
		c.position = player.position + Vector2(-20 + 20 * i, 14)
		world.add_child(c)
		squad.add_member(c)
	giant = Cyclops.new()
	giant.level = self
	giant.position = g(GIANT_OUT)
	for p in POSTS:
		giant.posts.append([g(p[0]), _gdir(p[1])])
	world.add_child(giant)
	giant.woke.connect(func(): Game.show_hint(Lines.t("hint.stirred")))
	giant.crew_taken.connect(_on_crew_taken)
	# 양 떼(우리 안)와 큰 숫양
	for i in 6:
		var s := Animal.new().setup("sheep")
		s.position = g(PEN_C + Vector2(randf_range(-1.5, 1.5), randf_range(-1.5, 1.5)))
		s.wander_radius = 40.0
		world.add_child(s)
		sheep.append(s)
	ram = Animal.new().setup("sheep")
	ram.cfg = ram.cfg.duplicate()
	ram.cfg["scare"] = 0.0
	ram.cfg["size"] = 2.2
	ram.position = g(PEN_C + Vector2(-1.5, 1.5))
	ram.wander_radius = 26.0
	ram.scale = Vector2(1.35, 1.35)
	ram.modulate = Color(0.95, 0.9, 0.8)
	world.add_child(ram)
	_make_points()
	_set_zone(outside)
	Bgm.play("stealth", 2.0)
	Bgm.amb("sea", 0.5, 2.0)
	Bgm.amb("fire", 0.6, 2.0)
	_set_step(0)
	get_tree().create_timer(1.2).timeout.connect(func():
		if step == 0 and not _restored:
			Game.say(Lines.say("intro")))


func _point(label_id: String, at: Vector2, radius := 30.0, hold := 0.0, parent: Node2D = null) -> Interactable:
	var it := Interactable.new()
	it.label = Lines.t("label." + label_id)
	it.radius = radius
	it.hold_time = hold
	it.enabled = false
	if parent:
		parent.add_child(it)
	else:
		it.position = g(at)
		world.add_child(it)
	return it


func _make_points() -> void:
	look_point = _point("look", LOOK_AT, 40.0)
	look_point.on_use = func(_by): _look()
	wine_point = _point("wine", WINE_AT, 30.0, 0.6)
	wine_point.on_use = func(_by): _take("wine")
	give_point = _point("give", Vector2.ZERO, GIVE_RADIUS, 0.0, giant)
	give_point.on_use = func(_by): _give_wine()
	stake_point = _point("stake", STAKE_AT, 40.0, 0.8)
	stake_point.on_use = func(_by): _take("stake")
	heat_point = _point("heat", HEAT_AT, 40.0, 2.5)
	heat_point.on_use = func(_by): _heat()
	stab_point = _point("stab", STAB_AT, 40.0, 1.2)
	stab_point.on_use = func(_by): _stab()
	gate_point = _point("gate", GATE_AT, 32.0, 1.0)
	gate_point.on_use = func(_by): _open_gate()
	ram_point = _point("ram", Vector2.ZERO, 30.0, 0.8, ram)
	ram_point.on_use = func(_by): _ride()


func _gdir(gv: Vector2) -> Vector2:
	return (g(gv) - g(Vector2.ZERO)).normalized()


func holding_wine() -> bool:
	return carrying == "wine"


## 들기: 포도주(빠르기 그대로) / 말뚝(느리고 뛸 수 없음 — 달리기 속도를 걷기와 같게)
func _take(what: String) -> void:
	carrying = what
	if _carry_spr:
		_carry_spr.queue_free()
	_carry_spr = Sprite2D.new()
	var tex := "wine_closed" if what == "wine" else ("stake_hot" if what == "hot" else "stake_cold")
	var meta: Dictionary = bgd()["props"][tex]
	_carry_spr.texture = AssetLibrary.texture("res://assets/env/cave/" + String(meta["file"]))
	if what == "wine":
		_carry_spr.position = Vector2(0, -62)
		_carry_spr.scale = Vector2(0.7, 0.7)
		wine_point.enabled = false
		wine_sprite.visible = false
		Sfx.play("switch", -6.0)
	else:
		_carry_spr.position = Vector2(0, -26)
		_carry_spr.scale = Vector2(0.5, 0.5)
		player.walk_speed = CARRY_SPEED
		player.run_speed = CARRY_SPEED
		if what == "stake":
			stake_point.enabled = false
			stake_sprite.visible = false
			Sfx.play("winch", -8.0)
	player.add_child(_carry_spr)
	_refresh_marker()


func _drop() -> void:
	carrying = ""
	if _carry_spr:
		_carry_spr.queue_free()
		_carry_spr = null
	player.walk_speed = _walk0
	player.run_speed = _run0


# ── 사건 ─────────────────────────────────────────────
func _look() -> void:
	look_point.enabled = false
	Game.quest_marker = Vector2.INF
	Game.say(Lines.say("look"), _arrival)


## 거인이 돌아와 입구를 막는다(연출)
func _arrival() -> void:
	Game.cutscene = true
	player.script_goal = g(HIDE)
	for i in squad.members.size():
		squad.members[i].global_position = g(HIDE + Vector2(-1.0 + i * 0.9, 1.2))
	Game.shake(5.0)
	Sfx.play("thunder", -4.0)
	camera_target = giant
	giant.global_position = g(GIANT_OUT)
	giant.walk_to(g(GIANT_IN), func():
		giant.walk_to(giant.rock_grip(g(ROCK_ASIDE), g(ROCK_SHUT), false), _close_boulder))


## 거인이 바위 뒤에 붙어 어깨로 밀어 입구를 막는다
func _close_boulder() -> void:
	for c in _aside_cells:
		set_solid(c, false)
	giant.roll_rock(boulder, boulder_spr, g(ROCK_SHUT), false, func():
		_place_boulder(true)
		Sfx.play("stone", 0.0)
		Sfx.play("hit_heavy", -2.0)
		Fx.anim("dust", g(ROCK_SHUT))
		Game.shake(9.0)
		canvas_mod.color = Color(0.36, 0.31, 0.38)
		giant.mode = Cyclops.Mode.WALK
		var tw := create_tween()
		tw.tween_interval(0.6)
		tw.tween_callback(func():
			giant.face(_gdir(Vector2(0, 1)))
			giant.roar(func():
				giant.mode = Cyclops.Mode.WATCH
				Game.say(Lines.say("arrival"), _arrival_done))))


func _arrival_done() -> void:
	camera_target = null
	Game.cutscene = false
	player.script_goal = Vector2.INF
	_start_night()


## 1막: 거인이 부하까지 노리며 순찰한다
func _start_night() -> void:
	giant.posts.clear()
	for pp in NIGHT_POSTS:
		giant.posts.append([g(pp[0]), _gdir(pp[1])])
	giant.watch_time = 7.0
	giant.hunts_crew = true
	giant.post_i = 0
	giant.walk_to(giant.posts[0][0], giant.watch)
	_night_t = NIGHT_TIME
	_hide_at = g(HIDE)
	_set_step(1)


## 밤이 지나 다음 날 저녁: 거인이 양 떼와 돌아와 화덕 곁에 앉는다(2막 낮 준비는 아직 — 바로 3막 포도주)
func _end_night(instant := false) -> void:
	if step != 1:
		return
	step = -2
	Game.cutscene = not instant
	var after := func():
		giant.hunts_crew = false
		giant.watch_time = 9.0
		giant.posts.clear()
		for pp in POSTS:
			giant.posts.append([g(pp[0]), _gdir(pp[1])])
		giant.post_i = 0
		giant.global_position = giant.posts[0][0]
		giant.watch()
		player.global_position = g(HIDE)
		squad.set_mode(Squad.Mode.FOLLOW)
		for i in squad.members.size():
			squad.members[i].global_position = g(HIDE + Vector2(-1.0 + i * 0.9, 1.2))
		Game.cutscene = false
		_set_step(2)
	if instant or Game.hud == null:
		after.call()
		return
	Game.hud.fade_to(1.0, 0.8)
	get_tree().create_timer(1.0).timeout.connect(func():
		after.call()
		Game.hud.show_title(Lines.list("title.evening"))
		Game.hud.fade_to(0.0, 1.2)
		Game.say(Lines.say("evening")))


## 거인이 부하를 알아챘을 때(쫓기 시작)
func on_crew_spotted(c: Node2D) -> void:
	if _spot_cd > 0.0:
		return
	_spot_cd = 6.0
	Game.show_hint(Lines.t("hint.crew_spotted", c.display_name))


## 거인이 부하를 움켜쥠: 끌려간다(잃은 부하는 4장으로 넘어가지 않음)
func _on_crew_taken(c: Node2D) -> void:
	if not c in squad.members:
		return
	squad.members.erase(c)
	for i in squad.members.size():
		squad.members[i].squad_index = i
	lost.append(c.display_name)
	Game.stats["lost"] = Game.stats.get("lost", 0) + 1
	Sfx.at("cry", c.global_position, 0.0)
	Game.shake(6.0)
	Fx.text(c.global_position + Vector2(0, -60), Lines.t("fx.taken", c.display_name), Color(1, 0.35, 0.3))
	var tw := create_tween()
	tw.tween_property(c, "global_position", giant.global_position + Vector2(0, -Cyclops.HEIGHT * 0.7), 0.5)
	tw.parallel().tween_property(c, "modulate:a", 0.0, 0.6)
	tw.tween_callback(c.queue_free)
	c.process_mode = Node.PROCESS_MODE_DISABLED
	c.remove_from_group("actors")
	if lost.size() == 1:
		Game.say(Lines.say("taken"))


## 소리(IsoLevel.noise: 경보·동물 울음 등)는 거인도 듣는다
func noise(pos: Vector2, radius: float, amount: float) -> void:
	super.noise(pos, radius, amount)
	if giant and Combat.ground_dist(pos, giant.global_position) < radius * 1.5:
		giant.hear(pos, amount)


## 미끼 돌이 떨어진 곳(Skills._decoy_land가 부른다): 거인은 넓게 듣는다
func on_decoy(pos: Vector2) -> void:
	if giant and Combat.ground_dist(pos, giant.global_position) < 420.0:
		giant.hear(pos, 1.0)


## 잔 건네기(3막): 마시고 → 취해 휘두르고(구르기로 피함) → "한 잔 더"를 세 번. 두 잔째에 이름을 묻는다
func _give_wine() -> void:
	if carrying != "wine" or giant.mode == Cyclops.Mode.DRINK or giant.mode == Cyclops.Mode.SWIPE:
		return
	give_point.enabled = false
	cups += 1
	giant.face(player.global_position - giant.global_position)
	Fx.text(giant.global_position + Vector2(0, Cyclops.TEXT_Y), Lines.t("fx.cup", [cups, CUPS]), Color(1, 0.8, 0.5))
	if cups >= CUPS:
		_drop()
		giant.drink(cups, func():
			Game.say(Lines.say("cup3"), func():
				Game.quest_marker = Vector2.INF
				giant.walk_to(g(BED_SIDE), _giant_asleep, Cyclops.DRUNK_SPEED, Cyclops.Mode.DRUNK)))
		return
	giant.drink(cups, func():
		if cups == 1:
			Game.say(Lines.say("cup1"), _swipes)
		else:
			Game.say(Lines.say("cup2"), func():
				_ask_name(func(i):
					told_name = i == 1
					Game.stats["told_name"] = 1 if told_name else 0
					Game.say(Lines.say("name_true" if told_name else "name_outis"), _swipes))))
	_refresh_marker()


## 취한 거인이 휘두른다: 잔마다 2 + 잔 번
func _swipes() -> void:
	giant.swipe(3 + cups)
	if cups == 1:
		Game.show_hint(Lines.t("hint.swipe"))


## 이름을 묻는 선택(대화창 아래 단추 둘). 봇은 우티스를 고른다
func _ask_name(cb: Callable) -> void:
	if Game.autoplay:
		cb.call(0)
		return
	_choice = CanvasLayer.new()
	_choice.layer = 30
	_choice.process_mode = Node.PROCESS_MODE_ALWAYS
	add_child(_choice)
	var bg := ColorRect.new()
	bg.color = Color(0, 0, 0, 0.55)
	bg.position = Vector2(150, 236)
	bg.size = Vector2(340, 82)
	_choice.add_child(bg)
	var q := Label.new()
	q.text = Lines.t("choice.name_q")
	q.position = Vector2(150, 242)
	q.size = Vector2(340, 14)
	q.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	q.add_theme_font_size_override("font_size", 9)
	_choice.add_child(q)
	var opts := Lines.list("choice.name")
	for i in opts.size():
		var b := Button.new()
		b.text = opts[i]
		b.position = Vector2(166, 262 + i * 24)
		b.size = Vector2(308, 20)
		b.add_theme_font_size_override("font_size", 8)
		b.pressed.connect(func():
			_choice.queue_free()
			_choice = null
			get_tree().paused = false
			cb.call(i))
		_choice.add_child(b)
		if i == 0:
			b.grab_focus()
	get_tree().paused = true


func _giant_asleep(quiet := false) -> void:
	giant.sleep_on(g(BED_C) + Vector2(8, -14))
	if not quiet:
		Game.say(Lines.say("sleep"))
	_set_step(3)


func _heat() -> void:
	if carrying != "stake":
		return
	Sfx.play("fire_burst", -4.0)
	Fx.spark(player.global_position + Vector2(0, -20), Color(1, 0.6, 0.2), 10)
	_take("hot")
	_hot_t = HOT_TIME
	Game.say(Lines.say("hot"))


func _stab() -> void:
	if carrying != "hot" or giant.mode != Cyclops.Mode.SLEEP:
		return
	stab_point.enabled = false
	_drop()
	Game.cutscene = true
	Game.quest_marker = Vector2.INF
	Sfx.play("cry", 0.0)
	Sfx.play("fire_burst", 0.0)
	Game.shake(14.0)
	Game.hitstop(0.25)
	Fx.spark(giant.eye_pos(), Color(1, 0.5, 0.2), 18)
	Fx.ring(giant.eye_pos(), 40.0, Color(1, 0.3, 0.2), 0.6)
	var tw := create_tween()
	tw.tween_property(giant.body, "modulate", Color(1.6, 0.5, 0.4), 0.15)
	tw.tween_property(giant.body, "modulate", Color(1, 1, 1), 0.6)
	Game.say(Lines.say("stab"), _blinded)


## 눈 먼 거인: 일어나 더듬어 입구로 가서 바위를 치우고 앉는다
## 눈 먼 거인이 일어나 날뛴다(5막 ①)
func _blinded() -> void:
	giant.global_position = g(BED_SIDE)
	giant.z_index = 0
	if not _restored and Game.hud:
		giant.wound(_rampage_start)
		return
	_rampage_start()


func _rampage_start() -> void:
	Game.cutscene = false
	if step >= 5:
		return
	giant.rampage()
	_rage_t = RAMPAGE_TIME_NAMED if told_name else RAMPAGE_TIME
	if step != 4:
		_set_step(4)
	if told_name:
		Game.say(Lines.say("rage_named"))


## 날뛰다 지쳐: 더듬어 입구로 가서 바위를 치우고 앉는다(5막 ②)
func _end_rampage() -> void:
	if Game.autoplay:
		Game.stealth_bot = false
	giant.blind()
	giant.walk_to(giant.rock_grip(g(ROCK_SHUT), g(ROCK_ASIDE), true), _open_boulder, Cyclops.DRUNK_SPEED, Cyclops.Mode.BLIND)
	Game.say(Lines.say("rage_end"))
	_set_step(5)


## 눈 먼 거인이 바위를 붙잡고 뒷걸음질로 끌어 입구를 연다 → 입구 곁에 앉아 지킨다
func _open_boulder() -> void:
	_boulder_tex(false)
	giant.roll_rock(boulder, boulder_spr, g(ROCK_ASIDE), true, func():
		_place_boulder(false)
		Sfx.play("stone", 0.0)
		Fx.anim("dust", g(ROCK_ASIDE))
		Game.shake(6.0)
		giant.walk_to(g(GUARD_AT), _guard_entrance, Cyclops.DRUNK_SPEED, Cyclops.Mode.BLIND))


func _guard_entrance() -> void:
	giant.guard_at(g(GUARD_AT), _gdir(Vector2(-1, 0.2)))
	if not _restored:
		Game.say(Lines.say("blind_guard"))


func _open_gate() -> void:
	gate_point.enabled = false
	_set_gate(true)
	Sfx.play("gate", -4.0)
	ram_point.enabled = true
	_refresh_marker()


## 숫양 배 밑에 매달려 나간다(연출): 양 떼가 앞서 나가고, 거인이 등을 더듬는다
func _ride() -> void:
	if _riding:
		return
	_riding = true
	ram_point.enabled = false
	Game.cutscene = true
	Game.quest_marker = Vector2.INF
	player.visible = false
	player._shape.set_deferred("disabled", true)
	for c in squad.members:
		_hide_member(c, true)
	ram.set_process(false)
	_ride_path = find_path(ram.global_position, g(EXIT_AT))
	camera_target = ram
	# 다른 양들도 차례로 나간다
	_flock.clear()
	for i in sheep.size():
		var s: Animal = sheep[i]
		if not is_instance_valid(s):
			continue
		s.set_process(false)
		_flock.append([s, find_path(s.global_position, g(EXIT_AT + Vector2(randf_range(-1.5, 1.5), -0.2))), 0.6 + i * 0.7])


func _hide_member(c: Companion, hide: bool) -> void:
	c.visible = not hide
	c.process_mode = Node.PROCESS_MODE_DISABLED if hide else Node.PROCESS_MODE_INHERIT
	c._shape.set_deferred("disabled", hide)
	if hide:
		c.remove_from_group("actors")
	elif not c.is_in_group("actors"):
		c.add_to_group("actors")


func _walk_animal(a: Animal, path: PackedVector2Array, speed: float, delta: float) -> bool:
	if path.is_empty():
		return true
	var next := path[0]
	var to := next - a.global_position
	if to.length() < 3.0:
		path.remove_at(0)
		return path.is_empty()
	var v := to.normalized() * speed
	a.global_position += v * delta
	if a.body:
		var key := "walk_%d" % (1 if v.y < -1.0 else 0)
		if a.body.animation != key:
			a.body.play(key)
		a.body.flip_h = v.x < 0.0
	return false


func _update_ride(delta: float) -> void:
	for f in _flock:
		f[2] -= delta
		if f[2] <= 0.0 and is_instance_valid(f[0]):
			if _walk_animal(f[0], f[1], RIDE_SPEED * 1.1, delta):
				f[0].visible = false
	if not _ride_said and ram.global_position.distance_to(giant.global_position) < 90.0:
		_ride_said = true
		giant.face(ram.global_position - giant.global_position)
		_grip_t = GRIP_TIME
		_grip = 1.0
		_show_grip(true)
		Sfx.at("roar", giant.global_position, -10.0)
		Game.tutorial(Lines.t("tut.grip"))
		return
	if _grip_t > 0.0:
		_update_grip(delta)
		return
	player.global_position = ram.global_position
	if _walk_animal(ram, _ride_path, RIDE_SPEED, delta):
		_escaped()


## 거인이 숫양 등을 더듬는 동안: 상호작용 키를 연타해 털을 움켜쥔다. 손힘이 다 빠지면 거인이 잡아챈다(다치고 다시 매달림)
func _show_grip(on: bool) -> void:
	if not on:
		if _grip_ui:
			_grip_ui.queue_free()
			_grip_ui = null
		return
	_grip_ui = CanvasLayer.new()
	_grip_ui.layer = 20
	add_child(_grip_ui)
	var bg := ColorRect.new()
	bg.color = Color(0, 0, 0, 0.7)
	bg.position = Vector2(240, 226)
	bg.size = Vector2(160, 9)
	_grip_ui.add_child(bg)
	_grip_fill = ColorRect.new()
	_grip_fill.position = Vector2(242, 228)
	_grip_fill.size = Vector2(156, 5)
	_grip_ui.add_child(_grip_fill)
	var lb := Label.new()
	lb.text = Lines.t("fx.grip")
	lb.position = Vector2(240, 212)
	lb.size = Vector2(160, 12)
	lb.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lb.add_theme_font_size_override("font_size", 8)
	_grip_ui.add_child(lb)


func _update_grip(delta: float) -> void:
	_grip_t -= delta
	_grip -= GRIP_DRAIN * delta
	if _grip_fill:
		_grip_fill.size.x = 156.0 * clampf(_grip, 0.0, 1.0)
		_grip_fill.color = Color(1.0, 0.85, 0.4).lerp(Color(1, 0.25, 0.2), 1.0 - clampf(_grip, 0.0, 1.0))
	var tap := Input.is_action_just_pressed("interact")
	if Game.autoplay:
		_grip_bot -= delta
		tap = _grip_bot <= 0.0
		if tap:
			_grip_bot = 0.16
	if tap:
		_grip = minf(1.0, _grip + GRIP_TAP)
		Fx.spark(ram.global_position + Vector2(0, -6), Color(0.95, 0.9, 0.8), 2)
	if fmod(_grip_t, 0.6) < delta:
		Game.shake(1.5)
	if _grip <= 0.0:
		Game.shake(8.0)
		Sfx.at("hit_heavy", ram.global_position, 0.0)
		Fx.text(ram.global_position + Vector2(0, -40), Lines.t("fx.slip"), Color(1, 0.4, 0.3))
		player.take_hit(Cyclops.WAKE_GRAB, giant, 0.0, true)
		_grip = 0.55
		_grip_t += 1.5
		if not player.is_alive():
			_grip_t = 0.0
			_show_grip(false)
			Game.tutorial_done()
		return
	if _grip_t <= 0.0:
		_grip_t = 0.0
		_show_grip(false)
		Game.tutorial_done()
		Game.say(Lines.say("ride"))


func _escaped() -> void:
	_riding = false
	if _ext_size != Vector2.ZERO:
		_escape_out()
		return
	step = 6
	camera_target = null
	player.visible = true
	player.global_position = g(EXIT_AT + Vector2(-1.2, 0.6))
	player._shape.set_deferred("disabled", false)
	for i in squad.members.size():
		var c: Companion = squad.members[i]
		_hide_member(c, false)
		c.global_position = g(EXIT_AT + Vector2(-0.5 + i * 0.8, 1.0))
	Game.set_objective(chapter_title, Lines.t("objective.done"))
	if Game.hud:
		Game.hud.show_title(Lines.list("title.clear"))
	Bgm.sting("victory")
	Game.say(Lines.say("ending"), func():
		Game.shake(10.0)
		Sfx.play("stone", 0.0)
		Game.cutscene = false
		_end_chapter())


## 동굴 밖 입구로 옮겨 배까지 달린다: 날이 밝고, 눈 먼 거인이 입구에 서서 소리 나는 쪽으로 바위를 던진다
func _escape_out() -> void:
	Game.cutscene = true
	camera_target = null
	if Game.hud:
		Game.hud.fade_to(1.0, 0.5)
	get_tree().create_timer(0.6 if Game.hud else 0.0).timeout.connect(func():
		_run_setup()
		if Game.hud:
			Game.hud.fade_to(0.0, 0.8)
		Game.say(Lines.say("run"), func():
			Game.cutscene = false
			_refresh_marker()))


func _run_setup() -> void:
	step = 6
	player.visible = true
	player._shape.set_deferred("disabled", false)
	player.global_position = EXT_ORIGIN + EXT_EXIT
	for i in squad.members.size():
		var c: Companion = squad.members[i]
		_hide_member(c, false)
		c.global_position = EXT_ORIGIN + EXT_EXIT + Vector2(-26 + i * 22, 14 + (i % 2) * 8)
	squad.set_mode(Squad.Mode.FOLLOW)
	# 양 떼는 입구 앞 마당에 흩어져 풀을 찾는다
	var flock := sheep.duplicate()
	flock.append(ram)
	for i in flock.size():
		var a: Animal = flock[i]
		if not is_instance_valid(a):
			continue
		a.visible = true
		a.global_position = EXT_ORIGIN + EXT_EXIT + Vector2(30 + (i % 4) * 26, -10 + (i / 4) * 22)
		a.home = a.global_position
		a.set_process(true)
	# 거인: 입구에 서서(눈 멀어 더듬기만) 포효
	giant.blind()
	giant._goal = Vector2.INF
	giant._on_arrive = Callable()
	giant.global_position = EXT_ORIGIN + EXT_GIANT
	giant.face(EXT_BOARD - EXT_GIANT)
	_throw_t = RUN_HEAD + 1.2
	_chase_t = RUN_HEAD
	if _cam_focus == null:
		_cam_focus = Node2D.new()
		add_child(_cam_focus)
	_cam_focus.global_position = player.global_position
	camera_target = _cam_focus
	_set_zone(true)
	canvas_mod.color = Color(0.74, 0.74, 0.88)   # 새벽
	Bgm.amb("fire", 0.0, 2.0)
	Bgm.amb("sea", 0.8, 2.0)
	Bgm.play("battle", 1.0)
	if Game.autoplay:   # 봇: 쫓기는 동안은 뛴다(지치면 걷는다)
		Game.stealth_bot = false
	_save_checkpoint("run")
	Game.set_objective(chapter_title, Lines.t("objective.run"))
	if Game.hud:
		Game.hud.show_title(Lines.list("title.run"))


## 달리는 동안: 틈마다 포효하고 오디세우스 앞쪽(달려가는 쪽)에 돌을 던진다. 널판 끝에 닿으면 배에 오른다
func _update_run(delta: float) -> void:
	_update_rocks(delta)
	if Game.cutscene:
		return
	if player.global_position.distance_to(EXT_ORIGIN + EXT_BOARD) < 34.0:
		_board()
		return
	_run_giant(delta)


## 쫓는 거인: 발소리(오디세우스)를 따라 더듬어 걷고, 닿으면 움켜잡거나 내려친다(곁의 부하는 끌려간다), 멀어지면 멈춰 던진다
func _run_giant(delta: float) -> void:
	if _cam_focus and camera_target == _cam_focus:
		var gd := player.global_position.distance_to(giant.global_position)
		var k := RUN_CAM_K * clampf((RUN_CAM_R - gd) / 160.0, 0.0, 1.0)
		var want := player.global_position.lerp(giant.global_position + Vector2(0, -Cyclops.HEIGHT * 0.4), k)
		_cam_focus.global_position = _cam_focus.global_position.lerp(want, minf(1.0, delta * 3.0))
	if not player.is_alive():
		return
	_chase_t -= delta
	_throw_t -= delta
	if giant.mode in [Cyclops.Mode.ROAR, Cyclops.Mode.ATTACK]:
		return
	if _chase_t > 0.0:
		return
	var d := Combat.ground_dist(giant.global_position, player.global_position)
	if d < RUN_REACH and giant._cd <= 0.0:
		giant._after_attack = Cyclops.Mode.BLIND
		giant._start_attack(Cyclops.GRAB if d > 60.0 else Cyclops.SLAM, player.global_position)
		giant._cd = 1.6
		if giant._say_cd <= 0.0:
			giant._say_cd = 5.0
			Fx.text(giant.global_position + Vector2(0, Cyclops.TEXT_Y), Lines.t("fx.who"), Color(1, 0.5, 0.35))
		return
	if _throw_t <= 0.0 and d > RUN_FAR:
		_throw_t = RUN_THROW + randf_range(-0.4, 0.4)
		_throw_rocks()
		return
	_chase_re -= delta
	if _chase_re <= 0.0 or giant.mode != Cyclops.Mode.BLIND or giant._goal == Vector2.INF:
		_chase_re = 0.4
		var sp := lerpf(RUN_CHASE, RUN_CHASE_FAR, clampf((d - 150.0) / 150.0, 0.0, 1.0))
		giant.walk_to(player.global_position, Callable(), sp, Cyclops.Mode.BLIND)


## 거인은 발소리 난 쪽으로 던진다: 길 양옆(달리는 길에서 비켜서)과 앞쪽 멀리. 멈춰 서 있으면 발밑으로도 던진다
## (부하는 오디세우스 발자국을 따라오므로 길 위 한가운데는 비워 둔다 — 부하를 지키는 일은 거기서 서두르지 않는 것)
func _throw_rocks() -> void:
	var p := player.global_position
	var to_ship := (EXT_ORIGIN + EXT_BOARD - p).normalized()
	var side := Vector2(-to_ship.y, to_ship.x * 0.5).normalized()
	var spots: Array = []
	if player.velocity.length() < 20.0:
		spots.append(p)
	var tries := 0
	while spots.size() < RUN_ROCKS + (1 if spots.size() > 0 else 0) and tries < 24:
		tries += 1
		var at: Vector2 = p + to_ship * randf_range(60.0, 200.0) + side * randf_range(46.0, 90.0) * (1.0 if randf() < 0.5 else -1.0)
		if is_blocked_world(at) or Combat.ground_dist(at, p) < ROCK_R + 20.0:
			continue
		if squad.members.any(func(c): return is_instance_valid(c) and Combat.ground_dist(at, c.global_position) < ROCK_R + 40.0):
			continue
		spots.append(at)
	if spots.is_empty():
		return
	# 팔을 휘둘러(곤봉 내려치기 동작) 0.45초에 손을 떠난다 — 손에서 포물선으로 날아가 예고 원이 다 찰 때 떨어진다
	Sfx.at("roar", giant.global_position, -12.0)
	giant.hurl(spots[0], 0.45, func():
		if step != 6:
			return
		for at in spots:
			_drop_rock(at, ROCK_WARN + 0.3 + randf_range(0.0, 0.4), -1.0, _hand())
		Sfx.at("stone", giant.global_position, -4.0), func(): giant.blind())


## 거인 손 높이(던지는 바위가 떠나는 곳)
func _hand() -> Vector2:
	return giant.global_position + Vector2(giant.facing.x * 30.0, -Cyclops.HEIGHT * 0.85)


## 배에 오른다: 널판을 올라 갑판에 서고, 마지막 대사 동안 배가 바다로 미끄러진다. 거인의 마지막 바위가 배 곁 바다에 떨어진다
func _board() -> void:
	Game.cutscene = true
	camera_target = null
	# 거인은 바닷가에서 멈춰 울부짖는다(배까지는 못 따라온다)
	giant.blind()
	giant._goal = Vector2.INF
	giant.roar(func(): giant.blind())
	Game.quest_marker = Vector2.INF
	player.velocity = Vector2.ZERO
	Game.set_objective(chapter_title, Lines.t("objective.done"))
	_riders = [player]
	_riders.append_array(squad.members)
	for i in _riders.size():
		var a: Actor = _riders[i]
		a.set_physics_process(false)   # 생각·걸음을 멈추고 연출이 옮긴다(그림 재생은 계속)
		a.velocity = Vector2.ZERO
		a._shape.set_deferred("disabled", true)
		if a.has_method("play"):
			a.play("walk")
		var spot: Vector2 = EXT_ORIGIN + EXT_DECK[mini(i, EXT_DECK.size() - 1)]
		var tw := create_tween()
		tw.tween_interval(i * 0.25)
		tw.tween_property(a, "global_position", EXT_ORIGIN + EXT_BOARD + Vector2(-8, -10), 0.5)
		tw.tween_property(a, "global_position", spot, 0.9)
		tw.tween_callback(func():
			if a.has_method("play"):
				a.play("idle"))
	get_tree().create_timer(1.6 + _riders.size() * 0.25).timeout.connect(_sail_away)


func _sail_away() -> void:
	_sail = 0.4
	if Game.hud:
		Game.hud.show_title(Lines.list("title.clear"))
	Bgm.sting("victory")
	Game.say(Lines.say("ending"), func():
		# 마지막 바위: 배 곁 바다에 떨어져 물보라 — 배가 밀려 빨라진다
		Sfx.at("roar", giant.global_position, -6.0)
		_drop_rock(ship_spr.position + Vector2(250, 330) if ship_spr else EXT_ORIGIN + EXT_BOARD + Vector2(-120, 40), 1.4, 0.5, _hand())
		get_tree().create_timer(1.5).timeout.connect(func():
			_sail = 1.6
			Game.shake(10.0))
		get_tree().create_timer(4.0).timeout.connect(func():
			Game.cutscene = false
			_end_chapter()))


func _update_sail(delta: float) -> void:
	if _sail <= 0.0 or ship_spr == null:
		return
	var v := SAIL_V * _sail * delta
	ship_spr.position += v
	for a in _riders:
		if is_instance_valid(a):
			a.global_position += v


func _end_chapter() -> void:
	if ending_done:
		return
	ending_done = true
	Game.mark_cleared(3)
	Game.set_carry(4, {"food": player.nutrition.state(), "crew": squad.members.map(func(c): return [c.role, c.display_name])})
	Game.chapter_cleared.emit(Game.stats.duplicate())


# ── 단계 ──────────────────────────────────────────────
func _set_step(s: int) -> void:
	step = s
	match s:
		0:
			look_point.enabled = true
			Game.set_objective(chapter_title, Lines.t("objective.look"))
		1:
			_save_checkpoint("cave")
			if Game.hud:
				Game.hud.show_title(Lines.list("title.cave"))
			_tut(Lines.t("tut.night_hold"), func(): return squad.mode == Squad.Mode.HOLD, 16.0)
			_tut(Lines.t("tut.smell"), func(): return false, 10.0)
			_tut(Lines.t("tut.decoy"), func(): return false, 10.0)
		2:
			_save_checkpoint("wine")
			wine_point.enabled = true
			_tut(Lines.t("tut.sight"), func(): return carrying == "wine", 16.0)
			_tut(Lines.t("tut.wine_dodge"), func(): return squad.mode == Squad.Mode.HOLD, 14.0)
			if Game.autoplay:   # 봇: 휘두르는 거인 곁에 부하를 데려가지 않고, 걷기만 한다(구를 힘을 남김)
				squad.command(Squad.Mode.HOLD, g(HIDE))
				Game.stealth_bot = true
		3:
			_save_checkpoint("sleep")
			stake_point.enabled = true
			_tut(Lines.t("tut.carry"), func(): return carrying == "hot", 20.0)
		4:
			_save_checkpoint("blind")
			if Game.hud and not _restored:
				Game.hud.show_title(Lines.list("title.rampage"))
			_tut(Lines.t("tut.rage_still"), func(): return squad.mode == Squad.Mode.HOLD, 14.0)
			_tut(Lines.t("tut.rage_decoy"), func(): return false, 12.0)
			if Game.autoplay:   # 봇: 부하를 세우고 제자리에서 버틴다
				squad.command(Squad.Mode.HOLD, player.global_position)
		5:
			squad.set_mode(Squad.Mode.FOLLOW)
			gate_point.enabled = not gate_open
			ram_point.enabled = gate_open
			if Game.hud and not _restored:
				Game.hud.show_title(Lines.list("title.blind"))
			_tut(Lines.t("tut.hide"), func(): return gate_open, 16.0)
	_refresh_marker()


## 목표 표시·목표 글: 지금 들고 있는 것에 따라
func _refresh_marker() -> void:
	var at := Vector2.INF
	var obj := ""
	match step:
		0:
			at = EXT_ORIGIN + EXT_ENTER if outside else look_point.global_position
			obj = "look"
		1:
			at = _hide_at
			obj = ""
			Game.set_objective(chapter_title, Lines.t("objective.night" if _hide_at == g(HIDE) else "objective.night_move", ceili(_night_t)))
		4:
			obj = ""
			Game.set_objective(chapter_title, Lines.t("objective.rampage", ceili(_rage_t)))
			at = Game.quest_marker if Game.autoplay else Vector2.INF
		2:
			if carrying == "wine" and giant.mode in [Cyclops.Mode.SWIPE, Cyclops.Mode.DRINK, Cyclops.Mode.ATTACK] and cups > 0:
				at = _open_spot(giant.global_position, player.global_position - giant.global_position, 140.0) if Game.autoplay else Vector2.INF
				obj = "dodge"
			elif carrying == "wine":
				at = giant.global_position
				obj = "give" if cups == 0 else "give_more"
			else:
				at = wine_point.global_position
				obj = "wine"
		3:
			match carrying:
				"stake":
					at = heat_point.global_position
					obj = "heat"
				"hot":
					at = stab_point.global_position
					obj = "stab"
				_:
					at = stake_point.global_position
					obj = "stake"
		5:
			at = ram.global_position if gate_open else gate_point.global_position
			obj = "ram" if gate_open else "gate"
		6:
			if outside:
				at = EXT_ORIGIN + EXT_BOARD
				obj = "run"
	if obj != "":
		Game.set_objective(chapter_title, Lines.t("objective." + obj))
	if not Game.cutscene:
		Game.quest_marker = at


# ── 체크포인트 ──────────────────────────────────────
func _save_checkpoint(id: String) -> void:
	if _restored and Game.checkpoint.get("id", "") == id:
		return
	Game.checkpoint = {"chapter": 3, "id": id, "stats": Game.stats.duplicate(), "food": player.nutrition.state(),
		"crew": squad.members.map(func(c): return [c.role, c.display_name])}
	Game.save_progress()
	Sfx.play("checkpoint", -8.0)
	Fx.text(player.global_position + Vector2(0, -64), Lines.t("fx.checkpoint"), Color(0.55, 0.85, 1.0))
	Fx.icon(player.global_position + Vector2(0, -78), "checkpoint", "", Color.WHITE)


func checkpoint_name(id: String) -> String:
	return {"cave": "첫날 밤", "wine": "포도주", "sleep": "거인이 잠듦", "blind": "외눈을 찌름", "run": "동굴 밖"}.get(id, id)


func restore_checkpoint(cp: Dictionary) -> void:
	player.nutrition.load_state(cp.get("food", {}))
	var keep: Array = cp.get("crew", []).map(func(m): return m[1])
	for c in squad.members.duplicate():
		if not c.display_name in keep:
			squad.members.erase(c)
			c.queue_free()
	for i in squad.members.size():
		squad.members[i].squad_index = i
	_restored = true
	skip_to(String(cp["id"]))
	if Game.hud:
		Game.hud.clear_story()
	Game.show_hint(Lines.t("hint.checkpoint"))


## 검증용 --start=cave|wine|sleep|blind|rocks|escape|ending|run
func skip_to(id: String) -> void:
	_tut_clear()
	if _cam_focus and camera_target == _cam_focus:
		camera_target = null
	match id:
		"cave":
			if step >= 1:
				return
			look_point.enabled = false
			_set_zone(false)
			_place_boulder(true)
			canvas_mod.color = Color(0.36, 0.31, 0.38)
			player.global_position = g(HIDE)
			for i in squad.members.size():
				squad.members[i].global_position = g(HIDE + Vector2(-1.0 + i * 0.9, 1.2))
			_start_night()
			giant.global_position = giant.posts[0][0]
			giant.watch()
		"wine":
			skip_to("cave")
			_end_night(true)
		"sleep":
			skip_to("wine")
			wine_point.enabled = false
			player.global_position = g(STAB_AT + Vector2(-2.0, -1.5))
			_giant_asleep(true)
		"blind":
			skip_to("sleep")
			stake_point.enabled = false
			stake_sprite.visible = false
			player.global_position = g(STAB_AT + Vector2(-1.5, 0.5))
			_blinded()
		"escape":
			skip_to("blind")
			giant.blind()
			_place_boulder(false)
			giant.guard_at(g(GUARD_AT), _gdir(Vector2(-1, 0.2)))
			_set_step(5)
		"rocks":   # 확인용: 날뛰기 + 곁 천장에서 돌이 떨어짐
			skip_to("blind")
			get_tree().create_timer(0.5).timeout.connect(func(): on_giant_wall(player.global_position + Vector2(40, 0)))
		"ending":
			skip_to("escape")
			_open_gate()
			player.global_position = ram.global_position
			_ride()
		"run":   # 숫양에서 내린 뒤 동굴 밖(밖 배경이 없으면 동굴 안 입구에서 끝)
			skip_to("escape")
			_open_gate()
			if _ext_size == Vector2.ZERO:
				_escaped()
				return
			_tut_clear()
			Game.cutscene = false
			_run_setup()
			_refresh_marker()


func report() -> Dictionary:
	return {"ending": ending_done, "step": step, "carrying": carrying, "gate_open": gate_open,
		"giant": Cyclops.Mode.keys()[giant.mode], "giant_cell": Iso.world_to_grid(giant.global_position).snapped(Vector2(0.1, 0.1)),
		"crew": squad.members.size(), "lost": lost, "downs": Game.stats.get("downs", 0), "giant_seen": Game.stats.get("giant_seen", 0), "cups": cups, "told_name": told_name, "swings": giant.swings}


func result_info(st: Dictionary) -> Dictionary:
	var t: float = st.get("time", 0.0)
	var seen: int = st.get("giant_seen", 0)
	var badge := ""
	if lost.is_empty():
		badge = "칭호 「아무도 아닌 자」 — 부하를 하나도 잃지 않고 빠져나옴"
	return {"head": "CHAPTER 3 클리어", "title": "폴리페모스의 동굴을 빠져나왔다", "badge": badge,
		"badge_hint": "부하를 하나도 잃지 않고 빠져나오면 칭호를 얻는다",
		"rows": [
			"시간 %d분 %02d초   ·   거인에게 들킴 %d   ·   다시 하기 %d" % [int(t) / 60, int(t) % 60, seen, st.get("retries", 0)],
			"함께 나온 부하 %d   ·   잃은 부하 %d   ·   먹은 횟수 %d" % [squad.members.size(), lost.size(), st.get("meals", 0)],
		],
		"next": "다음: CHAPTER 4 — 키르케의 섬 (준비 중). 포세이돈이 바다를 거칠게 할 것이다"}


# ── 매 프레임 ─────────────────────────────────────────
func _process(delta: float) -> void:
	super._process(delta)
	_update_tut(delta)
	if _riding:
		_update_ride(delta)
		return
	_update_sail(delta)
	if step == 6 and outside and not ending_done:
		_update_run(delta)
		return
	if step >= 6 or player == null:
		return
	_sword_cd -= delta
	_spot_cd -= delta
	# 칼로 거인을 치면: 튕겨 나온다(정면으로는 못 이김)
	if _sword_cd <= 0.0 and player.state == Actor.St.ATTACK and giant.visible \
			and Combat.ground_dist(player.global_position, giant.global_position) < 60.0:
		_sword_cd = 5.0
		Fx.spark(giant.global_position + Vector2(0, -40), Color(1, 0.9, 0.6), 6)
		Sfx.at("block", giant.global_position, -4.0)
		Game.show_hint(Lines.t("hint.no_sword"))
	_update_rocks(delta)
	if outside and step == 0 and not Game.cutscene and player.global_position.distance_to(EXT_ORIGIN + EXT_ENTER) < 40.0:
		_enter_cave()
	match step:
		1:
			_update_night(delta)
		4:
			_bot_rampage(delta)
			_rage_t -= delta
			if fmod(_rage_t, 1.0) > fmod(_rage_t + delta, 1.0):
				_refresh_marker()
			if _rage_t <= 0.0 and giant.mode in [Cyclops.Mode.RAMPAGE, Cyclops.Mode.STUNNED]:
				_end_rampage()
		2:
			give_point.enabled = carrying == "wine" and (giant.mode == Cyclops.Mode.WAIT_WINE \
					or (cups == 0 and giant.mode in [Cyclops.Mode.WATCH, Cyclops.Mode.WALK, Cyclops.Mode.CHASE]))
			if carrying == "wine":
				_refresh_marker()
			_bot_dodge()
		3:
			heat_point.enabled = carrying == "stake"
			stab_point.enabled = carrying == "hot"
			if carrying == "hot" and not Game.cutscene:
				var before := ceili(_hot_t)
				_hot_t -= delta
				if ceili(_hot_t) != before:
					Game.set_objective(chapter_title, Lines.t("objective.stab_t", maxi(0, ceili(_hot_t))))
				if _hot_t <= 0.0:
					_take("stake")
					Sfx.play("torch_out", -4.0)
					Game.show_hint(Lines.t("hint.cooled"))
		5:
			if gate_open and not Game.cutscene:
				Game.quest_marker = ram.global_position
			# 맨몸으로 입구에 다가가면: 거인 손이 막는다
			if giant.mode == Cyclops.Mode.ATTACK and Combat.ground_dist(player.global_position, g(ROCK_SHUT)) < 70.0 and _grab_hint <= 0.0:
				_grab_hint = 8.0
				Game.show_hint(Lines.t("hint.grabbed"))
			_grab_hint -= delta


var _grab_hint := 0.0
var _bot_t := 0.0


## 봇: from에서 want 쪽에 가까운 방향으로 dist 떨어진, 둘레가 트인 자리(구석에 몰려 구를 곳이 없지 않게)
func _open_spot(from: Vector2, want: Vector2, dist: float) -> Vector2:
	var best := from + want.normalized() * dist
	var bs := -INF
	for i in 16:
		var v := Vector2.RIGHT.rotated(TAU * i / 16.0)
		var at := from + v * dist
		if is_blocked_world(at):
			continue
		var open := 0
		for j in 8:
			if not is_blocked_world(at + Vector2.RIGHT.rotated(TAU * j / 8.0) * 56.0):
				open += 1
		var sc := open * 2.0 + v.dot(want.normalized())
		if sc > bs:
			bs = sc
			best = at
	return best


## 봇(--auto): 거인 공격 예고 원 안에서 맞기 직전이면 원 밖으로 구른다(사람이 하는 그대로)
func _bot_dodge() -> void:
	if not Game.autoplay or player.state == Actor.St.DODGE:
		return
	var k := giant.danger_at(player.global_position)
	if k > 0.55:
		# 예고 원 밖으로: 옆으로 구른다(뒤가 막혔으면 뒤로 굴러도 원 안에 남는다)
		var to := (player.global_position - giant.global_position).normalized()
		var away := to.orthogonal()
		if is_blocked_world(player.global_position + away * 50.0):
			away = -away
		if is_blocked_world(player.global_position + away * 50.0):
			away = to
		player.face(away)
		player.inp["move"] = away
		player._start_dodge()


## 봇(--auto): 날뛰는 동안 거인에게서 먼 곳으로 걸어서(뛰면 들림) 피하고, 거인이 사람에게 다가오면 미끼 돌을 반대쪽에 던진다
func _bot_rampage(delta: float) -> void:
	if not Game.autoplay:
		return
	Game.stealth_bot = true   # 잠입 봇처럼 걷기만(적이 없어 다른 행동은 같다)
	# 떨어지는 돌 예고 원 안이면 밖으로 구른다(거인이 벽에 부딪혀 멈칫한 동안이라 소리가 나도 괜찮다)
	if player.state != Actor.St.DODGE:
		for r in _rocks:
			if float(r[1]) < 0.7 and Combat.ground_dist(r[0], player.global_position) < ROCK_R + 10.0:
				var away := (player.global_position - Vector2(r[0])).normalized()
				if away.length() < 0.1:
					away = Vector2(1, 0)
				player.face(away)
				player.inp["move"] = away
				player._start_dodge()
				break
	_bot_t -= delta
	if _bot_t > 0.0:
		return
	_bot_t = 1.0
	var gp := giant.global_position
	var best := player.global_position
	var bd := -1.0
	for c in FAR_SPOTS:
		var w := g(c)
		var d := Combat.ground_dist(w, gp)
		if d > bd:
			bd = d
			best = w
	Game.quest_marker = best
	var close := Combat.ground_dist(gp, player.global_position) < 200.0
	for m in squad.members:
		if Combat.ground_dist(gp, m.global_position) < 200.0:
			close = true
	if close and giant.mode == Cyclops.Mode.RAMPAGE:
		Skills.throw_decoy(player.global_position + Vector2(0, -2), _decoy_spot(gp))
		_bot_t = 5.0


## 봇 미끼 돌 자리: 거인에게 가장 가까운 사람의 반대쪽, 오디세우스·부하 누구에게서든 140 넘게 떨어진 곳
## (오디세우스 반대쪽에만 던지면 거인 너머에 숨은 부하 곁에 떨어져 거인이 부하에게 돌진했다)
func _decoy_spot(gp: Vector2) -> Vector2:
	var people: Array = [player]
	people.append_array(squad.members)
	var threat: Node2D = player
	for m in people:
		if Combat.ground_dist(gp, m.global_position) < Combat.ground_dist(gp, threat.global_position):
			threat = m
	var dir := (gp - threat.global_position).normalized()
	if dir.length() < 0.1:
		dir = Vector2(1, 0)
	var spots: Array = []
	for k in [0.0, 0.6, -0.6, 1.2, -1.2, PI]:
		spots.append(gp + dir.rotated(k) * 160.0)
	for c in FAR_SPOTS:
		spots.append(g(c))
	var best: Vector2 = spots[0]
	var best_d := -1.0
	for at in spots:
		if is_blocked_world(at):
			continue
		var nearest := INF
		for m in people:
			nearest = minf(nearest, Combat.ground_dist(at, m.global_position))
		if nearest > 140.0:
			return at
		if nearest > best_d:
			best_d = nearest
			best = at
	return best


## 날뛰는 거인이 벽·바위에 부딪힘(Cyclops가 부른다): 천장에서 돌이 떨어진다 — 둘레 몇 곳 + 오디세우스가 가까우면 그 자리
func on_giant_wall(pos: Vector2) -> void:
	var spots: Array = []
	if Combat.ground_dist(pos, player.global_position) < 300.0:
		spots.append(player.global_position)
	var tries := 0
	while spots.size() < ROCK_COUNT and tries < 30:
		tries += 1
		var at := pos + Vector2(randf_range(-220, 220), randf_range(-110, 110))
		if not is_blocked_world(at):
			spots.append(at)
	for at in spots:
		_drop_rock(at, ROCK_WARN + randf_range(0.0, 0.5))
	Sfx.play("stone", -6.0)


## 떨어지는 돌: 입구 바위 그림을 작게(동굴 돌과 같은 결) 돌리며 떨군다 — [자리, 남은 시간, 그림, 도는 빠르기, 처음 시간]
## from이 있으면 거기서(거인 손) 포물선으로 날아온다 — [.., 처음 시간, 떠난 곳]
func _drop_rock(at: Vector2, t: float, k := -1.0, from := Vector2.INF) -> void:
	var rs := Sprite2D.new()
	var bm: Dictionary = bgd()["props"]["boulder"]
	rs.texture = AssetLibrary.texture("res://assets/env/cave/" + String(bm["file"]))
	if k < 0.0:
		k = randf_range(0.16, 0.24)
	rs.scale = Vector2(k, k)
	rs.rotation = randf() * TAU
	rs.position = at + Vector2(0, -400)
	rs.z_index = 40
	fx_layer.add_child(rs)
	_rocks.append([at, t, rs, randf_range(-5.0, 5.0), t, from])


func _update_rocks(delta: float) -> void:
	for r in _rocks.duplicate():
		r[1] -= delta
		var rs: Sprite2D = r[2]
		if r[1] > 0.0:
			# 처음 0.3초는 천장 밖(안 보임), 그 뒤 빨라지며 떨어진다(예고 원이 다 찰 때 닿음)
			var k: float = clampf(1.0 - float(r[1]) / float(r[4]), 0.0, 1.0)
			var from: Vector2 = r[5]
			if from == Vector2.INF:
				rs.position = Vector2(r[0]) + Vector2(0, -260.0 * (1.0 - k * k))
				rs.modulate.a = clampf(k * 3.0, 0.0, 1.0)
			else:
				# 던진 바위: 손에서 떠나 높이 솟았다가 떨어진다(거리에 따라 솟는 높이)
				var arc := 90.0 + 0.25 * from.distance_to(r[0])
				rs.position = from.lerp(r[0], k) + Vector2(0, -arc * 4.0 * k * (1.0 - k))
				rs.modulate.a = 1.0
			rs.rotation += float(r[3]) * delta
			continue
		_rocks.erase(r)
		rs.queue_free()
		var at: Vector2 = r[0]
		if outside and is_blocked_world(at) and at.x < EXT_ORIGIN.x + 340.0:
			# 바다에 떨어짐: 물보라
			Fx.spark(at, Color(0.85, 0.95, 1.0), 16)
			Fx.spark(at + Vector2(0, -10), Color(0.4, 0.65, 0.85), 10)
			Fx.ring(at, 40.0, Color(0.85, 0.95, 1.0), 0.6)
			Sfx.at("stone", at, -2.0)
			Game.shake(4.0)
			continue
		# 부서지는 먼지: 큰 먼지 구름(그림이 없으면 작은 먼지 셋), 돌 부스러기
		if not Fx.anim("rock_dust", at, randf() < 0.5):
			Fx.anim("dust", at)
			Fx.anim("dust", at + Vector2(-16, 4), true)
			Fx.anim("dust", at + Vector2(16, 3))
		Fx.spark(at, Color(0.6, 0.55, 0.5), 10)
		Fx.spark(at + Vector2(0, -6), Color(0.42, 0.38, 0.42), 6)
		Sfx.at("stone", at, -2.0)
		Game.shake(2.5)
		if player.is_alive() and player.visible and Combat.ground_dist(at, player.global_position) < ROCK_R + 8.0:
			player.take_hit(ROCK_DMG, giant, 120.0, true)
		for c in squad.members:
			if is_instance_valid(c) and c.visible and Combat.ground_dist(at, c.global_position) < ROCK_R + 8.0:
				# 밖에서 쫓길 때는 부하가 발자국을 따라 예고 원으로 들어오기 쉬워 덜 다친다
				c.take_hit(ROCK_DMG * (0.3 if outside else 0.6), giant, 80.0, true)


## 밤: 시간이 흐르고, 거인이 숨은 자리 쪽(창고 구석)으로 오면 둘째 숨을 곳을 가리킨다
func _update_night(delta: float) -> void:
	var before := ceili(_night_t)
	_night_t -= delta
	# 거인이 창고 쪽(자리 1·2)으로 떠나면 아래쪽 그림자로 옮기고, 밤이 끝날 때까지 거기 있는다
	var coming := giant.post_i >= 1 and giant.posts.size() > 2
	var want := g(HIDE2) if coming else _hide_at
	if want != _hide_at:
		_hide_at = want
		if coming:
			Game.show_hint(Lines.t("hint.move_crew"))
		if Game.autoplay:
			squad.set_mode(Squad.Mode.FOLLOW)
	if ceili(_night_t) != before:
		_refresh_marker()
	# 봇: 숨는 자리에 닿으면 부하를 세운다
	if Game.autoplay and squad.mode != Squad.Mode.HOLD and player.global_position.distance_to(_hide_at) < 24.0 \
			and squad.members.all(func(c): return c.global_position.distance_to(player.global_position) < 48.0):
		squad.command(Squad.Mode.HOLD, player.global_position)
	if _night_t <= 0.0 and giant.mode != Cyclops.Mode.ATTACK:
		_end_night()


## 거인 시야 부채꼴과 공격 예고를 바닥에 그린다
func _draw_sight() -> void:
	super._draw_sight()
	if giant == null or not giant.visible:
		return
	giant.draw_warning(sight_layer)
	for r in _rocks:
		var k: float = clampf(1.0 - float(r[1]) / float(r[4]), 0.0, 1.0)
		var at: Vector2 = r[0]
		sight_layer.draw_set_transform(at, 0.0, Vector2(1.0, 1.0 / Combat.Y_STRETCH))
		sight_layer.draw_circle(Vector2.ZERO, ROCK_R, Color(1.0, 0.25, 0.1, 0.1 + 0.25 * k))
		sight_layer.draw_arc(Vector2.ZERO, ROCK_R * k, 0.0, TAU, 20, Color(1.0, 0.4, 0.2, 0.7), 1.5)
		sight_layer.draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
		# 돌 그림자: 떨어질수록 짙고 커진다
		sight_layer.draw_set_transform(at, 0.0, Vector2(1.0, 0.5))
		sight_layer.draw_circle(Vector2.ZERO, 8.0 + 14.0 * k, Color(0.0, 0.0, 0.0, 0.15 + 0.4 * k))
		sight_layer.draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)

	if not giant.watching() and giant.mode != Cyclops.Mode.CHASE:
		return
	var o: Vector2 = giant.global_position
	var col := Color(1.0, 0.92, 0.65).lerp(Color(1.0, 0.25, 0.15), giant.suspicion)
	var far := PackedVector2Array([o])
	var n := 12
	for i in n + 1:
		var a: float = giant.facing.angle() + deg_to_rad(Cyclops.ARC * (float(i) / n - 0.5))
		var dv := Vector2(cos(a), sin(a))
		var k := 1.0 / Vector2(dv.x, dv.y * Combat.Y_STRETCH).length()
		far.append(o + dv * ray_len(o, dv, Cyclops.SIGHT * k))
	sight_layer.draw_colored_polygon(far, Color(col, 0.1 + 0.12 * giant.suspicion))
	far.append(o)
	sight_layer.draw_polyline(far, Color(col, 0.4 + 0.3 * giant.suspicion), 1.0)


# ── 튜토리얼 카드(챕터 2와 같은 방식) ──────────────────
func _tut(text: String, done: Callable, timeout := 12.0) -> void:
	_tuts.append([text, done, timeout, step])


func _tut_clear() -> void:
	_tuts.clear()
	if not _tut_cur.is_empty():
		Game.tutorial("")
	_tut_cur = []


func _update_tut(delta: float) -> void:
	if _tut_cur.is_empty():
		_tut_gap -= delta
		if _tuts.is_empty() or _tut_gap > 0.0 or (Game.hud and Game.hud.dialogue.size() > 0):
			return
		_tut_cur = _tuts.pop_front()
		if _tut_cur[3] != step:
			_tut_cur = []
			return
		_tut_t = 0.0
		Game.tutorial(_tut_cur[0])
		return
	_tut_t += delta
	var cb: Callable = _tut_cur[1]
	if _tut_t > 1.0 and (cb.call() or _tut_t > _tut_cur[2] or _tut_cur[3] != step):
		Game.tutorial_done()
		_tut_cur = []
		_tut_gap = 1.2
