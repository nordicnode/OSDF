class_name ReportGranularityForms
extends RefCounted
## Prompt 13.46 sole owner: report granularity forms.
## Host Prompt 13.45 cited, restated none; cites topology
## 51, lifecycle 41, capacity 56, equivalence 49, cost 55,
## aggregation 46, absence 43, selection 50, dependency 60,
## reversibility 57, provenance 48, representation 59,
## identity 37/58, correspondence 62, custody 61, 70.58
## granularity template, registers 140.43/444.40 by label;
## none restated. No live consumers rewired, no screen changed.
## Genuine evidence first: announcements.txt header :6 UCR
## unit combat/hunting/sparring reports, :7 UCR_A associated
## to any active report and creates none, header BOX/P/R
## flags pause and recenter the game, :117 CANCEL_JOB
## A_D:D_D; interface.txt :1099 D_REPORTS, :2118/:2120
## ANNOUNCE_ZOOM z/x announcement-log only; capture 17 flat
## listed rows, duplicates uncollapsed, Enter: View report;
## capture 16 announcement repeat-collapse x395/x20
## (announcements surface only, exact count shown). Zero
## granular/quantisation/coarsen/threshold/quantum/
## resolution/aggregate/summary tokens in genuine
## announcements, interface and d_init text (grep verified;
## collapse hit is :94 CAVE_COLLAPSE announcement, promote
## hits are RECRUIT_PROMOTED announcement and hauling/
## buildjob/manager promote keybinds, none a report
## granularity rule). No granular subject, level, unit of
## account, quantisation, aggregation threshold, promotion/
## demotion, detail loss/invention, cross-scale consistency
## or recording rule is evidenced for reports, and no
## classic report granularity behaviour exists to copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-63-01-F19-13-46-granularity,
## VERIFY-143-01-F18-13-46-granularity, template 70.58.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-143-01-F18-13-46-granularity"
const SPEC_VERIFY := "VERIFY-63-01-F19-13-46-granularity"
const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "granular_subject_evidenced": false, "granularity_level_evidenced": false, "unit_of_account_evidenced": false, "quantisation_rounding_evidenced": false, "aggregation_threshold_evidenced": false, "promotion_demotion_evidenced": false, "detail_loss_evidenced": false, "detail_invention_evidenced": false, "cross_scale_consistency_evidenced": false, "granularity_recording_evidenced": false}
const SURFACES := ["announcement_and_report_lists", "combat_and_sparring_reports", "hunting_and_sparring_summaries", "report_filtering_and_scrolling", "historical_event_summaries", "report_export"]
const FORMS := ["granular_subject", "granularity_level", "unit_of_account", "quantisation_rounding_rule", "aggregation_threshold", "detail_promotion_demotion_trigger", "detail_loss_on_coarsening", "detail_invention_on_refinement", "cross_scale_consistency", "granularity_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"announcement_and_report_lists": ["granular_subject", "granularity_level", "unit_of_account", "quantisation_rounding_rule", "aggregation_threshold", "detail_promotion_demotion_trigger", "detail_loss_on_coarsening", "cross_scale_consistency", "granularity_recording"],
	"combat_and_sparring_reports": ["granular_subject", "granularity_level", "unit_of_account", "quantisation_rounding_rule", "aggregation_threshold", "detail_promotion_demotion_trigger", "detail_loss_on_coarsening", "detail_invention_on_refinement", "cross_scale_consistency", "granularity_recording"],
	"hunting_and_sparring_summaries": ["granular_subject", "granularity_level", "unit_of_account", "quantisation_rounding_rule", "aggregation_threshold", "detail_promotion_demotion_trigger", "detail_loss_on_coarsening", "detail_invention_on_refinement", "cross_scale_consistency", "granularity_recording"],
	"report_filtering_and_scrolling": ["granular_subject", "granularity_level", "unit_of_account", "quantisation_rounding_rule", "aggregation_threshold", "detail_promotion_demotion_trigger", "detail_loss_on_coarsening", "cross_scale_consistency", "granularity_recording"],
	"historical_event_summaries": ["granular_subject", "granularity_level", "unit_of_account", "quantisation_rounding_rule", "aggregation_threshold", "detail_promotion_demotion_trigger", "detail_loss_on_coarsening", "detail_invention_on_refinement", "cross_scale_consistency", "granularity_recording"],
	"report_export": ["granular_subject", "granularity_level", "unit_of_account", "quantisation_rounding_rule", "aggregation_threshold", "detail_loss_on_coarsening", "detail_invention_on_refinement", "cross_scale_consistency", "granularity_recording"],
}
const HAZARDS := {
	"collapsed_announcement_count_understates_distinct_events": "repaired interim",
	"page_boundary_splits_event_second_half_new_event": "repaired interim",
	"summary_line_invents_precision": "repaired interim",
	"refined_detail_contradicts_coarse_or_rerolled": "repaired interim",
	"promotion_demotion_unrowed_trigger": "repaired interim",
	"detail_lost_coarsening_promised_recoverable": "repaired interim",
}
## One census row interim: surface x granularity form,
## full 70.58 tuple fields cited. Impossible print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"granular_subject":
				behaviour = "the granular subject, a report, report entry, announcement, grouped event or historical summary line, is printed interim citing identity (rounds 37/58) and correspondence (round 62), fine distinct from coarse, mixed from promoted, demoted from lossy, quantised from rounded, truncated from rounded, no-granularity from coarse, absence of a finer or coarser level stated in words never left blank"
			"granularity_level":
				behaviour = "the granularity level, world/region/site/local/tile/sub-tile/part/whole as rowed, and whether modelled, counted and shown levels agree, is printed interim citing topology (round 51) and lifecycle (round 41), a subject never modelled, counted and shown at contradictory levels contrary to rows"
			"unit_of_account":
				behaviour = "the unit of account, one report, one entry, one line, one grouped event or one page as rowed, and the smallest modelled quantum, are printed interim citing capacity (round 56), which level is named and counted where granularity reaches the player stated"
			"quantisation_rounding_rule":
				behaviour = "floor, ceil, nearest or truncate, the smallest quantum, and where remainder goes, carried, discarded, display-only or held, never both kept and spent, are printed interim citing equivalence (round 49) and cost (round 55), quantisation or rounding never discarding or inventing remainder contrary to rows, coarse, rounded or truncated figures distinguishable from exact fine ones"
			"aggregation_threshold":
				behaviour = "where fine subjects collapse into one coarse record, many blows grouped under one combat report, announcements repeated as separate lines versus collapsed with a count, a historical summary compressing years of events into single lines, what splits them back, and whether crossing is hysteretic, are printed interim citing aggregation (round 46) and absence (round 43), a collapsed announcement count never understating how many distinct events occurred, a threshold never collapsing or splitting subjects the rows do not cover"
			"detail_promotion_demotion_trigger":
				behaviour = "promotion triggers, zoom, arrival, inspection, combat or embark, demotion triggers, distance, departure, abandonment or history compression, explicit, automatic or side-effect, detail returned or surrendered, and effects on counts, totals and membership, are printed interim citing selection (round 50) and dependency (round 60), promotion or demotion never on an unrowed trigger, demoted never presented as promoted"
			"detail_loss_on_coarsening":
				behaviour = "detail lost on coarsening and its recoverability are printed interim citing reversibility (round 57) and provenance (round 48), detail promised recoverable never lost on coarsening, lossy never presented as lossless, a report page boundary never splitting one event so its second half reads as a new event"
			"detail_invention_on_refinement":
				behaviour = "detail invented on refinement, whether seeded and stable or re-rolled, is printed interim citing representation (round 59) and identity (rounds 37/58), refined detail never contradicting the coarse record or re-rolled where rows promise stability, a summary line never inventing precision its coarse source never held"
			"cross_scale_consistency":
				behaviour = "whether fine and coarse views stay consistent, counts, totals and membership agreeing across scales, is printed interim citing correspondence (round 62) and custody (round 61), coarse never presented as fine, rounded or truncated as exact"
			"granularity_recording":
				behaviour = "granularity recording is printed interim citing provenance (round 48), whether each coarsen, refine, quantise, promote or demote event is recorded, where, announcement, log, legends, record or nowhere, and survival through save, load and subject destruction stated, no-granularity never carrying a level, unit, quantum, threshold, trigger, loss or invention ruling"
	return {"ok": true, "classic": false, "reachable": reachable, "granular_subject": "granular subject interim (report/entry/announcement/grouped event/historical summary line), no subject stated in words where that is the ruling, fine distinct from coarse, mixed from promoted, demoted from lossy", "granularity_level": "granularity level interim (world/region/site/local/tile/sub-tile/part/whole as rowed), no level stated in words where that is the ruling, modelled/counted/shown agreement stated", "unit_of_account": "unit of account interim (one report/entry/line/grouped event/page as rowed), no unit stated in words where that is the ruling, smallest quantum stated", "quantisation_rounding_rule": "quantisation/rounding rule interim (floor/ceil/nearest/truncate, remainder carried/discarded/display-only/held), no rule stated in words where that is the ruling, quantised distinct from rounded, truncated from rounded", "aggregation_threshold": "aggregation threshold interim, no threshold stated in words where that is the ruling, split-back and hysteresis stated", "detail_promotion_demotion_trigger": "detail promotion/demotion trigger interim, no trigger stated in words where that is the ruling, demoted never presented as promoted", "detail_loss_on_coarsening": "detail loss on coarsening interim, no loss stated in words where that is the ruling, recoverability stated, lossy distinct from lossless", "detail_invention_on_refinement": "detail invention on refinement interim, no invention stated in words where that is the ruling, seeded/stable distinct from re-rolled", "cross_scale_consistency": "cross-scale consistency interim, no consistency stated in words where that is the ruling, coarse never presented as fine", "granularity_recording": "granularity recording interim, no record stated in words where that is the ruling, no-granularity never carrying a level, unit, quantum, threshold, trigger, loss or invention ruling", "persistence": "persistence across save, load, transform and transfer interim, subject, level, unit, quantum, threshold, trigger, loss/invention, consistency and record preserved or recomputation point printed, coarsen, refine, quantise, promote and demote rowed change events with named triggers, crossing each aggregation threshold both ways rowed", "unknown_granularity": "unknown granularity interim, unknown represented unknown, never shown as fine, exact or lossless, unrowed granularity gets no invented level, quantum or threshold ruling", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Granularity assessment interim: collapsed announcement
## count understating distinct events, page boundary
## splitting one event, summary line inventing precision,
## refined detail contradicting coarse or re-rolled,
## promotion/demotion on an unrowed trigger, detail lost
## on coarsening promised recoverable flagged.
static func assess(collapsed_announcement_count_understates_distinct_events: bool, page_boundary_splits_event_second_half_new_event: bool, summary_line_invents_precision: bool, refined_detail_contradicts_coarse_or_rerolled: bool, promotion_demotion_unrowed_trigger: bool, detail_lost_coarsening_promised_recoverable: bool) -> Dictionary:
	var flags: Array = []
	if collapsed_announcement_count_understates_distinct_events:
		flags.append("collapsed announcement count understating how many distinct events occurred")
	if page_boundary_splits_event_second_half_new_event:
		flags.append("report page boundary splitting one event so its second half reads as a new event")
	if summary_line_invents_precision:
		flags.append("summary line inventing precision its coarse source never held")
	if refined_detail_contradicts_coarse_or_rerolled:
		flags.append("refined detail contradicting the coarse record or re-rolled where rows promise stability")
	if promotion_demotion_unrowed_trigger:
		flags.append("promotion or demotion on an unrowed trigger")
	if detail_lost_coarsening_promised_recoverable:
		flags.append("detail lost on coarsening that rows promise recoverable")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 5, "unevidenced": 10, "label": LABEL, "verify": VERIFY}
