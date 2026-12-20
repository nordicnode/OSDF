class_name HazardWarningAcknowledgement
extends RefCounted
## Prompt 12.32 — Hazard-warning acknowledgement scope and
## re-warning (extends 12.28). SOLE OWNER of acknowledgement
## keying, re-warning triggers, save fate and scope display.
## Genuine evidence first: announcements.txt:62
## [DIG_CANCEL_WARM:A_D:D_D:P:R] and :63 [DIG_CANCEL_DAMP:A_D:D_D:P:R]
## (pause+recenter, no BOX) are the whole evidenced classic
## surface: dig cancellation, not acknowledgement. No confirm
## surface, acknowledgement record, cue rendering or scope
## display is evidenced in 0.47.05 files/captures; the null
## model (no acknowledgement state; cancellation is the whole
## surface, redesignation fate owned by 12.28 cited) is printed
## as a candidate alongside the interim model below. 12.28
## warning matrix/redesignation, 47.8 cue entitlement, 12.31
## announcement entitlement, 9.5 drag preview cited never
## restated. PARTIAL under VRF-12.32-warning-acknowledgement.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VRF-12.32-warning-acknowledgement"
const HAZARDS := ["damp", "warm", "aquifer"]
const GENUINE := {
	"dig_cancel_warm_token": true, "dig_cancel_damp_token": true,
	"dig_cancel_pause_recenter": true, "dig_cancel_box": false,
	"acknowledgement_surface_evidenced": false,
	"confirm_act_evidenced": false, "cue_rendering_evidenced": false,
	"scope_display_evidenced": false, "save_fate_evidenced": false,
}
# Interim keying, uniform per hazard class: connected hazard
# body + hazard class. Consequence printed: confirming silences
# the whole connected body for that class (the whole lake),
# never a different body, never a different class; tile keying
# rejected interim (re-warns every adjacent dig), class-only
# keying rejected interim (silences every lake on the map),
# designation-type keying rejected interim (same breach via a
# different designation would re-warn pointlessly). Aquifer
# keys as its own class interim though its cancel announce is
# damp-mediated (12.28 cited): acknowledging damp does not
# silence aquifer or vice versa.
const KEY := "connected hazard body + hazard class"
const TOKEN := {"damp": "DIG_CANCEL_DAMP", "warm": "DIG_CANCEL_WARM",
	"aquifer": "DIG_CANCEL_DAMP"}

static func keying(hazard: String) -> Dictionary:
	if hazard not in HAZARDS:
		return {"ok": false, "reason": "unknown hazard class"}
	return {"ok": true, "hazard": hazard, "key": KEY,
		"consequence": "confirm silences whole connected body for this class only; other body or other class warns again interim",
		"null_model": "candidate: no acknowledgement state; DIG_CANCEL cancellation is whole surface, redesignation fate 12.28 cited",
		"label": LABEL, "verify": VERIFY}

# Re-warning triggers interim. warn = DIG_CANCEL_* fires again
# (12.28 matrix cited for which designations warn at all);
# silent = acknowledgement covers it, designation proceeds.
const TRIGGERS := {
	"same_tiles_same_body": "silent",
	"new_tiles_same_body": "silent",
	"different_designation_same_body": "silent",
	"same_class_different_body": "warn",
	"different_class_same_body": "warn",
	"hazard_state_change": "warn",
	"new_level_same_body": "warn",
	"time_expiry": "silent",
	"season_expiry": "silent",
}

static func rewarn(trigger: String, hazard: String) -> Dictionary:
	if hazard not in HAZARDS:
		return {"ok": false, "reason": "unknown hazard class"}
	if trigger not in TRIGGERS:
		return {"ok": false, "reason": "unknown re-warning trigger"}
	var v: String = TRIGGERS[trigger]
	return {"ok": true, "trigger": trigger, "hazard": hazard,
		"verdict": v,
		"announce": TOKEN[hazard] if v == "warn" else "silence",
		"note": "state change (rising fluid, new level reached) resets acknowledgement interim; no time or season expiry interim",
		"label": LABEL, "verify": VERIFY}

static func save_fate(event: String) -> Dictionary:
	var fates := {
		"save_and_reload_same_save": "acknowledgement records persist with the save interim; acknowledged body stays silent after reload",
		"load_older_save": "records are those of the loaded save only; acknowledgements from a discarded future never resurrect interim",
		"hazard_gone_on_load": "record for a body no longer present is inert, never transfers to a new body interim",
	}
	if event not in fates:
		return {"ok": false, "reason": "unknown save event"}
	return {"ok": true, "event": event, "fate": fates[event],
		"persistence_owner": "cited, not restated",
		"label": LABEL, "verify": VERIFY}

static func scope_display() -> Dictionary:
	# No evidenced cue or display: interim indistinguishable.
	# Inventing a marker would be a non-classic surface; the
	# player learns scope only from warn-or-silent outcome.
	return {"ok": true,
		"rendering": "acknowledged hazard indistinguishable interim; no marker, no list",
		"cue": "47.8 cited; damp/warm cue rendering unevidenced, VERIFY only, never classic-evidenced",
		"preview": "9.5 cited; drag preview shows no acknowledgement state interim",
		"hidden_extent": "warning and preview never name hidden hazard extent interim",
		"label": LABEL, "verify": VERIFY}

static func census() -> Array:
	var rows := []
	for h in HAZARDS:
		var k := keying(h)
		rows.append({"ok": true, "class": "keying:" + h,
			"verdict": k["key"], "announce": TOKEN[h],
			"label": LABEL, "verify": VERIFY})
	for t in TRIGGERS:
		var r := rewarn(t, "damp")
		rows.append({"ok": true, "class": "trigger:" + t,
			"verdict": r["verdict"], "announce": r["announce"],
			"label": LABEL, "verify": VERIFY})
	for e in ["save_and_reload_same_save", "load_older_save",
			"hazard_gone_on_load"]:
		rows.append({"ok": true, "class": "save:" + e,
			"verdict": save_fate(e)["fate"], "announce": "silence",
			"label": LABEL, "verify": VERIFY})
	rows.append({"ok": true, "class": "scope_display",
		"verdict": scope_display()["rendering"],
		"announce": "silence", "label": LABEL, "verify": VERIFY})
	return rows
