class_name DigHazardMatrix
extends RefCounted
## Prompt 12.28 — Digging into danger: designation-by-hazard warning
## matrix and redesignation. SOLE OWNER of the seven-by-three matrix
## and redesignation-after-cancel at the announcement/designation
## layer. Genuine evidence first: announcements.txt:62
## [DIG_CANCEL_WARM:A_D:D_D:P:R] and :63 [DIG_CANCEL_DAMP:A_D:D_D:P:R]
## (pause+recenter, no BOX) are the only dig-hazard tokens; there is
## NO aquifer cancel token, so aquifer cells are damp-mediated or
## silent, never an invented label. Designation binds interface.txt:
## DESIGNATE_DIG d, DESIGNATE_CHANNEL h, DESIGNATE_STAIR_UP u,
## DESIGNATE_STAIR_DOWN j, DESIGNATE_STAIR_UPDOWN i, DESIGNATE_RAMP r,
## DESIGNATE_DIG_REMOVE_STAIRS_RAMPS z (capture 23-designations).
## Aquifer is a material property in raws ([AQUIFER] layer/soil).
## Every individual cell, scope, neighbour cancellation, re-fire and
## redesignation fate is unevidenced: interim below.
## 12.4 damp/warm cancel + up-stair no-warning, 47.6 aquifer source,
## 47.8 cues, 12.29 breach chains, 14.8 queued fate, 6.14 fixture
## cited never restated. PARTIAL under VRF-12.28-hazard-matrix.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VRF-12.28-hazard-matrix"
const DESIGNATIONS := ["mine", "channel", "up_stair", "down_stair",
	"updown_stair", "up_ramp", "remove_up_stairs_ramps"]
const HAZARDS := ["damp", "warm", "aquifer"]
const GENUINE := {
	"dig_cancel_warm_token": true, "dig_cancel_damp_token": true,
	"dig_cancel_pause_recenter": true, "dig_cancel_box": false,
	"aquifer_cancel_token": false, "designation_binds_seven": true,
	"aquifer_material_property": true, "cell_behaviour_evidenced": false,
	"redesignation_evidenced": false, "scope_evidenced": false,
}
# Interim matrix: verdict warn_and_cancel / silent. No warn_only cell
# interim: evidenced mechanism is cancellation, not warning alone.
# Up-stair silent per 12.4 cited (damp); warm/aquifer symmetry is
# stated interim, not filled silently. Remove silent: removes an
# existing stair/ramp, opens no new breach interim.
const SILENT_TYPES := ["up_stair", "remove_up_stairs_ramps"]
const TOKEN := {"damp": "DIG_CANCEL_DAMP", "warm": "DIG_CANCEL_WARM",
	"aquifer": "DIG_CANCEL_DAMP"}

static func cell(designation: String, hazard: String) -> Dictionary:
	if designation not in DESIGNATIONS or hazard not in HAZARDS:
		return {"ok": false, "reason": "unknown designation or hazard"}
	var silent := designation in SILENT_TYPES
	return {"ok": true, "designation": designation, "hazard": hazard,
		"verdict": "silent" if silent else "warn_and_cancel",
		"announce": "silence" if silent else TOKEN[hazard],
		"aquifer_mediated": hazard == "aquifer" and not silent,
		"scope": "once per connected area per hazard interim; neighbouring designations of other types in same area cancel with it interim",
		"refire": "second area or second level re-fires interim; same area only via redesignation rule",
		"breach_chain": "12.29 cited: " + ("caught-in-flames" if hazard == "warm" else "drowning") + " / collapse",
		"label": LABEL, "verify": VERIFY}

static func redesignate(designation: String, hazard: String,
		same_hazard_body: bool, queued: String) -> Dictionary:
	if designation not in DESIGNATIONS or hazard not in HAZARDS:
		return {"ok": false, "reason": "unknown designation or hazard"}
	if queued not in ["direct", "queued", "macro", "paused"]:
		return {"ok": false, "reason": "unknown input route"}
	# Deliberate breach path interim: redesignating the same tiles
	# into the same hazard body proceeds with no second cancel, so
	# flood/magma engineering stays possible; a new hazard body
	# warns and cancels again. Queued/macro/paused follow the same
	# cells, no bypass (14.8 cited). No confirmation dialog invented.
	var c := cell(designation, hazard)
	if c["verdict"] == "silent":
		return {"ok": true, "fate": "proceeds_silent", "announce": "silence",
			"route": queued, "label": LABEL, "verify": VERIFY}
	if same_hazard_body:
		return {"ok": true, "fate": "proceeds_deliberate_breach",
			"announce": "silence", "route": queued,
			"note": "no re-warning, no confirmation dialog interim",
			"label": LABEL, "verify": VERIFY}
	return {"ok": true, "fate": "warn_and_cancel_again",
		"announce": TOKEN[hazard], "route": queued,
		"label": LABEL, "verify": VERIFY}

static func census() -> Array:
	var rows := []
	for d in DESIGNATIONS:
		for h in HAZARDS:
			var c := cell(d, h)
			rows.append({"ok": true, "class": "cell:" + d + ":" + h,
				"verdict": c["verdict"], "announce": c["announce"],
				"scope": c["scope"], "refire": c["refire"],
				"breach_chain": c["breach_chain"],
				"aquifer_source": "47.6 cited unchanged" if h == "aquifer" else "n/a",
				"queued_fate": "14.8 cited; queued/macro/paused follow cell, no bypass interim",
				"hazards": "repaired-interim: silent cells explicit, never omission",
				"label": LABEL, "verify": VERIFY})
	for h in HAZARDS:
		rows.append({"ok": true, "class": "redesignation:" + h,
			"verdict": "same body proceeds deliberate breach silent; new body warn_and_cancel again interim",
			"announce": TOKEN[h], "label": LABEL, "verify": VERIFY,
			"hazards": "repaired-interim: deliberate breach possible, first warning is the protection"})
	return rows
