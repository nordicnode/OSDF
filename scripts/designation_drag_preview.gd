extends RefCounted
## Prompt 9.5 sole owner: designation drag-preview knowledge and
## refusal feedback (extends 9.3). 9.4 geometry, 12.28 hazard
## warnings, 47.8 damp/warm cues, 2.5 freshness, 6.14 fixture
## cited, never restated. Genuine pins: interface.txt D_DESIGNATE
## KEY:d and DESIGNATE_* binds; init.txt [MOUSE:YES],
## [MOUSE_PICTURE:NO]. Preview rendering, count form and refusal
## feedback unevidenced. No live consumers rewired.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY_ROWS := ["VRF-9.5-drag-preview"]
const GENUINE := {
	"designate_key_d": true,
	"mouse_yes_picture_no": true,
	"preview_rendering_evidenced": false,
	"count_readout_evidenced": false,
	"refusal_feedback_evidenced": false,
}
const CLASSES := ["revealed_designatable", "revealed_blocked",
	"unrevealed", "revealed_invalid_type", "hazard_cue"]

static func census() -> Array:
	var rows := []
	for c in CLASSES:
		rows.append(table_row(c))
	return rows

static func table_row(cls: String) -> Dictionary:
	if cls not in CLASSES:
		return {"ok": false, "reason": "unknown class"}
	return {
		"ok": true, "class": cls,
		"tuple": "9.3 ignorance cited; 9.4 geometry cited; " +
			"12.28 warnings cited; 47.8 cues cited; " +
			"2.5 freshness cited; 6.14 fixture cited",
		"preview": preview_cell(cls, "solid")["form"],
		"count": "entitled designatable tiles only; unrevealed " +
			"and blocked excluded, identical whatever hidden " +
			"contents are, interim",
		"refusal": "aggregate signal only, never per-tile " +
			"hidden reasons, interim",
		"dynamics": "grow/shrink restores prior rendering " +
			"exactly; reveal mid-drag updates same beat; " +
			"cancel leaves no designation, count residue or " +
			"knowledge gain; previewing reveals nothing, interim",
		"hazards": "repaired-interim: preview leaking hidden " +
			"solidity/fluid/designatability, count teaching " +
			"hidden layout by arithmetic, silent partial " +
			"refusal, cancel residue are all repaired, interim",
		"label": LABEL, "verify": VERIFY_ROWS,
	}

## Preview cell. Hidden content is accepted only to prove it is
## ignored: unrevealed is one uniform form for every content.
static func preview_cell(cls: String, _hidden: String) -> Dictionary:
	match cls:
		"revealed_designatable":
			return {"ok": true, "form": "designatable preview, interim"}
		"revealed_blocked":
			return {"ok": true, "form": "blocked preview, interim"}
		"unrevealed":
			return {"ok": true, "form": "uniform unrevealed preview, interim"}
		"revealed_invalid_type":
			return {"ok": true, "form": "invalid-for-type preview, interim"}
		"hazard_cue":
			return {"ok": true, "form": "cue preview citing 12.28/47.8, interim"}
		_:
			return {"ok": false, "reason": "unknown class"}

## Count readout: entitled designatable only. Unrevealed/blocked
## counts are inputs only to prove they cannot move the readout.
static func count_readout(entitled: int, _unrevealed: int,
		_blocked: int) -> Dictionary:
	if entitled < 0:
		return {"ok": false, "reason": "negative count"}
	return {"ok": true, "count": entitled,
		"form": "entitled designatable count, interim"}

## Release: aggregate refusal signal, no hidden enumeration.
static func release(applied: int, refused_entitled: int,
		_refused_hidden: int) -> Dictionary:
	if applied < 0 or refused_entitled < 0:
		return {"ok": false, "reason": "negative count"}
	return {"ok": true, "applied": applied,
		"signal": "aggregate partial-refusal signal, interim" \
			if refused_entitled > 0 else "no refusal signal, interim",
		"hidden_reasons_enumerated": false}

static func cancel() -> Dictionary:
	return {"ok": true, "designation": "none",
		"count_residue": "none", "knowledge_gain": "none"}
