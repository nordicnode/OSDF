class_name ReportLifecycleTransitions
extends RefCounted
## Prompt 13.24 sole owner: report lifecycle transitions.
## Only evidenced states (listed row, viewed via Enter) and
## UCR/UCR_A creation routing have rows; unread/read/expired/
## archived/deleted states are labelled unpinned/invented and
## no lifecycle tuple is asserted as classic. Host Prompt 13
## cited, restated none; cites 13.7 report lifecycle, 13.10
## retention flood, 13.16 expiry cleanup, 70.36 lifecycle
## template, registers 140.21/444.18 by label; none restated.
## No live consumers rewired, no screen changed.
## Genuine evidence first: announcements.txt header :6 UCR
## unit combat/hunting/sparring reports, :7 UCR_A associated
## to any active report and creates none; interface.txt
## :1099 D_REPORTS KEY:r, :2118/:2120 ANNOUNCE_ZOOM z/x
## announcement-log only; capture 17 flat listed rows of the
## form the <unit> is fighting!, Enter: View report. Zero
## unread/archiv/expir tokens in genuine announcements,
## interface and d_init text (grep verified, 0 hits in all
## three); no read marker, expiry, archiving, deletion,
## residue or reversal surface is evidenced for reports, and
## no read state is evidenced to survive save and load.
## Interim rows candidate/project-chosen/non-classic, PARTIAL
## naming VERIFY-41.19-13-24-lifecycle,
## VERIFY-121-01-F18-13-24-lifecycle-transitions.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-121-01-F18-13-24-lifecycle-transitions"
const SPEC_VERIFY := "VERIFY-41.19-13-24-lifecycle"
const GENUINE := {"listed_row_evidenced": true, "viewed_via_enter_evidenced": true, "ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "unread_state_evidenced": false, "read_state_evidenced": false, "read_state_survives_save_load_evidenced": false, "expired_state_evidenced": false, "archived_state_evidenced": false, "deleted_state_evidenced": false, "residue_ledger_evidenced": false, "reversal_route_evidenced": false}
## Only evidenced states get rows. The refused list is printed
## so no builder presents invented lifecycle states as classic.
const CLASSES := ["combat", "hunting", "sparring"]
const STATES := ["listed", "viewed_via_enter"]
const REFUSED_STATES := ["unread", "read", "expired", "archived", "deleted"]
## Subject fates and residue forms are interim labels only,
## never presented as classic lifecycle behaviour.
const SUBJECT_FATES := ["present", "removed", "deleted"]
const HAZARDS := {
	"deleted_reports_reappear_after_load": "repaired interim",
	"expired_reports_still_listed_as_live": "repaired interim",
	"residue_references_dangle_after_entity_deletion": "repaired interim",
	"ucr_a_creates_report": "repaired interim",
	"read_state_asserted_classic": "repaired interim",
}
## One census row interim: evidenced class x evidenced state,
## full 70.36 tuple fields cited. Non-evidenced states return
## ok=false: no lifecycle row is built for them.
static func row(report_class: String, state: String) -> Dictionary:
	if REFUSED_STATES.has(state):
		return {"ok": false, "classic": false, "refused_unpinned_state": state, "label": LABEL, "verify": VERIFY}
	if not CLASSES.has(report_class) or not STATES.has(state):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	return {"ok": true, "classic": false, "entity_state_census": report_class + " report, " + state + " interim", "report_class": report_class, "state": state, "entry_guard": "UCR association interim" if state == "listed" else "Enter: View report interim", "exit_guard": "none evidenced interim", "reversible_or_absorbing": "unpinned interim, no reversal route evidenced", "interrupted_transition_fate": "no interrupted state evidenced interim", "residue_ledger": "no residue evidenced interim", "history_memory_reference_residue": "none evidenced interim", "dangling_reference_successor": "printed tombstone interim, never dangling or retargeted", "save_load_mode_fate": "listed/viewed only interim, reload resurrects nothing interim", "label": LABEL, "verify": VERIFY}
## Lifecycle assessment interim: only evidenced states and
## routing may be presented; presenting an invented state as
## classic, UCR_A creating a report, a deleted report
## reappearing after load, an expired report listed as live,
## or a residue reference dangling is flagged.
static func assess(presented_states: Array, ucr_a_creates: bool, deleted_reappears: bool, expired_listed_live: bool, residue_dangles: bool) -> Dictionary:
	var flags: Array = []
	for s in presented_states:
		if REFUSED_STATES.has(String(s)):
			flags.append("unpinned lifecycle state presented as classic: " + String(s))
		elif not STATES.has(String(s)):
			flags.append("unknown lifecycle state: " + String(s))
	if ucr_a_creates:
		flags.append("UCR_A creates a report instead of only associating")
	if deleted_reappears:
		flags.append("deleted report reappears after load")
	if expired_listed_live:
		flags.append("expired report still listed as live")
	if residue_dangles:
		flags.append("residue reference dangles after entity deletion")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	return {"classes": CLASSES.size(), "states": STATES.size(), "rows": CLASSES.size() * STATES.size(), "refused_states": REFUSED_STATES.size(), "hazards": HAZARDS.size(), "genuine_pins": 4, "unevidenced": 8, "label": LABEL, "verify": VERIFY}
