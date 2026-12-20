class_name CascadeSignalling
extends RefCounted
## Prompt 12.38 — Cascade signalling: rumble, smoke and screams
## as perceivable acts. SOLE OWNER of perceivable signalling and
## responder summoning for environmental cascades. 12.29 keeps
## cascade lines/repeat rules, 12.33 keeps channel/range/
## occlusion rows; both cited, never restated.
## Genuine evidence first: announcements.txt:94
## [CAVE_COLLAPSE:A_D:D_D:P:R] pause+recenter, :122
## [CAUGHT_IN_FLAMES:A_D:UCR_A] combat report only, :165
## [FLOUNDER_IN_LIQUID:A_D] adventure only, :152
## [CREATURE_SOUND:A_D] and :153 [MECHANISM_SOUND:A_D]
## adventure only; no dwarf-mode scream, smoke or rumble
## announcement class in the 339 types (CURRENT_SMELL:214 is
## the adventure smell report, not a fortress cascade signal).
## d_init.txt:41 [CAVEINS:YES], :37 [TEMPERATURE:YES] toggles
## exist. Signal channels, ranges, reactions and repeat gating
## are unevidenced; perceivable channels below are interim and
## never inferred from, or used to gate, the pinned classes.
## PARTIAL under VERIFY-29.6-cascade-audibility.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-29.6-cascade-audibility"
const CLASSES := ["collapse", "fire", "drowning"]
const PERCEIVERS := ["citizen", "military", "child", "pet", "visitor"]
const TOKEN := {"collapse": "CAVE_COLLAPSE",
	"fire": "CAUGHT_IN_FLAMES", "drowning": "FLOUNDER_IN_LIQUID"}
const GENUINE := {
	"cave_collapse_token": true, "cave_collapse_pause_recenter": true,
	"caught_in_flames_token": true, "caught_in_flames_dwarf_log": false,
	"flounder_token": true, "flounder_dwarf_log": false,
	"creature_sound_adventure_only": true,
	"mechanism_sound_adventure_only": true,
	"dwarf_scream_class": false, "dwarf_smoke_class": false,
	"dwarf_rumble_class": false,
	"caveins_toggle": true, "temperature_toggle": true,
	"signal_range_evidenced": false, "reaction_evidenced": false,
	"repeat_gating_evidenced": false,
}
const SIGNALS := {
	"collapse": "interim: rumble sound + dust sight, 12.33 cited",
	"fire": "interim: smoke sight + smell + flame sight, 12.33 cited",
	"drowning": "interim: scream sound + flounder sight, 12.33 cited",
}
const OCCLUSION := {
	"collapse": "interim: rumble through walls capped, sealed walls block dust sight, z attenuates, 12.33 cited",
	"fire": "interim: closed hatch blocks smoke sight, smell capped through doors, fluid blocks, 12.33 cited",
	"drowning": "interim: screams under water muffled to adjacent, walls cap, z attenuates, 12.33 cited",
}

static func signal_row(cls: String) -> Dictionary:
	if cls not in CLASSES:
		return {"ok": false, "reason": "unknown cascade class"}
	return {"ok": true, "class": cls,
		"source": "cascade event itself interim; announcement " + TOKEN[cls] + " genuine flags pinned, never gated by perception",
		"channel": SIGNALS[cls],
		"range": "12.33 cited, never redefined; no classic range asserted",
		"occlusion": OCCLUSION[cls],
		"eligible": "perceivers satisfying the channel row interim; sealed cascade perceives nobody",
		"delay": "immediate interim on emission; smell delayed interim until smoke reaches perceiver",
		"failure": "unperceived cascade summons nobody; pinned announcement class still fires regardless of perceivers",
		"announce": TOKEN[cls], "label": LABEL, "verify": VERIFY}

# Responder reactions interim. Reaction requires perception;
# an unperceived cascade moves nobody, and any arrival without
# perception prints as omniscient ruling or defect, never
# unexamined pathfinding.
const REACTIONS := {
	"collapse": {"citizen": "flee", "military": "investigate",
		"child": "flee", "pet": "flee", "visitor": "flee"},
	"fire": {"citizen": "fetch_water", "military": "investigate",
		"child": "flee", "pet": "flee", "visitor": "ignore"},
	"drowning": {"citizen": "rescue", "military": "rescue",
		"child": "ignore", "pet": "ignore", "visitor": "ignore"},
}

static func reaction(cls: String, perceiver: String, perceived: bool) -> Dictionary:
	if cls not in CLASSES:
		return {"ok": false, "reason": "unknown cascade class"}
	if perceiver not in PERCEIVERS:
		return {"ok": false, "reason": "unknown perceiver class"}
	var verdict: String = REACTIONS[cls][perceiver] if perceived else "none_unperceived"
	return {"ok": true, "class": cls, "perceiver": perceiver,
		"source": "cascade signal interim, 12.33 cited",
		"channel": SIGNALS[cls],
		"range": "12.33 cited, never redefined",
		"occlusion": OCCLUSION[cls],
		"eligible": perceiver + " interim",
		"delay": "on perception interim, no telepathic head start",
		"failure": "outside channel range: no reaction; arrival anyway prints omniscient ruling or defect",
		"verdict": verdict, "label": LABEL, "verify": VERIFY}

# Repeat-line gating interim, citing 12.29 repeat rules without
# restating them. The pinned genuine class is never suppressed:
# CAVE_COLLAPSE pauses and recenters with zero perceivers.
static func repeat_gate(cls: String, new_perceiver: bool, escalation: bool) -> Dictionary:
	if cls not in CLASSES:
		return {"ok": false, "reason": "unknown cascade class"}
	var verdict := "pinned_class_fires_regardless"
	if new_perceiver:
		verdict = "repeat_for_new_perceiver"
	elif escalation:
		verdict = "repeat_on_escalation"
	return {"ok": true, "class": cls,
		"source": "cascade repeat interim, 12.29 cited never restated",
		"channel": SIGNALS[cls],
		"range": "12.33 cited, never redefined",
		"occlusion": OCCLUSION[cls],
		"eligible": "new perceivers interim; nobody perceived still gets pinned class",
		"delay": "on new perception or escalation interim, no timer spam",
		"failure": "repeat gating never suppresses or alters pinned genuine class and flags",
		"verdict": verdict, "announce": TOKEN[cls],
		"label": LABEL, "verify": VERIFY}

static func census() -> Array:
	var rows := []
	for c in CLASSES:
		var s := signal_row(c)
		rows.append({"ok": true, "class": "signal:" + c,
			"verdict": s["channel"], "announce": TOKEN[c],
			"label": LABEL, "verify": VERIFY})
		for p in PERCEIVERS:
			var r := reaction(c, p, true)
			rows.append({"ok": true, "class": "reaction:" + c + ":" + p,
				"verdict": r["verdict"], "announce": TOKEN[c],
				"label": LABEL, "verify": VERIFY})
		for combo in [[false, false], [true, false], [false, true]]:
			var g := repeat_gate(c, combo[0], combo[1])
			rows.append({"ok": true,
				"class": "repeat:" + c + ":" + g["verdict"],
				"verdict": g["verdict"], "announce": TOKEN[c],
				"label": LABEL, "verify": VERIFY})
	return rows
