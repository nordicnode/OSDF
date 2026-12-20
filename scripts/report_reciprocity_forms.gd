class_name ReportReciprocityForms
extends RefCounted
## Prompt 13.73 sole owner: report reciprocity forms.
## Host Prompt 13.72 cited, restated none; cites
## reward 89, sanction 88; exemption 87,
## authority 52; obligation 53, failure 47;
## absence 43, signalling 77, 70.85 reciprocity
## template, registers 140.70/444.67 by label;
## none restated. No live consumers rewired,
## no screen changed.
## Genuine evidence first: announcements.txt header :6
## UCR unit combat/hunting/sparring reports, :7 UCR_A
## associated to any active report and creates none,
## header BOX/P/R flags pause and recenter the game,
## :117 CANCEL_JOB A_D:D_D, :325 PETITION_IGNORED
## A_D:D_D (a visitor petition announcement exists; it
## is not a report reciprocity rule); interface.txt
## :1099 D_REPORTS KEY:r, :1113 D_PETITIONS,
## :2118/:2120 ANNOUNCE_ZOOM z/x announcement-log only;
## capture 17 flat listed rows, duplicates uncollapsed,
## Enter: View report; capture 16 announcement
## repeat-collapse x395/x20 (announcements surface
## only, exact count shown). Zero reciproc/counterpart/
## imbalan/mutual tokens in genuine announcements,
## interface and d_init text (grep verified, 0 hits
## in all three). No reciprocated subject, counterpart,
## reciprocal trigger, return kind, return amount or
## value, return timing, imbalance tolerance,
## reciprocity display rule or reciprocity recording
## rule is evidenced for reports, and no classic
## report reciprocity behaviour exists to copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-90-01-F19-13-73-reciprocity,
## VERIFY-170-01-F18-13-73-reciprocity, template 70.85.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-170-01-F18-13-73-reciprocity"
const SPEC_VERIFY := "VERIFY-90-01-F19-13-73-reciprocity"
const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "petition_ignored_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "reciprocated_subject_evidenced": false, "counterpart_evidenced": false, "reciprocal_trigger_evidenced": false, "return_kind_evidenced": false, "return_amount_or_value_evidenced": false, "return_timing_evidenced": false, "imbalance_tolerance_evidenced": false, "reciprocity_display_rule_evidenced": false, "reciprocity_recording_evidenced": false}
const SURFACES := ["announcement_and_report_lists", "combat_and_hunting_report_rows", "report_detail_and_zoom_views", "unread_and_read_states", "report_filtering_rows"]
const FORMS := ["reciprocated_subject", "counterpart", "reciprocal_trigger", "return_kind", "return_amount_or_value", "return_timing", "imbalance_tolerance", "reciprocity_display_rule", "reciprocity_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"announcement_and_report_lists": ["reciprocated_subject", "counterpart", "reciprocal_trigger", "return_kind", "return_amount_or_value", "return_timing", "imbalance_tolerance", "reciprocity_display_rule", "reciprocity_recording"],
	"combat_and_hunting_report_rows": ["reciprocated_subject", "counterpart", "reciprocal_trigger", "return_kind", "return_amount_or_value", "return_timing", "reciprocity_display_rule", "reciprocity_recording"],
	"report_detail_and_zoom_views": ["reciprocated_subject", "counterpart", "reciprocal_trigger", "return_amount_or_value", "return_timing", "imbalance_tolerance", "reciprocity_display_rule", "reciprocity_recording"],
	"unread_and_read_states": ["reciprocated_subject", "counterpart", "reciprocal_trigger", "return_kind", "return_amount_or_value", "return_timing", "imbalance_tolerance", "reciprocity_display_rule", "reciprocity_recording"],
	"report_filtering_rows": ["reciprocated_subject", "counterpart", "reciprocal_trigger", "return_kind", "return_amount_or_value", "return_timing", "imbalance_tolerance", "reciprocity_display_rule"],
}
const HAZARDS := {
	"settled_return_displayed_imbalanced_second_shares_return": "repaired interim",
	"refused_return_returns_no_reciprocity_after_reload_none_rowed": "repaired interim",
	"reciprocated_unrowed_counterpart": "repaired interim",
	"accepted_beyond_unrowed_trigger": "repaired interim",
	"return_amount_outcome_invented_contrary_to_rows": "repaired interim",
	"no_reciprocity_collapsed_unreciprocated": "repaired interim",
}
## One census row interim: surface x reciprocity form,
## full 70.85 tuple fields cited. Impossible print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"reciprocated_subject":
				behaviour = "the reciprocated subject, an individual report, a report category, an announcement entry, a read state, a detail view or no reciprocated subject at all exactly as rowed and never assumed, is printed interim citing reward (round 89) and sanction (round 88), unreciprocated distinct from offered, offered from accepted, accepted from reciprocated, reciprocated from imbalanced, imbalanced from deferred, deferred from refused, refused from waived, waived from no-reciprocity, reciprocated from unreciprocated, absence of a reciprocated subject, a counterpart, a reciprocal trigger, a return kind, a return amount or value, a return timing, an imbalance tolerance or a reciprocity display rule stated in words never left blank, a surface with no reciprocity at all printing its no-reciprocity row explicitly, a report list never displaying a settled return for a case whose rowed return was imbalanced while a second case silently shares that return"
			"counterpart":
				behaviour = "the counterpart, the counterpart report, paired announcement, category designation, filter state, detail designation or no counterpart as rowed and never assumed, is printed interim citing exemption (round 87) and authority (round 52), reciprocity only with the rowed counterpart, never by display accident, a case never reciprocated by an unrowed counterpart"
			"reciprocal_trigger":
				behaviour = "the reciprocal trigger exactly as rowed and never a blended or unnamed trigger is printed interim citing obligation (round 53) and failure (round 47), trigger stated before a case counts as offered or accepted, a case never accepted beyond unrowed trigger"
			"return_kind":
				behaviour = "the return kind exactly as rowed and never a blended or unnamed kind is printed interim citing reward (round 89) and authority (round 52), offered, accepted and reciprocated presentation only where rowed, imbalanced never presented as merely deferred"
			"return_amount_or_value":
				behaviour = "the return amount or value exactly as rowed is printed interim citing obligation (round 53) and failure (round 47), return amount outcomes never invented contrary to rows, reciprocated kept strictly apart from accepted, refused strictly apart from no-reciprocity"
			"return_timing":
				behaviour = "the return timing, what happens on deferral, and when a case counts as imbalanced rather than deferred, refused rather than waived, or reciprocated rather than merely accepted are printed interim citing obligation (round 53) and absence (round 43), whether the reciprocated case is restored, narrowed, released or left standing stated"
			"imbalance_tolerance":
				behaviour = "the imbalance tolerance exactly as rowed is printed interim citing failure (round 47) and absence (round 43), imbalance only past the rowed tolerance, whether waived and refused cases are held, re-examined, prioritised, divided, merged, released or left unreciprocated stated"
			"reciprocity_display_rule":
				behaviour = "the reciprocity display rule is printed interim citing signalling (round 77), whether unreciprocated, offered, accepted, reciprocated, imbalanced, deferred, refused, waived and no-reciprocity states are distinguishable, and whether counterpart, reciprocal trigger, return kind, return amount or value, return timing and imbalance tolerance are shown or hidden, stated, no-reciprocity never collapsed into unreciprocated"
			"reciprocity_recording":
				behaviour = "reciprocity recording is printed interim citing sanction (round 88), whether each offer, acceptance, return, imbalance, deferral, refusal and waiver event is recorded, where, and whether it survives save, load and transfer stated, no-reciprocity never carrying a reciprocated subject, counterpart, reciprocal trigger, return kind, return amount or value, return timing or imbalance tolerance"
	return {"ok": true, "classic": false, "reachable": reachable, "reciprocated_subject": "reciprocated subject interim (individual report/report category/announcement entry/read state/detail view/no reciprocated subject as rowed), no reciprocated subject stated in words where that is the ruling, unreciprocated distinct from offered, reciprocated from imbalanced, refused from no-reciprocity", "counterpart": "counterpart interim (counterpart report/paired announcement/category designation/filter state/detail designation/no counterpart as rowed), no counterpart stated in words where that is the ruling, case never reciprocated by an unrowed counterpart", "reciprocal_trigger": "reciprocal trigger interim exactly as rowed, no trigger stated in words where that is the ruling, case never accepted beyond unrowed trigger", "return_kind": "return kind interim exactly as rowed, no kind stated in words where that is the ruling, never a blended or unnamed kind, imbalanced distinct from deferred", "return_amount_or_value": "return amount or value interim exactly as rowed, no amount stated in words where that is the ruling, return amount outcomes never invented contrary to rows", "return_timing": "return timing interim, no timing stated in words where that is the ruling, imbalanced/deferred/refused/waived/reciprocated stated before counting", "imbalance_tolerance": "imbalance tolerance interim exactly as rowed, no tolerance stated in words where that is the ruling, imbalance only past the rowed tolerance", "reciprocity_display_rule": "reciprocity display rule interim, all nine variants distinguishable as rowed, shown or hidden stated, no-reciprocity never collapsed into unreciprocated", "reciprocity_recording": "reciprocity recording interim, no record stated in words where that is the ruling, no-reciprocity never carrying a reciprocated subject, counterpart, reciprocal trigger, return kind, return amount or value, return timing or imbalance tolerance", "persistence": "persistence across save, load and transfer interim, reciprocated subject, counterpart, reciprocal trigger, return kind, return amount or value, return timing, imbalance tolerance and reciprocity display state preserved or recomputation point printed, unreciprocated/reciprocated/imbalance rowed transitions, a reload neither returning a refused return as merely no-reciprocity where none was rowed nor displaying a settled return for an imbalanced case, a contradicted row reopens its Check", "unknown_reciprocity": "unknown reciprocity interim, unknown represented unknown, never shown as unreciprocated, offered, accepted, reciprocated, imbalanced, deferred, refused, waived or no-reciprocity, unrowed reciprocity gets no invented counterpart, trigger or amount ruling", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Reciprocity assessment interim: settled for
## imbalanced, refused returning no-reciprocity,
## unrowed counterpart, beyond unrowed trigger,
## invented return amount, no-reciprocity collapsed
## flagged.
static func assess(settled_return_displayed_imbalanced_second_shares_return: bool, refused_return_returns_no_reciprocity_after_reload_none_rowed: bool, reciprocated_unrowed_counterpart: bool, accepted_beyond_unrowed_trigger: bool, return_amount_outcome_invented_contrary_to_rows: bool, no_reciprocity_collapsed_unreciprocated: bool) -> Dictionary:
	var flags: Array = []
	if settled_return_displayed_imbalanced_second_shares_return:
		flags.append("a report list displaying a settled return for a case whose rowed return was imbalanced while a second case silently shares that return")
	if refused_return_returns_no_reciprocity_after_reload_none_rowed:
		flags.append("a refused report return returning as merely no-reciprocity after save and load where no no-reciprocity state was rowed")
	if reciprocated_unrowed_counterpart:
		flags.append("a case reciprocated by an unrowed counterpart")
	if accepted_beyond_unrowed_trigger:
		flags.append("a case accepted beyond unrowed trigger")
	if return_amount_outcome_invented_contrary_to_rows:
		flags.append("a return amount outcome invented contrary to rows")
	if no_reciprocity_collapsed_unreciprocated:
		flags.append("no-reciprocity collapsed into unreciprocated")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 6, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
