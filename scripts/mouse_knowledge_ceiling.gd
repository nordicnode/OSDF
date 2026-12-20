class_name MouseKnowledgeCeiling
extends RefCounted
## Prompt 9.9 sole owner: mouse knowledge ceiling parity with keyboard.
## Interim candidate project-chosen non-classic behind VERIFY-40.20-9-9-knowledge.
## Host Prompt 9, neighbours 9.5/15.18 cited never restated. Template 70.34
## cited never redefined; registers 140.20/444.17 by label only.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY_ID := "VERIFY-40.20-9-9-knowledge"
const SURFACES := ["hover", "tooltip", "cursor_form", "click", "drag_preview", "drag_total"]
const STATES := ["hidden", "empty", "stale_known", "discovered"]
const GENUINE := {
	"mouse_yes": true,          # init.txt [MOUSE:YES]
	"mouse_picture_no": true,   # init.txt [MOUSE_PICTURE:NO]
	"look_bind": true,          # interface.txt D_LOOK REPEAT_NOT (KEY:k per 9.3)
	"ceiling_evidenced": false, # hover/tooltip/cursor/refusal disclosure unevidenced
}
const TUPLE := "70.34 tuple: subject fact+host 9.9, knower player, per-knower state, " \
	+ "learning channel discovery/revelation moment, display/action ceiling per surface, " \
	+ "leakage verdict closed/NCND, propagation none, persistence none, decay none, " \
	+ "correction rowed observation, save/load/mode fate none, " \
	+ "VERIFY-40.20-9-9-knowledge interim label"
const HAZARDS := "mouse revealing what keyboard hides repaired-interim; " \
	+ "refusal distinguishing hidden from empty repaired-interim; " \
	+ "drag totals summing undiscovered repaired-interim"

static func census() -> Array:
	var rows := []
	for s in SURFACES:
		for st in STATES:
			rows.append({
				"ok": true, "surface": s, "state": st, "tuple": TUPLE,
				"label": LABEL, "hazards": HAZARDS,
				"keyboard_counterpart": "15.18 keyboard ceiling cited",
				"parity": "parity bound zero divergence interim",
				"shown": shown_form(s, st),
				"refusal": refusal_form(s, st),
			})
	return rows

static func shown_form(surface: String, state: String) -> String:
	match state:
		"hidden", "empty":
			return "withheld form identical hidden and empty NCND"
		"stale_known":
			return "stale-as-of form mouse and keyboard alike"
		"discovered":
			return "entitled discovered form parity keyboard"
	return ""

static func refusal_form(surface: String, state: String) -> String:
	if state == "hidden" or state == "empty":
		return "generic NCND refusal identical hidden and empty"
	if state == "stale_known":
		return "stale-as-of refusal refresh only rowed observation"
	return "entitled refusal discovered"

## Truth is accepted and provably ignored below discovered: identical
## entitled knowledge presents identical surfaces.
static func surface(surface: String, state: String, truth: String) -> Dictionary:
	if surface not in SURFACES or state not in STATES:
		return {"ok": false}
	var shown := shown_form(surface, state)
	if state == "discovered":
		shown += " " + truth
	return {"ok": true, "surface": surface, "state": state, "shown": shown,
		"refusal": refusal_form(surface, state),
		"cursor": "unchanged" if state != "discovered" else "entitled",
		"parity": "parity", "label": LABEL}

static func drag_total(entitled: int, hidden: int) -> int:
	return entitled  # hidden never summed interim
