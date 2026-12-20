extends RefCounted
## Prompt 9.3 sole owner: mouse hover, click-inspect, rectangle
## designation and placement preview under ignorance. Host 9.1/9.2,
## 6.8 req 4, 6.10, 15.1, 4.11, 9.4 geometry cited, never restated.
## Genuine pins: init.txt [MOUSE:YES], [MOUSE_PICTURE:NO];
## interface.txt D_LOOK KEY:k. No hover capture exists; disclosure
## per target unpinned. No live consumers rewired.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY_ROWS := ["VRF-9.3-mouse-knowledge"]
const GENUINE := {
	"mouse_default_on": true,
	"mouse_picture_default_off": true,
	"look_key_k": true,
	"hover_disclosure_evidenced": false,
	"click_inspect_evidenced": false,
	"rectangle_count_evidenced": false,
}
const SURFACES := ["hover", "click_inspect", "rectangle", "preview"]
const TARGETS := ["unrevealed_tile", "undiscovered_creature",
	"hidden_ore_feature", "sealed_container", "level_below",
	"alias_creature"]

static func census() -> Array:
	var rows := []
	for s in SURFACES:
		for t in TARGETS:
			rows.append(table_row(s, t))
	return rows

static func table_row(surface: String, target: String) -> Dictionary:
	if surface not in SURFACES or target not in TARGETS:
		return {"ok": false, "reason": "unknown surface or target"}
	return {
		"ok": true, "surface": surface, "target": target,
		"tuple": "12.17 entity/knower/surface/timing/grade/as-of/" +
			"naming-form cited; canonical table 63.14 cited not " +
			"landed; 6.14 fixture cited",
		"query_route": "revealed/known view only (2.3/63.14 cited); " +
			"authoritative tile never queried, interim",
		"parity": "mouse learns nothing keyboard loo[k] may not; " +
			"no asymmetry row assigned, interim",
		"disclosure": "entitled text only; hidden contents give " +
			"the same nothing/generic form as their absence, interim",
		"behaviour": "click, highlight, sound, failure, count, tint " +
			"and error identical whether hidden contents present " +
			"or absent, interim",
		"count": "rectangle/preview counts and validity computed " +
			"over entitled tiles only; unrevealed contribute the " +
			"printed generic form, interim",
		"timing": "hover text flips no earlier than discovery tick " +
			"or its 12.31 announcement row, interim; hover delay " +
			"constant, encodes nothing",
		"hazards": "repaired-interim: hover/click naming hidden " +
			"contents, click differing over a hidden ambusher, " +
			"rectangle count or preview tint encoding hidden " +
			"state are all repaired, labelled interim",
		"label": LABEL, "verify": VERIFY_ROWS,
	}

## Pure resolution: entitled text in, truth accepted only to prove
## it is ignored. Identical entitled input => identical output.
static func resolve(surface: String, entitled_text: String,
		_truth: Dictionary) -> Dictionary:
	if surface not in SURFACES:
		return {"ok": false, "reason": "unknown surface"}
	return {"ok": true, "surface": surface, "text": entitled_text,
		"highlight": entitled_text != "", "panel": false}

## Rectangle count over entitled tiles only.
static func rect_count(entitled_tiles: int, _hidden_tiles: int) -> int:
	return entitled_tiles
