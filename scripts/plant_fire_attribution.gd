extends RefCounted
## Prompt 6.22 owner PARTIAL: plant and fire
## attribution. Host 6.21, neighbours 6.9/6.18/
## 19.55 cited, none restated. Template 70.37
## cited, not landed: rows interim. Genuine
## pins: wood IGNITE_POINT 10508, TEMPERATURE
## and WEATHER YES defaults, announcements
## CHOP_TREE/CANNOT_CHOP_TREE, SET_FIRE,
## MADE_CAMPFIRE, BREATHE_FIRE, BLOCK_FIRE
## exist; lightning ignition has no genuine
## evidence (word/sphere only), never baked
## classic. Cutter-vs-designator credit,
## spread cutoff, second-ignition heads,
## legends wording, persistence/decay and
## harvest credit are unpinned: interim.
const VERIFY_ROW := "VERIFY-42.17-6-22-causality"
const LABEL := "candidate interim project-chosen non-classic"
const EFFECTS := ["felling", "burning",
	"spread_damage", "harvest"]
const SOURCES := ["cutter", "designator",
	"named_igniter", "creature",
	"lightning_environmental", "no_cause",
	"unknown"]
const SPREAD := ["none", "fuel", "weather",
	"canopy", "fuel_weather_canopy"]
const STEPS := [0, 1, 2, 3, 4, 5]
# Interim cutoff: deaths/damage at or before
# this spread step attribute to the igniter;
# beyond it, environment. Not classic-pinned.
const CUTOFF := 3
const GENUINE := {"wood_ignite_point": 10508,
	"temperature_default": "YES",
	"weather_default": "YES",
	"announcements": 339,
	"chop_tree": "A_D:D_D",
	"set_fire": "A_D:D_D",
	"breathe_fire": "A_D:UCR_A",
	"lightning_ignition_evidenced": false}

static func census() -> Array:
	var rows: Array = []
	for e in EFFECTS:
		for s in SOURCES:
			for sp in SPREAD:
				for st in STEPS:
					rows.append(row(e, s, sp, st))
	return rows

static func _lawful(e: String, s: String,
		sp: String, st: int) -> bool:
	if e in ["felling", "harvest"]:
		return s in ["cutter", "designator"] \
			and sp == "none" and st == 0
	if e == "burning":
		return s in ["named_igniter", "creature",
			"lightning_environmental", "no_cause",
			"unknown"] and st == 0
	if e == "spread_damage":
		return s in ["named_igniter", "creature",
			"lightning_environmental", "no_cause",
			"unknown"] and sp != "none" and st >= 1
	return false

static func _recipient(e: String, s: String,
		st: int) -> String:
	if e == "felling":
		return "cutter direct credit for log/fruit yield; designator ordering cause only, no share taken"
	if e == "harvest":
		return "harvester direct credit; designator ordering cause only, no share taken"
	if s == "no_cause":
		return "explicit no-cause marking, no credit, no blame, no liability"
	if s == "unknown":
		return "unknown marking, distinct from explicit no-cause and from missing data"
	if st <= CUTOFF:
		return "igniter blame/liability within printed spread-step cutoff; fuel/weather/canopy environmental contributors named, never sole recipient"
	return "environment beyond printed cutoff; never still the igniter by default, never nobody"

static func row(e: String, s: String,
		sp: String, st: int) -> Dictionary:
	if e not in EFFECTS or s not in SOURCES \
			or sp not in SPREAD or st not in STEPS:
		return {"ok": false,
			"error": "unknown effect/source/spread/step refused"}
	var lawful := _lawful(e, s, sp, st)
	return {"ok": true, "effect": e,
		"source": s, "spread_condition": sp,
		"spread_step": st,
		"host": "Prompt 6.21",
		"verdict": "lawful" if lawful else "impossible",
		"effect_class": e,
		"direct_cause": s if lawful else "none, impossible combination",
		"indirect_causes": "designator ordering cause only where rowed; builder/handler named where present, never silently substituted" if lawful else "none",
		"environmental_cause": sp if lawful and sp != "none" else "no environmental cause, stated in words",
		"intervening_agents": "break, share or pass attribution only as rowed; second ignition is its own chain head" if lawful else "none",
		"chain_length_cutoff": "cutoff step %d interim; chain length stops there" % CUTOFF if lawful else "none",
		"counterfactual_shared": "every recipient and split named; never collapsed to last toucher, owner or nobody" if lawful else "none",
		"no_cause_unknown": "explicit no-cause" if s == "no_cause" else ("unknown" if s == "unknown" else "cause named; no-cause and unknown not used"),
		"credit_blame_liability": _recipient(e, s, st) if lawful else "no credit, no blame, no liability, impossible combination",
		"persistence_correction_decay": "persists as rowed, corrected by supersession only, decays at named boundary; no immortal attribution" if lawful else "no persistence, no decay, stated in words",
		"save_load_mode_fate": "preserve attribution as-of saved moment; no chain extension, decayed blame revival or no-cause drop on reload/retire/transfer",
		"surface": "who felled, harvested or ignited, how far the chain attributes and where environment takes over, exactly as rowed; interim never presented as classic; unknown never displays as no-cause",
		"verify": VERIFY_ROW, "label": LABEL}

static func attribute(e: String, s: String,
		sp: String, st: int) -> Dictionary:
	var r := row(e, s, sp, st)
	if not r["ok"]:
		return r
	if r["verdict"] != "lawful":
		return {"ok": false,
			"error": "impossible attribution refused"}
	return {"ok": true,
		"recipient": r["credit_blame_liability"],
		"within_cutoff": st <= CUTOFF,
		"label": LABEL}

static func second_ignition(first_head: String,
		second_head: String) -> Dictionary:
	if first_head == "" or second_head == "":
		return {"ok": false,
			"error": "unnamed chain head refused"}
	if first_head == second_head:
		return {"ok": false,
			"error": "second ignition cannot inherit first chain"}
	return {"ok": true, "heads": [first_head,
		second_head],
		"rule": "second ignition inside a burning area is its own chain head; inherits and steals nothing",
		"label": LABEL}

static func hazards() -> Array:
	return [
		["fire deaths attributed past spread cutoff", "repaired-interim"],
		["felling credit given to designator", "repaired-interim"],
		["second ignition inherits first chain", "repaired-interim"],
		["lightning baked as classic ignition", "repaired-interim"]]
