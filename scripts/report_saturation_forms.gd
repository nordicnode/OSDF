class_name ReportSaturationForms
extends RefCounted
## Prompt 13.64 sole owner: report saturation forms.
## Host Prompt 13.63 cited, restated none; cites
## escalation 80, capacity 56; feedback 65,
## boundary 45; allocation 70, aggregation 71;
## failure 47, absence 43; signalling 77,
## 70.76 saturation template, registers
## 140.61/444.58 by label; none restated.
## No live consumers rewired, no screen changed.
## Genuine evidence first: announcements.txt header :6
## UCR unit combat/hunting/sparring reports, :7 UCR_A
## associated to any active report and creates none,
## header BOX/P/R flags pause and recenter the game,
## :117 CANCEL_JOB A_D:D_D; interface.txt :1099
## D_REPORTS KEY:r, :2118/:2120 ANNOUNCE_ZOOM z/x
## announcement-log only; capture 17 flat listed rows,
## duplicates uncollapsed, Enter: View report; capture
## 16 announcement repeat-collapse x395/x20
## (announcements surface only, exact count shown).
## Zero saturat/diminish/marginal/overflow/onset/
## reliev tokens in genuine announcements, interface
## and d_init text (grep verified; cap hits are only
## captives/capital binds, container-distance cap and
## tree-cap glyphs, none a report saturation rule).
## No saturated subject, saturation source, saturation
## kind, onset threshold, marginal-effect rule, hard
## cap, overflow handling, relief trigger, saturation
## display rule or saturation recording rule is
## evidenced for reports, and no classic report
## saturation behaviour exists to copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-81-01-F19-13-64-saturation,
## VERIFY-161-01-F18-13-64-saturation, template 70.76.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-161-01-F18-13-64-saturation"
const SPEC_VERIFY := "VERIFY-81-01-F19-13-64-saturation"

const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "saturated_subject_evidenced": false, "saturation_source_evidenced": false, "saturation_kind_evidenced": false, "onset_threshold_evidenced": false, "marginal_effect_rule_evidenced": false, "hard_cap_evidenced": false, "overflow_handling_evidenced": false, "relief_trigger_evidenced": false, "saturation_display_rule_evidenced": false, "saturation_recording_evidenced": false}
const SURFACES := ["announcement_and_report_entries", "combat_and_hunting_reports", "report_filters_and_categories", "unread_report_totals", "exported_report_entries"]
const FORMS := ["saturated_subject", "saturation_source", "saturation_kind", "onset_threshold", "marginal_effect_rule", "hard_cap", "overflow_handling", "relief_trigger", "saturation_display_rule", "saturation_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"announcement_and_report_entries": ["saturated_subject", "saturation_source", "saturation_kind", "onset_threshold", "marginal_effect_rule", "hard_cap", "overflow_handling", "relief_trigger", "saturation_display_rule", "saturation_recording"],
	"combat_and_hunting_reports": ["saturated_subject", "saturation_source", "saturation_kind", "onset_threshold", "marginal_effect_rule", "hard_cap", "overflow_handling", "relief_trigger", "saturation_display_rule", "saturation_recording"],
	"report_filters_and_categories": ["saturated_subject", "saturation_source", "saturation_kind", "onset_threshold", "marginal_effect_rule", "hard_cap", "relief_trigger", "saturation_display_rule", "saturation_recording"],
	"unread_report_totals": ["saturated_subject", "saturation_source", "saturation_kind", "onset_threshold", "marginal_effect_rule", "hard_cap", "overflow_handling", "saturation_display_rule", "saturation_recording"],
	"exported_report_entries": ["saturated_subject", "saturation_source", "saturation_kind", "onset_threshold", "hard_cap", "overflow_handling", "relief_trigger", "saturation_display_rule", "saturation_recording"],
}
const HAZARDS := {
	"saturated_displayed_relieved_second_shares_saturation": "repaired interim",
	"overflow_returns_diminishing_after_reload_no_diminishing_rowed": "repaired interim",
	"saturated_unrowed_source": "repaired interim",
	"capped_unrowed_onset": "repaired interim",
	"marginal_effect_invented_contrary_to_rows": "repaired interim",
	"no_saturation_collapsed_unsaturated": "repaired interim",
}
## One census row interim: surface x saturation form,
## full 70.76 tuple fields cited. Impossible print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"saturated_subject":
				behaviour = "the saturated subject, a report entry, an announcement, a report category, an unread total, an export record or no saturated subject at all exactly as rowed and never assumed, is printed interim citing escalation (round 80) and capacity (round 56), unsaturated distinct from approaching, approaching from onset, onset from diminishing, diminishing from saturated, saturated from overflow, overflow from relieving, relieving from relieved, relieved from no-saturation, onset from unsaturated, absence of a saturated subject, a saturation source, a saturation kind, an onset threshold, a marginal-effect rule, a hard cap, overflow handling, a relief trigger or a saturation display rule stated in words never left blank, a surface with no saturation at all printing its no-saturation row explicitly, a report list never displaying saturated saturation for a case whose rowed saturation was relieved while a second case silently shares that saturation"
			"saturation_source":
				behaviour = "the saturation source, report category, announcement setting, filter state, an export designation or no saturation source as rowed and never assumed, is printed interim citing feedback (round 65) and boundary (round 45), saturating only on the rowed rule, never by display accident or an unrowed source, a case never saturated from an unrowed source"
			"saturation_kind":
				behaviour = "the saturation kind exactly as rowed and never a blended or unnamed kind is printed interim citing capacity (round 56), saturated or overflow presentation only where rowed, at its rowed kind and with its rowed marginal-effect outcome, relieved never presented as saturated"
			"onset_threshold":
				behaviour = "the onset threshold exactly as rowed and never a blended or unnamed threshold is printed interim citing boundary (round 45) and feedback (round 65), with no invented classic threshold, onset crossing stated with its marginal effect, approaching kept strictly apart from unsaturated and from onset, a case never capped by an unrowed onset"
			"marginal_effect_rule":
				behaviour = "the marginal-effect rule exactly as rowed and never a blended or unnamed rule is printed interim citing allocation (round 70) and aggregation (round 71), what marginal effect is kept, reduced or withdrawn past onset stated, full marginal effect never kept past onset contrary to rows, diminishing kept strictly apart from onset and from saturated, marginal effect never invented contrary to rows"
			"hard_cap":
				behaviour = "the hard cap deciding each case before it counts as approaching, onset, diminishing, saturated, overflow, relieving or relieved is printed interim citing capacity (round 56) and failure (round 47), cap never invented contrary to rows, whether further load is held, diminished, prioritised, merged, released or left unsaturated stated, saturated kept strictly apart from diminishing and overflow strictly apart from saturated"
			"overflow_handling":
				behaviour = "overflow handling beyond the hard cap is printed interim citing failure (round 47) and absence (round 43), overflow never presented as merely diminishing, an overflow saturation never returning as diminishing after save and load where no diminishing was rowed"
			"relief_trigger":
				behaviour = "the relief trigger, what marginal effect is restored, and when a case counts as relieved rather than relieving are printed interim citing feedback (round 65) and absence (round 43), with no invented trigger, relieved never presented as unsaturated"
			"saturation_display_rule":
				behaviour = "the saturation display rule is printed interim citing signalling (round 77), whether unsaturated, approaching, onset, diminishing, saturated, overflow, relieving, relieved and no-saturation states are distinguishable, and whether saturation source, saturation kind, onset threshold, marginal-effect rule and hard cap are shown or hidden, stated, no-saturation never collapsed into unsaturated"
			"saturation_recording":
				behaviour = "saturation recording is printed interim citing aggregation (round 71), whether each onset, diminishing, cap, overflow and relief event is recorded, where, and whether it survives save, load and destruction stated, no-saturation never carrying a saturated subject, saturation source, saturation kind, onset threshold, marginal-effect rule, hard cap, overflow handling or relief trigger"
	return {"ok": true, "classic": false, "reachable": reachable, "saturated_subject": "saturated subject interim (report entry/announcement/report category/unread total/export record/no saturated subject as rowed), no saturated subject stated in words where that is the ruling, unsaturated distinct from approaching, relieved from no-saturation, onset from unsaturated", "saturation_source": "saturation source interim (report category/announcement setting/filter state/export designation/no saturation source as rowed), no saturation source stated in words where that is the ruling, case never saturated from an unrowed source", "saturation_kind": "saturation kind interim exactly as rowed, no saturation kind stated in words where that is the ruling, never a blended or unnamed kind, relieved distinct from saturated", "onset_threshold": "onset threshold interim exactly as rowed, no threshold stated in words where that is the ruling, no invented classic threshold, approaching distinct from unsaturated, case never capped by an unrowed onset", "marginal_effect_rule": "marginal-effect rule interim exactly as rowed, no rule stated in words where that is the ruling, kept/reduced/withdrawn stated, diminishing distinct from saturated, marginal effect never invented contrary to rows", "hard_cap": "hard cap interim, no cap stated in words where that is the ruling, cap never invented contrary to rows, further load held/diminished/prioritised/merged/released/left unsaturated as rowed", "overflow_handling": "overflow handling interim, no overflow handling stated in words where that is the ruling, overflow distinct from saturated and from diminishing", "relief_trigger": "relief trigger interim, what marginal effect is restored stated, relieved distinct from relieving and from unsaturated", "saturation_display_rule": "saturation display rule interim, all nine variants distinguishable as rowed, shown or hidden stated, no-saturation never collapsed into unsaturated", "saturation_recording": "saturation recording interim, no record stated in words where that is the ruling, no-saturation never carrying a saturated subject, saturation source, saturation kind, onset threshold, marginal-effect rule, hard cap, overflow handling or relief trigger", "persistence": "persistence across save, load, transform and transfer interim, saturated subject, saturation source, saturation kind, onset threshold, marginal-effect rule, hard cap, overflow handling, relief trigger and saturation display state preserved or recomputation point printed, load/onset/cap/relief rowed transitions, a reload neither returning an overflow saturation as diminishing where no diminishing was rowed nor displaying saturated saturation for a relieved case, a contradicted row reopens its Check", "unknown_saturation": "unknown saturation interim, unknown represented unknown, never shown as unsaturated, approaching, onset, diminishing, saturated, overflow, relieving, relieved or no-saturation, unrowed saturation gets no invented source, onset or cap ruling", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Saturation assessment interim: saturated for
## relieved, overflow returning diminishing, unrowed
## source, unrowed onset cap, invented marginal
## effect, no-saturation collapsed flagged.
static func assess(saturated_displayed_relieved_second_shares_saturation: bool, overflow_returns_diminishing_after_reload_no_diminishing_rowed: bool, saturated_unrowed_source: bool, capped_unrowed_onset: bool, marginal_effect_invented_contrary_to_rows: bool, no_saturation_collapsed_unsaturated: bool) -> Dictionary:
	var flags: Array = []
	if saturated_displayed_relieved_second_shares_saturation:
		flags.append("a report list displaying saturated saturation for a case whose rowed saturation was relieved while a second case silently shares that saturation")
	if overflow_returns_diminishing_after_reload_no_diminishing_rowed:
		flags.append("an overflow report saturation returning as merely diminishing after save and load where no diminishing was rowed")
	if saturated_unrowed_source:
		flags.append("a case saturated from an unrowed source")
	if capped_unrowed_onset:
		flags.append("a case capped by an unrowed onset")
	if marginal_effect_invented_contrary_to_rows:
		flags.append("marginal effect invented contrary to rows")
	if no_saturation_collapsed_unsaturated:
		flags.append("no-saturation collapsed into unsaturated")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 5, "unevidenced": 10, "label": LABEL, "verify": VERIFY}
