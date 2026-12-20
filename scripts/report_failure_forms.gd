class_name ReportFailureForms
extends RefCounted
## Prompt 13.30 sole owner: report failure forms.
## Host Prompt 13.29 cited, restated none; cites 13.10
## retention flood, 13.14 unique protection, 13.16 expiry
## cleanup, 13.19 group counts, 70.42 failure template,
## registers 140.27/444.24 by label; none restated. No
## live consumers rewired, no screen changed.
## Genuine evidence first: announcements.txt header :6 UCR
## unit combat/hunting/sparring reports, :7 UCR_A associated
## to any active report and creates none; interface.txt
## :1099 D_REPORTS KEY:r, :2118/:2120 ANNOUNCE_ZOOM z/x
## announcement-log only; capture 17 flat listed rows,
## duplicates uncollapsed, Enter: View report; capture 16
## announcement repeat-collapse x395/x20 (announcements
## surface only). Failure tokens in genuine text are event
## announcements only (FAIL_TO_GRAB_SURFACE, CONSUME_FAILURE,
## FAILED_MOUNT), never a failure-handling rule. Zero
## overflow/coalesc/retry/corrupt/swallow/degraded tokens in
## genuine announcements/interface/d_init text (grep
## verified). No loss detection, overflow behaviour, retry,
## degraded mode, corruption detection, error-surfacing
## channel or recovery invariant is evidenced for reports.
## Interim rows candidate/project-chosen/non-classic, PARTIAL
## naming VERIFY-47.19-13-30-failure,
## VERIFY-127-01-F18-13-30-failure, template 70.42.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-127-01-F18-13-30-failure"
const SPEC_VERIFY := "VERIFY-47.19-13-30-failure"
const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_repeat_collapse_evidenced": true, "loss_detection_evidenced": false, "overflow_behaviour_evidenced": false, "retry_idempotence_evidenced": false, "degraded_mode_evidenced": false, "corruption_detection_evidenced": false, "error_surfacing_channel_evidenced": false, "recovery_invariant_evidenced": false}
const SURFACES := ["announcement_generation", "report_coalescing", "combat_event_reports", "error_warning_surfacing"]
const FORMS := ["partial_failure", "atomicity_unit", "rollback_vs_forward_repair", "retry_idempotence", "degraded_mode", "corruption_detection", "error_surfacing_vs_swallow", "recovery_invariant"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"announcement_generation": ["partial_failure", "atomicity_unit", "rollback_vs_forward_repair", "retry_idempotence", "degraded_mode", "error_surfacing_vs_swallow", "recovery_invariant"],
	"report_coalescing": ["partial_failure", "atomicity_unit", "degraded_mode", "error_surfacing_vs_swallow", "recovery_invariant"],
	"combat_event_reports": ["partial_failure", "atomicity_unit", "rollback_vs_forward_repair", "retry_idempotence", "corruption_detection", "error_surfacing_vs_swallow", "recovery_invariant"],
	"error_warning_surfacing": ["partial_failure", "atomicity_unit", "degraded_mode", "corruption_detection", "error_surfacing_vs_swallow", "recovery_invariant"],
}
const HAZARDS := {
	"distinct_events_coalesced_away_invisibly": "repaired interim",
	"overflow_dropping_reports_uncounted": "repaired interim",
	"retry_duplicating_entries": "repaired interim",
	"error_channel_swallowing_own_failure": "repaired interim",
	"generation_loss_invisible": "repaired interim",
	"corruption_undetected_or_swallowed": "repaired interim",
}
## One census row interim: surface x failure form, full
## 70.42 tuple fields cited. Impossible print impossible.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"partial_failure":
				behaviour = "persisted versus undone sub-effects stated per failure point before, during and after the atomicity unit interim, partial entry never presented whole, sequence gap detected on read"
			"atomicity_unit":
				behaviour = "atomicity unit is one event, announcement or report interim as rowed per surface, observable intermediates named, batch never silently half-applied"
			"rollback_vs_forward_repair":
				behaviour = "forward-repair interim, failed generation queued or degraded to a lesser notice, rollback never rewrites announcements already shown, choice printed per surface"
			"retry_idempotence":
				behaviour = "retry under the event-identity idempotence key interim with a stated bound and loop detection, retry never duplicates an entry, already-applied retry is a no-op"
			"degraded_mode":
				behaviour = "overflow degrades bounded interim, drop oldest, coalesce harder or refuse as rowed, every drop counted and surfaced, degraded bounds printed, never unbounded silent loss"
			"corruption_detection":
				behaviour = "malformed or truncated report store detected at load interim by length and sequence check, corrupt tail quarantined and counted, never silently swallowed or read as whole"
			"error_surfacing_vs_swallow":
				behaviour = "error surfacing channel must not silently swallow its own failures interim, falls back to a rowed secondary channel or persistent failure marker, every other swallow carries printed justification"
			"recovery_invariant":
				behaviour = "recovery restores generation and surfacing interim without replaying stale errors as new, loss counts and failure state persist across save and load, recovered state distinct from never-failed"
	return {"ok": true, "classic": false, "reachable": reachable, "operation_failure_classes": surface + " operation, failure classes interim, rollback, forward-repair, idempotent retry, degraded operation and silent swallow distinct", "atomicity_intermediates": "atomicity unit and observable intermediates interim, failure points before, during and after stated separately", "partial_persisted_vs_undone": "persisted sub-effects stand interim, undone sub-effects named, host state left standing versus undone printed per row", "rollback_vs_forward_repair": "rule printed interim per surface, never merged without a row", "retry_idempotence": "retry rule, event-identity idempotence key, retry bound and loop detection interim, no retry stated in words where that is the ruling", "degraded_mode_bounds": "degraded-operation mode and its bounds interim, entry and overflow counts stated, no degraded mode stated in words where that is the ruling", "corruption_detection": "detection point and method interim, no corruption surface stated in words where that is the ruling", "surfacing_vs_swallow": "error surfacing channel versus silent swallow interim, justification per swallow, unrowed failures show no invented outcome", "recovery_invariants": "recovery procedure and invariants interim, identical rows present identical surfaces, interim never presented as classic", "persistence": "failure and recovery state, loss counts and overflow counts survive save/load/retire/mode-transfer interim, lost never resurrected, recovered never replayed as new", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Failure assessment interim: invisible coalescing, uncounted
## overflow, retry duplication, self-swallowing error channel,
## invisible generation loss, undetected corruption flagged.
static func assess(coalesced_invisible: bool, overflow_uncounted: bool, retry_duplicates: bool, channel_swallows: bool, loss_invisible: bool, corruption_swallowed: bool) -> Dictionary:
	var flags: Array = []
	if coalesced_invisible:
		flags.append("distinct events coalesced away invisibly")
	if overflow_uncounted:
		flags.append("overflow dropping reports uncounted")
	if retry_duplicates:
		flags.append("retry duplicating entries")
	if channel_swallows:
		flags.append("error channel silently swallowing its own failure")
	if loss_invisible:
		flags.append("announcement generation loss invisible")
	if corruption_swallowed:
		flags.append("corruption undetected or silently swallowed")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 3, "unevidenced": 7, "label": LABEL, "verify": VERIFY}
