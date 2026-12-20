extends RefCounted
## Prompt 6.20 owner PARTIAL: level-below
## knowledge ceiling. Host Prompt 6 cited,
## neighbours 6.8/6.16 cited, none restated.
## Template Prompt 70.34 cited, not landed:
## rows labelled interim. Genuine pins:
## d_init [SKY:178:3:0:0] far-below outside,
## [CHASM:250:0:0:1] inside/subterranean.
## Undiscovered ceiling unpinned genuine.
const VERIFY_ROW := "VERIFY-40.17-6-20-knowledge"
const LABEL := "candidate interim project-chosen non-classic"
const CLASSES := ["fluid", "item", "creature",
	"construction", "open_space", "solid"]
const STATES := ["undiscovered", "partial",
	"discovered"]
const SKY := [178, 3, 0, 0]
const CHASM := [250, 0, 0, 1]

static func census() -> Array:
	var rows: Array = []
	for c in CLASSES:
		for s in STATES:
			rows.append(row(c, s))
	return rows

static func row(c: String, s: String) -> Dictionary:
	if c not in CLASSES or s not in STATES:
		return {"ok": false,
			"error": "unknown class/state refused"}
	var form := "uniform_mask"
	var ceiling := "no content fact"
	var leak := "closed"
	var belief := "unknown"
	if s == "discovered":
		form = "dimmed_silhouette"
		ceiling = "discovered components only"
		leak = "faithful leak bounded to discovered"
		belief = "known stale-as-of last observation"
	elif s == "partial":
		form = "dimmed_where_discovered_masked_else"
		ceiling = "discovered part only, outline never completed"
		leak = "neither-confirm-nor-deny beyond discovered"
		belief = "known part, unknown remainder"
	return {"ok": true, "content_class": c,
		"discovery_state": s, "host": "Prompt 6",
		"subject_fact": c + " below current level",
		"knower_set": "player,dwarf,fortress,civilisation,external reader",
		"per_knower_state": belief,
		"learning_channel": "discovery/revelation moment only",
		"display_ceiling": ceiling,
		"action_ceiling": "dwarf rows only, never player view",
		"silhouette_form": form,
		"leakage_verdict": leak,
		"inference_bound": "no material/depth beyond bound",
		"propagation": "no propagation",
		"persistence": "discovery persists save/load",
		"decay": "contents stale-as-of, no forgetting of discovery",
		"correction": "re-observation corrects stale belief",
		"stale_action": "rowed dwarf belief until corrected",
		"transfer": "save/load/mode-transfer preserves state",
		"player_entitlement": ceiling,
		"dwarf_entitlement": "dwarf knowledge row only",
		"verify": VERIFY_ROW, "label": LABEL}

static func render(c: String, s: String,
		hidden_present: bool) -> Dictionary:
	# Hidden contents deliberately unused where
	# withheld: sampling them is a defect.
	var r := row(c, s)
	if not r["ok"]:
		return r
	return {"ok": true, "form": r["silhouette_form"],
		"identifiable": s == "discovered"}

static func hazards() -> Array:
	return [
		["undiscovered below-content identifiable",
			"repaired-interim"],
		["dimming encodes material/depth",
			"repaired-interim"],
		["partial outline completes via silhouette",
			"repaired-interim"],
		["player view becomes dwarf entitlement",
			"repaired-interim"]]
