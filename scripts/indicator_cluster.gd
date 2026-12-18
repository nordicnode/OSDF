class_name IndicatorCluster
extends RefCounted
## Prompt 11.5 indicator cluster. All forms candidate interim,
## project-chosen, NON-CLASSIC behind VRF-11.5-* rows. PARTIAL:
## full-cluster leg deferred to after 26.3/28.2; FPS caps 14.7.
const VRF_IDS: Array[String] = ["VRF-11.5-pause-form","VRF-11.5-alert-letters","VRF-11.5-idler-format","VRF-11.5-zlevel-format","VRF-11.5-rec-play-movie-form","VRF-11.5-collision-order","VRF-11.5-rec-mov-cooccurrence","VRF-11.5-cluster-anchor","VRF-11.5-cluster-degenerate","VRF-11.5-cluster-numeric-widths","VRF-11.5-cluster-timing","VRF-11.5-indicator-fate","VRF-11.5-alert-ties","VRF-11.5-alert-entitlement","VRF-11.5-idler-population"]
# Eight-row table: id, form, row, colour (Prompt 5 palette names)
const TABLE: Array = [
 ["pause","*PAUSED*",0,"yellow"],["alerts","8-cell letter field",1,"light red"],
 ["idlers","bare decimal right-aligned 3 cells",1,"light grey"],["fps","sim(gfx) no label",0,"white"],
 ["zlevel","Z: signed decimal field width 5 value",1,"white"],["rec","REC",0,"light red"],
 ["play","PLAY",0,"light green"],["mov","MOV",0,"light magenta"]]
const PRIORITY: Dictionary = {"siege":0,"ambush":1,"starvation":2,"berserk":3,"fire":4,"flood":5,"mood":6,"mandate":7,"weather":8}
const ENTITLEMENT: Array = [
 ["siege","announcement"],["ambush","discovery"],["starvation","announcement"],
 ["berserk","discovery"],["fire","discovery"],["flood","discovery"],
 ["mood","announcement"],["mandate","announcement"],["weather","announcement"]]
const FATE: Dictionary = {"pause":"session-cited-20.2","alerts":"stored-latch-by-id","idlers":"derived","fps":"session-excluded","zlevel":"derived","rec":"session-never-resumes","play":"session","mov":"session-never-resumes"}
const FPS_WINDOW_FRAMES := 30
const IDLER_POPULATION := "citizens on-map incl sealed/unreachable, excl dead/absent [VRF-11.5-idler-population]"

static func alert_field(alerts: Array) -> String:
	# alerts: {letter,class,seq,resolved}; priority sort, within-class seq asc,
	# dedup letter, max 8, overflow + displaces lowest visible.
	var live: Array = []
	for a in alerts:
		if not bool(a.get("resolved", false)):
			live.append(a)
	live.sort_custom(func(x, y):
		var px := int(PRIORITY.get(str(x.get("class","weather")), 99))
		var py := int(PRIORITY.get(str(y.get("class","weather")), 99))
		if px != py: return px < py
		return int(x.get("seq",0)) < int(y.get("seq",0)))
	var letters: Array[String] = []
	for a in live:
		var l := str(a.get("letter","?")).substr(0,1).to_upper()
		if not letters.has(l):
			letters.append(l)
	if letters.size() > 8:
		letters = letters.slice(0,7)
		letters.append("+")
	return "".join(letters).rpad(8)

static func z_field(z: int) -> String:
	var v := ("+%d" % z) if z > 0 else str(z)
	if z == 0: v = "+0"
	return "Z:" + v.rpad(5).substr(0,5)

static func render(state: Dictionary, map_cols: int) -> Dictionary:
	if str(state.get("phase","live")) in ["pre-embark","post-abandon"]:
		return {"row0":"","row1":"","dropped":[],"segments":[]}
	var segs: Array = []  # [name,text]
	if bool(state.get("rec",false)): segs.append(["rec","REC"])
	elif bool(state.get("play",false)): segs.append(["play","PLAY"])
	if bool(state.get("mov",false)): segs.append(["mov","MOV"])
	if bool(state.get("fps_on",false)):
		segs.append(["fps","%d(%d)" % [int(state.get("sim_fps",0)), int(state.get("gfx_fps",0))]])
	if bool(state.get("paused",false)): segs.append(["pause","*PAUSED*"])
	var dropped: Array[String] = []
	var drop_order := ["fps","mov","rec","play"]
	while segs.size() > 1:
		var w := -1
		for s in segs: w += str(s[1]).length() + 1
		if w <= map_cols: break
		var victim := ""
		for d in drop_order:
			for s in segs:
				if str(s[0]) == d: victim = d
			if victim != "": break
		if victim == "": break
		segs = segs.filter(func(s): return str(s[0]) != victim)
		dropped.append(victim)
	var row0 := " ".join(segs.map(func(s): return str(s[1])))
	var idlers := clampi(int(state.get("idlers",7)), 0, 999)
	var row1 := alert_field(state.get("alerts",[])) + str(idlers).lpad(3) + " " + z_field(int(state.get("z",0)))
	# Row-1 degradation: z first, then alerts, idlers/pause never-drop
	while row1.length() > map_cols and row1.length() > 11:
		row1 = row1.substr(0, row1.length()-1)
	return {"row0":row0,"row1":row1,"dropped":dropped,"segments":segs.map(func(s): return str(s[0]))}

static func fps_display(samples: Array, paused: bool, frozen: String) -> String:
	if paused: return frozen
	var w := samples.slice(maxi(0, samples.size()-FPS_WINDOW_FRAMES))
	if w.is_empty(): return "0(0)"
	var s := 0
	for v in w: s += int(v)
	return "%d(%d)" % [s / w.size(), s / w.size()]

static func flash_on(frame_counter: int) -> bool:
	return (frame_counter / 30) % 2 == 0  # non-sim frame counter, reset at 0

static func latch_save(alerts: Array) -> Array:
	return alerts.map(func(a): return {"id":a.get("id"),"letter":a.get("letter"),"class":a.get("class"),"seq":a.get("seq"),"dismissed":bool(a.get("dismissed",false))})

static func latch_load(saved: Array) -> Array:
	return saved.filter(func(a): return not bool(a.get("dismissed",false)))
