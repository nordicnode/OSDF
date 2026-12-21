class_name LookKnowledgeCeiling
extends RefCounted
## Prompt 15.18 sole owner: look knowledge ceiling.
## Host Prompt 15 cited, none restated; neighbours 9.9 (mouse
## parity, cited) and 16.20 cited, not re-audited. Knowledge
## template Prompt 70.34 cited (subject fact and host, knower set
## with per-knower state, learning channel and discovery moment,
## display/action ceiling per surface, leakage verdict per side
## channel, propagation/rumour, persistence/decay/forgetting,
## correction channel and stale/false-belief action, save/load/
## mode-transfer fate, VERIFY ID, interim label), never redefined;
## registers 140.20/444.17 by label only.
## PARTIAL naming VERIFY-40.25-15-18-knowledge: classic ceiling,
## leakage, belief, propagation, decay and forgetting unpinned.
## Evidenced classic surface is exact and ungated for material
## and container contents (no inspection step); no fortress
## alias-identity field (assumed identity is adventure-mode only,
## interface.txt:539-549), no per-subject inspection/discovery
## state and no occupant-count display are evidenced, so those
## rows print impossible/no-evidence. Interim ceiling is a
## labelled project restriction set at the evidenced exactness:
## it withholds nothing evidenced and invents no classic gate.
const FIELD_CLASSES := ["material", "quality", "container_contents",
	"creature_state", "item_identity", "fluid_depth", "contaminant",
	"designation", "construction_state", "terrain_feature"]
const IMPOSSIBLE_FIELDS := {
	"alias_identity": "no fortress alias-identity field evidenced; assumed identity binds are adventure-mode only (interface.txt:539-549)",
	"inspection_discovery_state": "no per-subject inspection/discovery state evidenced on fortress look/items surfaces",
	"occupant_count": "no occupant-count display evidenced on look or items panels; name/row lists only",
	"discovered_but_uninspected": "no discovered-but-uninspected state evidenced; absent and undiscovered are not distinguished",
}
const CONTEXTS := ["open_tile", "containerised", "hidden_beside_visible"]
const HAZARDS := [
	{"hazard": "exact facts shown beyond any interim project ceiling", "ruling": "faithful-preserved interim project-chosen non-classic: evidenced material/container exactness is the ceiling itself, a faithful leak with inference bound limited to the entitled row's own exact fields; VERIFY-40.25-15-18-knowledge"},
	{"hazard": "container contents disclosed beyond an interim project restriction", "ruling": "faithful-preserved interim project-chosen non-classic: classic evidence shows contents exact and ungated at every nested depth, no entitlement gate invented; VERIFY-40.25-15-18-knowledge"},
	{"hazard": "browsing order betraying hidden occupants", "ruling": "repaired interim project-chosen non-classic: order is computed from the entitled set only, a hidden occupant changes neither order nor refusal wording, and count rows are impossible/no-evidence; VERIFY-40.25-15-18-knowledge"},
]
static func resolve(field_class: String, context: String) -> Dictionary:
	if not CONTEXTS.has(context):
		return {"verdict": "unrowed"}
	if IMPOSSIBLE_FIELDS.has(field_class):
		return {"verdict": "impossible_no_evidence",
			"reason": IMPOSSIBLE_FIELDS[field_class],
			"verify": "VERIFY-40.25-15-18-knowledge",
			"interim_label": "interim project-chosen non-classic"}
	if not FIELD_CLASSES.has(field_class):
		return {"verdict": "unrowed"}
	return {"verdict": "rowed",
		"subject_fact_host": "look %s field in %s context; host Prompt 15 cited, none restated; 9.9/16.20 cited" % [field_class, context],
		"knower_set": "player known exact for entitled rows; individual dwarf/histfig, fortress, civilisation and external reader get no look field beyond their own surfaces, stated in words",
		"per_knower_state": "known (exact) for entitled visible/containerised targets; unknown for hidden occupants, never believed-true/believed-false from look, stale-as-of only between tick refreshes (15.17 cited)",
		"learning_channel": "opening look on the tile; no inspection step, no discovery/revelation moment evidenced for fortress look fields",
		"display_action_ceiling": "exact and ungated on map look panel and items list; no alias, inspection-state or occupant-count field on any surface (map, list, menu, report, export, log, help, search)",
		"exactness": "exact and ungated; container contents exact at every nested depth, no container-content entitlement gate evidenced",
		"leakage_verdict": "faithful leak bounded to the entitled row's exact fields; browsing-order channel closed (entitled set only), count channel impossible/no-evidence, refusal channel neither-confirm-nor-deny",
		"propagation_rumour": "no propagation, stated in words: look fields create no rumour, hops, distortion, delay or carrier",
		"persistence_decay_forgetting": "none, stated in words: no per-subject knowledge record persists, decays or is forgotten; re-look re-reads exact fields",
		"correction_channel": "live-per-tick refresh (15.17 cited) corrects stale exactness at the tick boundary; no false-belief action is rowed from look fields",
		"stale_false_belief_action": "none permitted beyond the entitled exact row; a vanished row action is refused (15.17 cited), never retargeted",
		"save_load_mode_fate": "save, load and mode transfer preserve no knowledge record and raise no ceiling; identical knowledge states present identical surfaces on re-entry by any path",
		"feedback_surface": "fields shown exact; nothing withheld is confirmed or denied; no classic inspection-raised ceiling is presented or implied",
		"verify": "VERIFY-40.25-15-18-knowledge",
		"interim_label": "interim project-chosen non-classic"}
# Presentation from the entitled set only. Hidden rows are accepted
# and provably ignored: they change neither order nor wording, and
# no occupant count is ever presented.
static func present(entitled_rows: Array, _hidden_rows: Array) -> Dictionary:
	var out := entitled_rows.duplicate()
	out.sort_custom(func(a, b):
		var sa := FIELD_CLASSES.find(a["field"])
		var sb := FIELD_CLASSES.find(b["field"])
		if sa != sb: return sa < sb
		return int(a["id"]) < int(b["id"]))
	return {"rows": out,
		"refusal": "Nothing to inspect there.",
		"ceiling_label": "interim project restriction at evidenced exactness, non-classic"}
static func refusal_for(_state: String) -> String:
	# Absent and undiscovered are indistinguishable, in words.
	return "Nothing to inspect there."
static func present_container(contents: Array) -> Array:
	# Exact and ungated at every nested depth.
	var out: Array = []
	for c in contents:
		var row: Dictionary = c.duplicate()
		if row.has("contents"):
			row["contents"] = present_container(row["contents"])
		out.append(row)
	return out
static func mouse_present(entitled_rows: Array, hidden_rows: Array) -> Dictionary:
	# Prompt 9.9 parity by citation: no second mouse ceiling.
	return present(entitled_rows, hidden_rows)
static func validate() -> Array:
	var e: Array = []
	var rowed := 0
	var impossible := 0
	for f in FIELD_CLASSES:
		for c in CONTEXTS:
			var r := resolve(f, c)
			if r["verdict"] != "rowed": e.append("rowed " + f + c); continue
			rowed += 1
			for k in ["subject_fact_host", "knower_set", "per_knower_state",
					"learning_channel", "display_action_ceiling", "exactness",
					"leakage_verdict", "propagation_rumour",
					"persistence_decay_forgetting", "correction_channel",
					"stale_false_belief_action", "save_load_mode_fate",
					"feedback_surface", "verify", "interim_label"]:
				if String(r.get(k, "")).is_empty(): e.append("tuple " + k)
	for f in IMPOSSIBLE_FIELDS:
		for c in CONTEXTS:
			var r := resolve(f, c)
			if r["verdict"] != "impossible_no_evidence":
				e.append("impossible " + f + c); continue
			impossible += 1
			if String(r.get("reason", "")).is_empty(): e.append("reason " + f)
	if rowed != 30 or impossible != 12:
		e.append("census 30/12 got %d/%d" % [rowed, impossible])
	if resolve("bogus", "open_tile")["verdict"] != "unrowed": e.append("unrowed field")
	if resolve("material", "bogus")["verdict"] != "unrowed": e.append("unrowed context")
	# Hidden occupant beside visible: order and wording unchanged,
	# no count/alias/inspection key presented, repeat inspection
	# extracts nothing beyond the ceiling.
	var visible := [{"id": 20, "field": "material"},
		{"id": 10, "field": "creature_state"}]
	var hidden := [{"id": 5, "field": "creature_state"},
		{"id": 1, "field": "material"}]
	var a := present(visible, [])
	var b := present(visible, hidden)
	if str(a) != str(b): e.append("hidden occupant leaked")
	var ids: Array = []
	for r in a["rows"]: ids.append(int(r["id"]))
	if ids != [20, 10]: e.append("order ids " + str(ids))
	for k in ["occupant_count", "alias_identity", "inspection_discovery_state"]:
		if a.has(k): e.append("presented " + k)
	if present(visible, hidden) != b: e.append("repeat inspection differs")
	if refusal_for("absent") != refusal_for("undiscovered"):
		e.append("refusal distinguishes absent/undiscovered")
	if str(mouse_present(visible, hidden)) != str(b): e.append("mouse parity")
	# Container contents exact and ungated, nested.
	var box := [{"id": 1, "name": "bin", "contents": [
		{"id": 2, "name": "barrel", "contents": [
			{"id": 3, "name": "plump helmet"}]}]}]
	var shown := present_container(box)
	if shown[0]["contents"][0]["contents"][0]["name"] != "plump helmet":
		e.append("nested contents gated")
	if HAZARDS.size() != 3: e.append("hazards")
	for h in HAZARDS:
		if not (h["ruling"].begins_with("faithful-preserved interim")
				or h["ruling"].begins_with("repaired interim")):
			e.append("hazard ruling")
	return e
