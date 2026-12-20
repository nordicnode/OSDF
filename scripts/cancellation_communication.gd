class_name CancellationCommunication
extends RefCounted
## Prompt 12.39 — Cancellation as communication: reporter,
## reason ceiling and shared learning. SOLE OWNER of the
## cancellation report act, its reason specificity ceiling and
## shared failure learning. 12.30 keeps backoff/recovery
## latency, 12.5/12.23 cited by label, 18.9 will keep
## specificity by knowledge, 12.33 channels, 12.35 coalescing;
## all cited, never restated.
## Genuine evidence first: announcements.txt:117
## [CANCEL_JOB:A_D:D_D] display only, no pause/recenter/BOX;
## :62 [DIG_CANCEL_WARM:A_D:D_D:P:R], :63
## [DIG_CANCEL_DAMP:A_D:D_D:P:R] separate pausing classes.
## Capture 16-announcements.png pins the line form
## "<name>, <profession> cancels <job>: <reason>." with
## counted repeats x395 and x20 as separate rows for one
## reporter: serial identical re-reports demonstrably fire in
## genuine and collapse only by count. No shared-learning,
## suppression, reporter-knowledge or ceiling rule is
## evidenced; suppression below is a repaired-behaviour
## ruling, labelled, never a classic row.
## PARTIAL under VERIFY-29.10-cancellation-learning.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-29.10-cancellation-learning"
const CLASSES := ["unreachable_target",
	"forbidden_or_unavailable_item", "dangerous_terrain",
	"interrupted_by_threat", "worker_unavailable",
	"dig_hazard"]
const TOKEN := {"dig_hazard": "DIG_CANCEL_WARM/DIG_CANCEL_DAMP"}
const GENUINE := {
	"cancel_job_token": true, "cancel_job_dd": true,
	"cancel_job_pause": false, "cancel_job_box": false,
	"dig_cancel_pause_recenter": true,
	"line_form_pinned": true,
	"serial_repeats_fire": true,
	"repeat_counts_x395_x20": true,
	"shared_learning_evidenced": false,
	"suppression_evidenced": false,
	"ceiling_evidenced": false,
	"reporter_knowledge_evidenced": false,
}
# Interim specificity ceiling per class: the most the reporter
# may name. Anything past it (unseen item, hidden creature,
# undiscovered feature) degrades to the vague form; naming it
# anyway is an omniscient ruling, refused by default.
const CEILING := {
	"unreachable_target": "inferred: route failure the reporter attempted; never the undiscovered blocker behind it",
	"forbidden_or_unavailable_item": "seen: item or area the reporter reached and found forbidden/absent; never an unseen instance",
	"dangerous_terrain": "seen: hazard on the reporter's own path or site; never a hidden hazard source",
	"interrupted_by_threat": "seen: creature that interrupted the reporter; never an undiscovered creature",
	"worker_unavailable": "self: reporter's own state only; never another dwarf's hidden state",
	"dig_hazard": "inferred: damp/warm stone the digger struck; never the undiscovered fluid body beyond",
}
const VAGUE := {
	"unreachable_target": "Could not find path",
	"forbidden_or_unavailable_item": "Forbidden area",
	"dangerous_terrain": "Dangerous terrain",
	"interrupted_by_threat": "Interrupted",
	"worker_unavailable": "Too injured",
	"dig_hazard": "Damp stone located",
}
# Interim shared learning (repaired ruling): the report informs
# dwarves who perceive it (12.33 cited) plus the player.
# Informed dwarves suppress an identical re-report while the
# knowledge is fresh; uninformed dwarves report their own
# line; a changed reason always reports. Faithful candidate
# printed: no sharing at all, serial re-reports fire and
# collapse by count (capture 16, 12.35 cited).
const FRESH_TICKS := 1200

static func row(cls: String) -> Dictionary:
	if cls not in CLASSES:
		return {"ok": false, "reason": "unknown reason class"}
	return {"ok": true, "class": cls,
		"source": "cancelling dwarf, stable identity keyed, named in pinned line form; never job owner, fortress or label",
		"channel": "CANCEL_JOB announcement interim audience; dig_hazard DIG_CANCEL classes genuine pause+recenter",
		"range": "12.33 cited, never redefined; report informs perceivers interim",
		"occlusion": "12.33 cited; unperceived report teaches nobody interim",
		"eligible": "player always interim ruling; dwarves perceiving the report interim",
		"delay": "immediate interim on cancellation; learning on perception, no telepathy",
		"failure": "uninformed dwarf inherits nothing and reports own line; past-ceiling fact degrades to vague form",
		"ceiling": CEILING[cls], "vague": VAGUE[cls],
		"sharing": "interim repaired: perceivers informed, fresh " + str(FRESH_TICKS) + " ticks or until blocker changes; faithful candidate no sharing, serial repeats xN",
		"label": LABEL, "verify": VERIFY}

# One report act. knowledge: "within_ceiling" or
# "past_ceiling" (blocking fact undiscovered/unseen).
# informed: reporter already received an identical report and
# it is still fresh. changed: reason/blocker changed since.
static func report(cls: String, knowledge: String,
		informed: bool, changed: bool) -> Dictionary:
	if cls not in CLASSES:
		return {"ok": false, "reason": "unknown reason class"}
	if knowledge not in ["within_ceiling", "past_ceiling"]:
		return {"ok": false, "reason": "unknown knowledge state"}
	var verdict := "fire_named_reason"
	if informed and not changed:
		verdict = "suppress_identical_informed"
	elif knowledge == "past_ceiling":
		verdict = "fire_vague_reason"
	elif changed:
		verdict = "fire_changed_reason"
	return {"ok": true, "class": cls, "verdict": verdict,
		"source": "cancelling dwarf stable identity interim",
		"channel": "CANCEL_JOB interim; 12.33 cited",
		"range": "12.33 cited, never redefined",
		"occlusion": "12.33 cited",
		"eligible": "player + perceivers interim",
		"delay": "immediate interim",
		"failure": "past-ceiling fact never named; suppression never hides a changed reason",
		"reason_form": VAGUE[cls] if verdict == "fire_vague_reason" else "named within ceiling interim",
		"label": LABEL, "verify": VERIFY}

# Check leg: successive dwarves at one unreachable job.
# informed_flags[i]: dwarf i perceived an earlier report.
static func sequence(cls: String, informed_flags: Array,
		knowledge: String) -> Dictionary:
	if cls not in CLASSES:
		return {"ok": false, "reason": "unknown reason class"}
	var verdicts := []
	for i in informed_flags.size():
		var r := report(cls, knowledge,
			bool(informed_flags[i]) and i > 0, false)
		verdicts.append(r["verdict"])
	return {"ok": true, "class": cls, "verdicts": verdicts,
		"label": LABEL, "verify": VERIFY}

static func census() -> Array:
	var rows := []
	for c in CLASSES:
		var r := row(c)
		rows.append({"ok": true, "class": "row:" + c,
			"verdict": r["ceiling"], "label": LABEL,
			"verify": VERIFY})
		for combo in [["within_ceiling", false, false],
				["past_ceiling", false, false],
				["within_ceiling", true, false],
				["within_ceiling", true, true]]:
			var a := report(c, combo[0], combo[1], combo[2])
			rows.append({"ok": true,
				"class": "report:" + c + ":" + a["verdict"],
				"verdict": a["verdict"], "label": LABEL,
				"verify": VERIFY})
	return rows
