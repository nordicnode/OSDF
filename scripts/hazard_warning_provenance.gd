class_name HazardWarningProvenance
extends RefCounted
## Prompt 12.37 — Hazard-warning provenance: who noticed, and
## what acknowledgement silences. SOLE OWNER of hazard-warning
## provenance and the in-world meaning of acknowledgement scope.
## Genuine evidence first: announcements.txt:62
## [DIG_CANCEL_WARM:A_D:D_D:P:R] and :63 [DIG_CANCEL_DAMP:A_D:D_D:P:R]
## (pause+recenter, no BOX) are the whole evidenced classic
## surface. No acknowledgement surface, noticing act, warning
## audience or provenance is evidenced in 0.47.05 files/captures;
## damp/warm warnings are never presented as dwarf detection.
## The null model (no acknowledgement state; cancellation is the
## whole surface) is printed as a candidate alongside the interim
## model. 12.28 warning matrix/redesignation and 12.32
## acknowledgement scope mechanics cited, never restated; 12.33
## channels/range/occlusion cited, never redefined. PARTIAL
## under VERIFY-29.5-damp-stone-knowledge.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-29.5-damp-stone-knowledge"
const HAZARDS := ["damp", "warm", "aquifer"]
const TOKEN := {"damp": "DIG_CANCEL_DAMP", "warm": "DIG_CANCEL_WARM",
	"aquifer": "DIG_CANCEL_DAMP"}
const GENUINE := {
	"dig_cancel_warm_token": true, "dig_cancel_damp_token": true,
	"dig_cancel_pause_recenter": true, "dig_cancel_box": false,
	"acknowledgement_surface_evidenced": false,
	"noticing_act_evidenced": false,
	"warning_audience_evidenced": false,
	"dwarf_detection_evidenced": false,
	"provenance_evidenced": false,
}
const NULL_MODEL := "candidate: no acknowledgement state; DIG_CANCEL_WARM/DAMP cancellation is the whole evidenced classic surface (announcements.txt:62-63), redesignation fate 12.28 cited"

# Noticing channel per hazard class interim. Default row is
# 'no in-world noticing evidenced'; the interim candidate names
# the digger who would strike the hazard as noticer, labelled
# non-classic, never baked as dwarf detection.
static func noticing(hazard: String) -> Dictionary:
	if hazard not in HAZARDS:
		return {"ok": false, "reason": "unknown hazard class"}
	return {"ok": true, "hazard": hazard,
		"source": "no in-world noticing evidenced; interim candidate noticer: digger assigned to strike the hazard tile",
		"channel": "none evidenced; interim candidate sight on approach, 12.33 cited",
		"range": "12.33 cited, never redefined",
		"occlusion": "12.33 cited, never redefined",
		"eligible": "interim candidate: striking digger only; no other dwarf learns from noticing alone",
		"delay": "interim: warning at designation strike attempt, no earlier telepathy",
		"failure": "unnoticed hazard warns nobody in-world; player line is omniscient ruling below",
		"announce": TOKEN[hazard],
		"label": LABEL, "verify": VERIFY}

# Warning scope per class interim: player only, printed as an
# explicit player-omniscient ruling, never classic fact. The
# warning changes no dwarf behaviour by itself; fortress-wide
# knowledge would need a carrier act, which no row grants.
static func warning_scope(hazard: String) -> Dictionary:
	if hazard not in HAZARDS:
		return {"ok": false, "reason": "unknown hazard class"}
	return {"ok": true, "hazard": hazard,
		"source": "interface, no dwarf speaker evidenced",
		"channel": "announcement line " + TOKEN[hazard] + " pause+recenter genuine flags",
		"range": "player only interim; no in-world range",
		"occlusion": "none interim; walls do not gate the player line, omniscient ruling",
		"eligible": "player only interim; not fortress-wide, not designating dwarf, not striking digger",
		"delay": "immediate interim at cancellation",
		"failure": "no dwarf receives it; behaviour change without a carrier act would print as omniscient ruling, never interface convenience",
		"ruling": "player-omniscient-by-design ruling, explicit, never smuggled as classic fact",
		"faithful_vs_repaired": "faithful candidate: instant player revelation with no dwarf noticing; repaired candidate: digger noticing and reporting; both VERIFY-flagged, neither silently preserved nor fixed",
		"label": LABEL, "verify": VERIFY}

# Acknowledgement meaning interim, citing 12.32 mechanics
# without restating them. Silences only named audiences:
# the player, and diggers already informed of this hazard.
# Never retroactively informs an uninformed digger.
static func acknowledgement(hazard: String) -> Dictionary:
	if hazard not in HAZARDS:
		return {"ok": false, "reason": "unknown hazard class"}
	return {"ok": true, "hazard": hazard,
		"source": "player act interim; no in-world speaker evidenced",
		"channel": "none evidenced; interim player-facing dismissal / order to proceed",
		"range": "12.32 scope mechanics cited, never restated",
		"occlusion": "12.33 cited, never redefined",
		"eligible": "silences player and already-informed diggers only interim",
		"delay": "immediate interim for named audiences",
		"failure": "uninformed digger is not informed by acknowledgement; see reset rows",
		"meaning": "interim: order to proceed / standing policy for named audiences; purely player-facing dismissal remains candidate",
		"null_model": NULL_MODEL,
		"label": LABEL, "verify": VERIFY}

# Reset rows interim. A fresh, uninformed digger re-warns;
# the original informed digger proceeds silent. Difference is
# never erased by a fortress-wide flag nobody communicated.
const RESETS := {
	"new_uninformed_digger": "rewarn",
	"original_informed_digger": "silent",
	"new_designation_same_digger": "silent",
	"changed_hazard_class": "rewarn",
	"hazard_newly_noticed_after_ack": "rewarn",
}

static func reset(event: String, hazard: String) -> Dictionary:
	if hazard not in HAZARDS:
		return {"ok": false, "reason": "unknown hazard class"}
	if event not in RESETS:
		return {"ok": false, "reason": "unknown reset event"}
	var v: String = RESETS[event]
	return {"ok": true, "event": event, "hazard": hazard,
		"source": "provenance row interim; 12.28 redesignation cited",
		"channel": TOKEN[hazard] if v == "rewarn" else "silence",
		"range": "12.33 cited, never redefined",
		"occlusion": "12.33 cited, never redefined",
		"eligible": "player re-warned interim; uninformed digger gains no knowledge from prior acknowledgement",
		"delay": "at strike attempt interim",
		"failure": "acknowledgement never silences a class for a digger who could not have received it",
		"verdict": v,
		"announce": TOKEN[hazard] if v == "rewarn" else "silence",
		"label": LABEL, "verify": VERIFY}

static func census() -> Array:
	var rows := []
	for h in HAZARDS:
		var n := noticing(h)
		rows.append({"ok": true, "class": "noticing:" + h,
			"verdict": n["source"], "announce": TOKEN[h],
			"label": LABEL, "verify": VERIFY})
		var s := warning_scope(h)
		rows.append({"ok": true, "class": "scope:" + h,
			"verdict": s["eligible"], "announce": TOKEN[h],
			"label": LABEL, "verify": VERIFY})
		var a := acknowledgement(h)
		rows.append({"ok": true, "class": "ack:" + h,
			"verdict": a["eligible"], "announce": "silence",
			"label": LABEL, "verify": VERIFY})
	for e in RESETS:
		var r := reset(e, "damp")
		rows.append({"ok": true, "class": "reset:" + e,
			"verdict": r["verdict"], "announce": r["announce"],
			"label": LABEL, "verify": VERIFY})
	rows.append({"ok": true, "class": "null_model",
		"verdict": NULL_MODEL, "announce": "DIG_CANCEL_DAMP",
		"label": LABEL, "verify": VERIFY})
	return rows
