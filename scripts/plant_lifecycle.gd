extends RefCounted
## Prompt 6.21 owner PARTIAL: plant lifecycle
## transitions. Host 6.18, neighbours 6.9/19.52
## cited, none restated. Template 70.36 cited,
## not landed: rows interim. Genuine pins: fruit
## is timed GROWTH item, not whole-plant state;
## 224 plants, 407 GROWTH/GROWTH_DENSITY, 270
## GROWTH_TIMING, host tiles branches/twigs 172
## sapling 62 trunk 15 heavy 2, drops-off 46,
## drops-off-no-cloud 58, GROWDUR only 6 tokens
## values 300/500, SAPLING 62, TREE 72, SEED 157,
## dead shrub tile 6, picked tile 79, dead tree
## part tiles in d_init, CHOP_TREE announcement.
## Germination, stump regrowth/rot, withered vs
## decayed, interrupted felling, log counts are
## unpinned genuine: interim, never classic.
const VERIFY_ROW := "VERIFY-41.17-6-21-lifecycle"
const LABEL := "candidate interim project-chosen non-classic"
const CLASSES := ["tree", "shrub", "crop", "grass"]
const STATES := ["seed", "sapling", "growing",
	"mature", "fruiting", "felled", "stump",
	"withered", "decayed"]
const TRANSITIONS := ["germinate", "grow", "fruit",
	"fell", "regrow", "wither", "decay"]
const GENUINE := {"plants": 224, "growth": 407,
	"growth_timing": 270, "growth_density": 407,
	"host_branches_twigs": 172, "host_sapling": 62,
	"host_trunk": 15, "host_heavy": 2,
	"drops_off": 46, "drops_off_no_cloud": 58,
	"growdur_tokens": 6, "sapling": 62,
	"tree": 72, "seed": 157,
	"dead_shrub_tile": 6, "picked_tile": 79}
const GROWDUR_VALUES := [300, 500]

static func census() -> Array:
	var rows: Array = []
	for c in CLASSES:
		for s in STATES:
			for t in TRANSITIONS:
				rows.append(row(c, s, t))
	return rows

static func _successor(c: String, s: String,
		t: String) -> String:
	# Fruiting is a GROWTH-item layer on a stage,
	# never a whole-plant state (genuine raws).
	if s == "fruiting":
		return ""
	if s == "seed" and t == "germinate":
		return "sapling" if c in ["tree", "shrub"] \
			else "growing"
	if s == "seed" and t == "decay":
		return "decayed"
	if s == "sapling" and t == "grow":
		return "growing"
	if s == "sapling" and t == "wither":
		return "withered"
	if s == "growing" and t == "grow":
		return "mature"
	if s == "growing" and t == "fruit" \
			and c != "grass":
		return "growing"
	if s == "growing" and t == "wither":
		return "withered"
	if s == "mature" and t == "fruit" \
			and c != "grass":
		return "mature"
	if s == "mature" and t == "fell" \
			and c in ["tree", "shrub"]:
		return "stump"
	if s == "mature" and t == "wither":
		return "withered"
	if s == "felled" and t == "decay":
		return "decayed"
	if s == "stump" and t == "regrow" and c == "tree":
		return "sapling"
	if s == "stump" and t == "decay":
		return "decayed"
	if s == "withered" and t == "decay":
		return "decayed"
	if s == "withered" and t == "regrow" \
			and c == "grass":
		return "growing"
	return ""

static func row(c: String, s: String,
		t: String) -> Dictionary:
	if c not in CLASSES or s not in STATES \
			or t not in TRANSITIONS:
		return {"ok": false,
			"error": "unknown class/state/transition refused"}
	var succ := _successor(c, s, t)
	var lawful := succ != ""
	var residue := "none"
	if lawful and t == "fell":
		residue = "logs once, stump, roots, canopy collapse, seed/fruit drop each stated once; quantity species/host-rowed, never re-yielded by stump decay/regrowth"
	elif lawful and t == "fruit":
		residue = "GROWTH item on host tile; harvested/fallen fruit accounted once"
	elif lawful and t == "decay":
		residue = "decayed residue clears only at rowed sweep"
	elif lawful and t == "regrow":
		residue = "early state only, never former size/fruit/decoration"
	var reversibility := "absorbing, no reversal route"
	if lawful and t == "fruit":
		reversibility = "growth layer ends by timing/drops-off, plant stage unchanged"
	elif lawful and succ not in ["decayed", "stump"]:
		reversibility = "forward only except printed transition"
	return {"ok": true, "plant_class": c,
		"state": s, "transition": t,
		"host": "Prompt 6.18",
		"entity_state_census": c + "/" + s + "/" + t,
		"verdict": "lawful" if lawful else "impossible",
		"successor": succ if lawful else "none, impossible combination",
		"entry_guard": "rowed guard/timer class only, no stage skip/repeat/reverse" if lawful else "no entry guard, impossible",
		"exit_guard": "printed transition only" if lawful else "none",
		"reversibility": reversibility,
		"interrupted_fate": "part-felled standing damaged, no logs, no stump, resume/complete/abandon by guard" if t == "fell" else "part-done state named by row, never pre-state whole, never duplicated residue on retry",
		"residue_ledger": residue,
		"logs_fruit_seeds_stump_root": residue,
		"interrupted_felling": "standing damaged, zero log/stump residue" if t == "fell" else "not applicable, stated in words",
		"save_load_mode_fate": "preserve stage/growth/stump/decay as-is; no timer advance, felling completion or regrowth on reload",
		"surface": "stage and residue shown exactly as rowed; interim never presented as classic",
		"verify": VERIFY_ROW, "label": LABEL}

static func transition(c: String, s: String,
		t: String) -> Dictionary:
	var r := row(c, s, t)
	if not r["ok"]:
		return r
	if r["verdict"] != "lawful":
		return {"ok": false,
			"error": "impossible transition refused",
			"state": s}
	return {"ok": true, "state": r["successor"],
		"residue_ledger": r["residue_ledger"]}

static func growth_present(tick: int, start: int,
		end: int) -> Dictionary:
	# Window existence genuine; endpoint inclusion
	# interim until staged evidence pins it.
	if end < start:
		return {"ok": false,
			"error": "inverted GROWTH_TIMING refused"}
	return {"ok": true,
		"present": tick >= start and tick <= end,
		"label": LABEL}

static func fell(c: String, interrupted: bool) -> Dictionary:
	if c not in ["tree", "shrub"]:
		return {"ok": false,
			"error": "felling refused for class"}
	if interrupted:
		return {"ok": true, "state": "standing_damaged",
			"logs": 0, "stump": false,
			"residue_ledger": "none yet, retry cannot duplicate"}
	return {"ok": true, "state": "stump",
		"logs": "species/host-rowed quantity, yielded once",
		"stump": true,
		"residue_ledger": "logs/stump/roots/canopy/drop once"}

static func hazards() -> Array:
	return [
		["felled tree regrows whole", "repaired-interim"],
		["stump neither regrows nor decays", "repaired-interim"],
		["felling residue duplicates logs", "repaired-interim"],
		["fruiting as whole-plant state", "repaired-interim"]]
