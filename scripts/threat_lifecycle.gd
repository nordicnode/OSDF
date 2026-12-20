extends RefCounted
## Prompt 12.24 sole owner: threat lifecycle (arrival, reinforcement,
## flight, lifted, departed), discovery predicate, and the single
## siege-active predicate every consumer cites. Host Prompt 12.2 arrival
## rows cited by label, never restated; 12.10/12.11 pause/BOX cited;
## 12.25 siege-word clearing cited; 21.1/21.5 cite this predicate.
## No live consumers rewired.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY_ROWS := ["VRF-12.24-threat-lifecycle"]
const GENUINE := {
	"megabeast_arrival_box_pause": true,
	"ambush_family_rows_pause": true,
	"titan_werebeast_separate_triggers": true,
	"titan_werebeast_arrival_token": false,
	"siege_word_top_left": true,
	"reinforcement_flight_lifted_departed_evidenced": false,
	"discovery_predicate_evidenced": false,
	"siege_active_predicate_evidenced": false,
}
## Genuine pins: announcements.txt MEGABEAST_ARRIVAL:A_D:D_D:BOX:P:R
## (line 106); AMBUSH_* family A_D:D_D:P:R, AMBUSH_HERO BOX (64-78);
## world_gen TITAN_ATTACK_TRIGGER:80:0:100000 vs
## WEREBEAST_ATTACK_TRIGGER:50:5000:50000, separate blocks, no titan/
## werebeast arrival token; capture 11 SIEGE word top-left. No genuine
## reinforcement/flight/lifted/departed row exists: silence interim.
const FAMILIES := ["siege", "ambush", "thief_snatcher", "megabeast",
	"titan", "werebeast"]
const TRANSITIONS := ["arrival", "reinforcement", "flight", "lifted",
	"departed"]
const OBSERVERS := ["citizen", "pet", "merchant", "caravan_guard",
	"trap", "ambusher_death", "grab", "sight"]
## Interim announce table. Arrival labels cite Prompt 12.2 by name.
const ANNOUNCE := {
	"siege": {"arrival": "announce, label per 12.2", "reinforcement": "silent interim", "flight": "silent interim", "lifted": "silent interim, no invented all-clear", "departed": "silent interim"},
	"ambush": {"arrival": "announce on discovery, AMBUSH_* per 12.2", "reinforcement": "silent interim", "flight": "silent interim", "lifted": "silent interim, no invented all-clear", "departed": "silent interim"},
	"thief_snatcher": {"arrival": "silent until discovery interim", "reinforcement": "silent interim", "flight": "silent interim", "lifted": "silent interim", "departed": "silent interim"},
	"megabeast": {"arrival": "announce MEGABEAST_ARRIVAL BOX pause genuine", "reinforcement": "silent interim", "flight": "silent interim", "lifted": "silent interim, no invented all-clear", "departed": "silent interim"},
	"titan": {"arrival": "announce interim, no genuine token", "reinforcement": "silent interim", "flight": "silent interim", "lifted": "silent interim, no invented all-clear", "departed": "silent interim"},
	"werebeast": {"arrival": "announce interim, no genuine token", "reinforcement": "silent interim", "flight": "silent interim", "lifted": "silent interim, no invented all-clear", "departed": "silent interim"},
}
## Interim discovery predicate: revealing observer per family, party-wide
## or individual. Merchant-reveals-thief and death-without-announcement
## are wiki-lead rows to pin, not facts.
const DISCOVERY := {
	"siege": {"citizen": "party", "pet": "party", "merchant": "party", "caravan_guard": "party", "trap": "individual", "ambusher_death": "none", "grab": "none", "sight": "party"},
	"ambush": {"citizen": "party", "pet": "party", "merchant": "party", "caravan_guard": "party", "trap": "individual", "ambusher_death": "none interim wiki-lead", "grab": "party", "sight": "party"},
	"thief_snatcher": {"citizen": "individual", "pet": "individual", "merchant": "individual interim wiki-lead", "caravan_guard": "individual", "trap": "individual", "ambusher_death": "none", "grab": "individual interim snatcher-on-grab", "sight": "individual interim snatcher-on-sight"},
	"megabeast": {"citizen": "party", "pet": "party", "merchant": "party", "caravan_guard": "party", "trap": "individual", "ambusher_death": "none", "grab": "none", "sight": "party"},
	"titan": {"citizen": "party", "pet": "party", "merchant": "party", "caravan_guard": "party", "trap": "individual", "ambusher_death": "none", "grab": "none", "sight": "party"},
	"werebeast": {"citizen": "individual", "pet": "individual", "merchant": "individual", "caravan_guard": "individual", "trap": "individual", "ambusher_death": "none", "grab": "individual", "sight": "individual"},
}
## Siege-active predicate, defined once, interim: true iff at least one
## siege-family invader is physically on the map and not exited.
## Ambush, megabeast, titan, werebeast, thief do NOT count interim.
## Exit paths, each named: dead, fled_off_map, caged, transformed,
## departed. Caged/sealed invaders still on map keep it true interim
## (stuck-predicate ruling printed, never silent).
const COUNTS_TOWARD := ["siege"]
const EXIT_PATHS := ["dead", "fled_off_map", "caged", "transformed",
	"departed"]
const EXIT_CLEARS := {"dead": true, "fled_off_map": true,
	"caged": false, "transformed": true, "departed": true}

static func census() -> Array:
	var rows := []
	for f in FAMILIES:
		for t in TRANSITIONS:
			rows.append(table_row(f, t))
	return rows

static func table_row(family: String, transition: String) -> Dictionary:
	if family not in FAMILIES or transition not in TRANSITIONS:
		return {"ok": false, "reason": "unknown family or transition"}
	return {
		"ok": true, "family": family, "transition": transition,
		"label": LABEL,
		"announce": ANNOUNCE[family][transition],
		"pause_box": "cited from 12.10/12.11 unchanged; genuine " + \
			"BOX+pause only where announcements.txt pins it",
		"repeat": "second wave while first active extends the same " + \
			"family state, re-announces only if its arrival row " + \
			"announces, never replaces or queues interim; second " + \
			"family independent rows interim",
		"composition": "reinforcement during disaster, departure " + \
			"with unburied dead, megabeast killed by second threat, " + \
			"sealed/caged invaders: predicate per printed rule, " + \
			"no timer or probability invented interim",
		"recovery": "player observes siege-word clearing cited " + \
			"12.25 and predicate transition; no invented all-clear",
		"hazards": "repaired-interim: invented all-clear, second " + \
			"predicate definition, analogy-filled rows refused",
		"verify": "VRF-12.24-threat-lifecycle open, deadline " + \
			"before Prompt 21.1",
	}

static func discovery(family: String, observer: String) -> Dictionary:
	if family not in FAMILIES or observer not in OBSERVERS:
		return {"ok": false, "reason": "unknown family or observer"}
	var scope: String = DISCOVERY[family][observer]
	return {"ok": true, "family": family, "observer": observer,
		"scope": scope, "reveals": not scope.begins_with("none"),
		"label": LABEL,
		"announcement": "row citing 12.2 labels by name where reveal " + \
			"announces; entitlement cites this predicate (12.31)",
		"rehide": "thief re-hiding after escape interim row; " + \
			"snatcher revealed on grab or sight interim rows"}

## members: Array of {family, exit} where exit "" means still active.
static func siege_active(members: Array) -> Dictionary:
	var active := 0
	for m in members:
		if typeof(m) != TYPE_DICTIONARY or not m.has("family") \
				or m["family"] not in FAMILIES:
			return {"ok": false, "reason": "unknown member family"}
		var exit_path: String = str(m.get("exit", ""))
		if exit_path != "" and exit_path not in EXIT_PATHS:
			return {"ok": false, "reason": "unknown exit path"}
		if m["family"] in COUNTS_TOWARD and (exit_path == "" \
				or not EXIT_CLEARS[exit_path]):
			active += 1
	return {"ok": true, "active": active > 0, "count": active,
		"label": LABEL,
		"definition": "single siege-active predicate interim: siege " + \
			"family on map and not exited; ambush/megabeast/titan/" + \
			"werebeast/thief excluded interim; caged stays true"}
