class_name ReportEscalationForms
extends RefCounted
## Prompt 13.63 sole owner: report escalation forms.
## Host Prompt 13.62 cited, restated none; cites
## exception 79 (carve-outs), boundary 45
## (thresholds), feedback 65 (regulation),
## propagation 66 (spread), risk 54 (hazard),
## contention 69 (arbitration), failure 47 (loss
## handling), absence 43, signalling 77 (display
## transmission), 70.75 escalation template,
## registers 140.60/444.57 by label; none restated.
## No live consumers rewired, no screen changed.
## Genuine evidence first: announcements.txt header :6
## UCR unit combat/hunting/sparring reports, :7 UCR_A
## associated to any active report and creates none,
## header BOX/P/R flags pause and recenter the game,
## :9 REACHED_PEAK A_D:D_D:BOX (mountain-peak
## announcement, not a report escalation rule),
## :117 CANCEL_JOB A_D:D_D; interface.txt :1099
## D_REPORTS KEY:r, :2118/:2120 ANNOUNCE_ZOOM z/x
## announcement-log only; capture 17 flat listed rows,
## duplicates uncollapsed, Enter: View report; capture
## 16 announcement repeat-collapse x395/x20
## (announcements surface only, exact count shown).
## Zero escalat/de-escalat/trigger_threshold/
## escalation_step/ceiling/suppressed/dormant tokens
## in genuine announcements, interface and d_init
## text (grep verified; only REACHED_PEAK mountain
## announcement and CANNOT_SPEAK substring hits).
## No escalated subject, escalation source, escalation
## kind, trigger threshold, escalation step, ceiling
## or cap, de-escalation trigger, escalation display
## rule or escalation recording rule is evidenced for
## reports, and no classic report escalation
## behaviour exists to copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-80-01-F19-13-63-escalation,
## VERIFY-160-01-F18-13-63-escalation, template 70.75.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-160-01-F18-13-63-escalation"
const SPEC_VERIFY := "VERIFY-80-01-F19-13-63-escalation"

const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "escalated_subject_evidenced": false, "escalation_source_evidenced": false, "escalation_kind_evidenced": false, "trigger_threshold_evidenced": false, "escalation_step_evidenced": false, "ceiling_or_cap_evidenced": false, "de_escalation_trigger_evidenced": false, "escalation_display_rule_evidenced": false, "escalation_recording_evidenced": false}
const SURFACES := ["announcement_and_report_lists", "combat_and_sparring_reports", "unit_and_item_reports", "repeat_and_filter_entries", "report_detail_views"]
const FORMS := ["escalated_subject", "escalation_source", "escalation_kind", "trigger_threshold", "escalation_step", "ceiling_or_cap", "de_escalation_trigger", "escalation_display_rule", "escalation_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"announcement_and_report_lists": ["escalated_subject", "escalation_source", "escalation_kind", "trigger_threshold", "escalation_step", "ceiling_or_cap", "de_escalation_trigger", "escalation_display_rule", "escalation_recording"],
	"combat_and_sparring_reports": ["escalated_subject", "escalation_source", "escalation_kind", "trigger_threshold", "escalation_step", "ceiling_or_cap", "de_escalation_trigger", "escalation_display_rule", "escalation_recording"],
	"unit_and_item_reports": ["escalated_subject", "escalation_source", "escalation_kind", "trigger_threshold", "escalation_step", "ceiling_or_cap", "escalation_display_rule", "escalation_recording"],
	"repeat_and_filter_entries": ["escalated_subject", "escalation_source", "escalation_kind", "trigger_threshold", "escalation_step", "de_escalation_trigger", "escalation_display_rule", "escalation_recording"],
	"report_detail_views": ["escalated_subject", "escalation_source", "escalation_kind", "trigger_threshold", "ceiling_or_cap", "de_escalation_trigger", "escalation_display_rule", "escalation_recording"],
}
const HAZARDS := {
	"peak_displayed_resolved_second_shares_escalation": "repaired interim",
	"suppressed_returns_dormant_after_reload_no_dormancy_rowed": "repaired interim",
	"escalated_unrowed_source": "repaired interim",
	"stepped_unrowed_trigger": "repaired interim",
	"ceiling_invented_contrary_to_rows": "repaired interim",
	"no_escalation_collapsed_dormant": "repaired interim",
}
## One census row interim: surface x escalation form,
## full 70.75 tuple fields cited. Impossible print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"escalated_subject":
				behaviour = "the escalated subject, a report entry, an announcement entry, a detail view, a filter entry, a repeat state or no escalated subject at all exactly as rowed and never assumed, is printed interim citing exception (round 79) and boundary (round 45), dormant distinct from watching, watching from triggered, triggered from escalating, escalating from peak, peak from de-escalating, de-escalating from resolved, resolved from suppressed, suppressed from no-escalation, triggered from dormant, absence of an escalated subject, an escalation source, an escalation kind, a trigger threshold, an escalation step, a ceiling or cap, a de-escalation trigger or an escalation display rule stated in words never left blank, a surface with no escalation at all printing its no-escalation row explicitly, a report list never displaying a peak escalation for a report entry whose rowed escalation was resolved while a second case shares that escalation"
			"escalation_source":
				behaviour = "the escalation source, report category, announcement designation, filter state, a detail-view category or no escalation source as rowed and never assumed, is printed interim citing feedback (round 65) and propagation (round 66), escalating only on the rowed rule, never by display accident or an unrowed source, a case never escalated from an unrowed source"
			"escalation_kind":
				behaviour = "the escalation kind exactly as rowed and never a blended or unnamed kind is printed interim citing risk (round 54), peak or suppressed presentation only where rowed, at its rowed kind and with its rowed step outcome, resolved never presented as peak"
			"trigger_threshold":
				behaviour = "the trigger threshold exactly as rowed and never a blended or unnamed threshold is printed interim citing boundary (round 45) and contention (round 69), with no invented classic threshold, threshold crossing stated with its step, watching kept strictly apart from dormant and from triggered, a case never stepped by an unrowed trigger"
			"escalation_step":
				behaviour = "the escalation step exactly as rowed and never a blended or unnamed step is printed interim citing feedback (round 65) and risk (round 54), levels never jumped arbitrarily, escalating kept strictly apart from triggered and from peak"
			"ceiling_or_cap":
				behaviour = "the ceiling or cap deciding each case before it counts as watching, triggered, escalating, peak, de-escalating, resolved or suppressed is printed interim citing contention (round 69) and failure (round 47), ceiling never invented contrary to rows, whether peak and suppressed cases are held, stepped, capped, released, resolved or left dormant stated, peak kept strictly apart from escalating"
			"de_escalation_trigger":
				behaviour = "the de-escalation trigger, what is kept or withdrawn, and when a case counts as resolved rather than de-escalating are printed interim citing failure (round 47) and absence (round 43), with no invented trigger, suppressed never presented as dormant, a suppressed escalation never returning as dormant after save and load where no dormancy was rowed"
			"escalation_display_rule":
				behaviour = "the escalation display rule is printed interim citing signalling (round 77), whether dormant, watching, triggered, escalating, peak, de-escalating, resolved, suppressed and no-escalation states are distinguishable, and whether escalation source, escalation kind, trigger threshold, escalation step and ceiling or cap are shown or hidden, stated, no-escalation never collapsed into dormant"
			"escalation_recording":
				behaviour = "escalation recording is printed interim citing propagation (round 66), whether each trigger, step, peak and de-escalate event is recorded, where, and whether it survives save, load and destruction stated, no-escalation never carrying an escalated subject, escalation source, escalation kind, trigger threshold, escalation step, ceiling or cap or de-escalation trigger"
	return {"ok": true, "classic": false, "reachable": reachable, "escalated_subject": "escalated subject interim (report entry/announcement entry/detail view/filter entry/repeat state/no escalated subject as rowed), no escalated subject stated in words where that is the ruling, dormant distinct from watching, suppressed from no-escalation, triggered from dormant", "escalation_source": "escalation source interim (report category/announcement designation/filter state/detail-view category/no escalation source as rowed), no escalation source stated in words where that is the ruling, case never escalated from an unrowed source", "escalation_kind": "escalation kind interim exactly as rowed, no escalation kind stated in words where that is the ruling, never a blended or unnamed kind, resolved distinct from peak", "trigger_threshold": "trigger threshold interim exactly as rowed, no threshold stated in words where that is the ruling, no invented classic threshold, watching distinct from dormant, case never stepped by an unrowed trigger", "escalation_step": "escalation step interim exactly as rowed, no step stated in words where that is the ruling, levels never jumped arbitrarily, escalating distinct from peak", "ceiling_or_cap": "ceiling or cap interim, no ceiling stated in words where that is the ruling, ceiling never invented contrary to rows, peak and suppressed cases held/stepped/capped/released/resolved/left dormant as rowed", "de_escalation_trigger": "de-escalation trigger interim, what is kept or withdrawn stated, resolved distinct from de-escalating, suppressed distinct from dormant", "escalation_display_rule": "escalation display rule interim, all nine variants distinguishable as rowed, shown or hidden stated, no-escalation never collapsed into dormant", "escalation_recording": "escalation recording interim, no record stated in words where that is the ruling, no-escalation never carrying an escalated subject, escalation source, escalation kind, trigger threshold, escalation step, ceiling or cap or de-escalation trigger", "persistence": "persistence across save, load, transform and transfer interim, escalated subject, escalation source, escalation kind, trigger threshold, escalation step, ceiling or cap, de-escalation trigger and escalation display state preserved or recomputation point printed, trigger/step/peak/de-escalate rowed transitions, a reload neither returning a suppressed escalation as dormant where no dormancy was rowed nor displaying a peak escalation for a resolved case, a contradicted row reopens its Check", "unknown_escalation": "unknown escalation interim, unknown represented unknown, never shown as dormant, watching, triggered, escalating, peak, de-escalating, resolved, suppressed or no-escalation, unrowed escalation gets no invented source, threshold or ceiling ruling", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Escalation assessment interim: peak for resolved,
## suppressed returning dormant, unrowed source,
## unrowed step trigger, invented ceiling,
## no-escalation collapsed flagged.
static func assess(peak_displayed_resolved_second_shares_escalation: bool, suppressed_returns_dormant_after_reload_no_dormancy_rowed: bool, escalated_unrowed_source: bool, stepped_unrowed_trigger: bool, ceiling_invented_contrary_to_rows: bool, no_escalation_collapsed_dormant: bool) -> Dictionary:
	var flags: Array = []
	if peak_displayed_resolved_second_shares_escalation:
		flags.append("a report list displaying a peak escalation for a report entry whose rowed escalation was resolved while a second case shares that escalation")
	if suppressed_returns_dormant_after_reload_no_dormancy_rowed:
		flags.append("a suppressed report escalation returning as dormant after save and load where no dormancy was rowed")
	if escalated_unrowed_source:
		flags.append("a case escalated from an unrowed source")
	if stepped_unrowed_trigger:
		flags.append("a case stepped by an unrowed trigger")
	if ceiling_invented_contrary_to_rows:
		flags.append("ceiling invented contrary to rows")
	if no_escalation_collapsed_dormant:
		flags.append("no-escalation collapsed into dormant")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 5, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
