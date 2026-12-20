class_name ReportScopeForms
extends RefCounted
## Prompt 13.59 sole owner: report scope forms.
## Host Prompt 13.58 cited, restated none; cites
## classification 75, boundary 45 (type, edge),
## partitioning 72, selection 50 (division,
## choice), granularity 63, measurement 36 (scope
## resolution, threshold basis), failure 47,
## absence 43 (nested/no-scope handling),
## correspondence 62 (scope mapping), 70.71 scope
## template, registers 140.56/444.53 by label;
## none restated. No live consumers rewired, no
## screen changed.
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
## Zero scoped/scope_source/scope_kind/inclusion/
## exclusion/nested_scope/scope_change/unscoped
## tokens and zero scope/nested tokens in genuine
## announcements, interface and d_init text (grep
## verified, 0 hits in all three).
## No scoped subject, scope source, scope kind,
## inclusion rule, exclusion rule, scope-change
## trigger, nested-scope handling, scope display
## rule or scope recording rule is evidenced for
## reports, and no classic report scope behaviour
## exists to copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-76-01-F19-13-59-scope,
## VERIFY-156-01-F18-13-59-scope, template 70.71.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-156-01-F18-13-59-scope"
const SPEC_VERIFY := "VERIFY-76-01-F19-13-59-scope"

const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "scoped_subject_evidenced": false, "scope_source_evidenced": false, "scope_kind_evidenced": false, "inclusion_rule_evidenced": false, "exclusion_rule_evidenced": false, "scope_change_trigger_evidenced": false, "nested_scope_handling_evidenced": false, "scope_display_rule_evidenced": false, "scope_recording_evidenced": false}
const SURFACES := ["announcement_list", "combat_report_list", "report_filter_results", "individual_report_text", "historical_report_entry"]
const FORMS := ["scoped_subject", "scope_source", "scope_kind", "inclusion_rule", "exclusion_rule", "scope_change_trigger", "nested_scope_handling", "scope_display_rule", "scope_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"announcement_list": ["scoped_subject", "scope_source", "scope_kind", "inclusion_rule", "exclusion_rule", "scope_change_trigger", "nested_scope_handling", "scope_display_rule", "scope_recording"],
	"combat_report_list": ["scoped_subject", "scope_source", "scope_kind", "inclusion_rule", "exclusion_rule", "scope_change_trigger", "nested_scope_handling", "scope_display_rule", "scope_recording"],
	"report_filter_results": ["scoped_subject", "scope_source", "scope_kind", "inclusion_rule", "exclusion_rule", "nested_scope_handling", "scope_display_rule", "scope_recording"],
	"individual_report_text": ["scoped_subject", "scope_source", "scope_kind", "inclusion_rule", "exclusion_rule", "nested_scope_handling", "scope_display_rule", "scope_recording"],
	"historical_report_entry": ["scoped_subject", "scope_source", "scope_kind", "inclusion_rule", "exclusion_rule", "scope_change_trigger", "scope_display_rule", "scope_recording"],
}
const HAZARDS := {
	"displayed_included_scope_excluded_other_shares": "repaired interim",
	"scope_changed_reverts_earlier_after_reload": "repaired interim",
	"scope_taken_unrowed_source": "repaired interim",
	"scope_changed_without_rowed_trigger": "repaired interim",
	"excluded_invented_contrary_to_rows": "repaired interim",
	"no_scope_collapsed_unscoped": "repaired interim",
}
## One census row interim: surface x scope form,
## full 70.71 tuple fields cited. Impossible print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"scoped_subject":
				behaviour = "the scoped subject, an individual announcement, a combat report entry, a filter result, a report text entry, a standing historical entry or no scoped subject at all exactly as rowed and never assumed, is printed interim citing classification (round 75) and boundary (round 45), unscoped distinct from global, global from local, local from conditional, conditional from included, included from excluded, excluded from nested, nested from ambiguous, ambiguous from no-scope, nested from unscoped, absence of a scoped subject, a scope source, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope rule stated in words never left blank, a surface with no scope printing its no-scope row explicitly, a report never displayed as included in a filtered list while its rowed scope excluded it while a second report silently shares that inclusion"
			"scope_source":
				behaviour = "the scope source, a report category, a filter setting, an event source, a historical record or no source as rowed, is printed interim citing correspondence (round 62), no scope taken from an unrowed source"
			"scope_kind":
				behaviour = "the scope kind, global, local, conditional, excluded or none as rowed and never a blended or unnamed kind, is printed interim citing granularity (round 63) and measurement (round 36), global or local presentation only where rowed at its rowed scope resolution, conditional never presented as global, excluded never invented contrary to rows and an excluded subject never displayed as included"
			"inclusion_rule":
				behaviour = "the inclusion rule deciding each scope before it counts as global, local, conditional, included or excluded is printed interim citing partitioning (round 72) and selection (round 50), scoping only on the rowed scope rule, never by display accident or an unrowed source, and whether scope source, scope kind, inclusion rule, exclusion rule and scope-change trigger are shown or hidden stated"
			"exclusion_rule":
				behaviour = "the exclusion rule, what is kept, what is discarded and the point past which a further scope counts as nested rather than merely unscoped are printed interim citing partitioning (round 72) and selection (round 50), excluded kept strictly apart from included and never invented contrary to rows"
			"scope_change_trigger":
				behaviour = "the scope-change trigger, what is kept, what is discarded and the point past which a further scope counts as nested rather than merely unscoped are printed interim citing failure (round 47) and absence (round 43), with no invented classic trigger, never changed without its rowed trigger, a scope-changed report never reverting to its earlier scope after save and load where the rowed trigger had already fired"
			"nested_scope_handling":
				behaviour = "the nested-scope handling, whether nested scopes are held, returned, prioritised, merged, released or left unscoped, is printed interim citing failure (round 47) and absence (round 43), nested kept strictly apart from unscoped and conditional strictly apart from global, nested never presented as unscoped"
			"scope_display_rule":
				behaviour = "the scope display rule is printed interim citing classification (round 75), whether unscoped, global, local, conditional, included, excluded, nested, ambiguous and no-scope states are distinguishable stated, no-scope never collapsed into unscoped"
			"scope_recording":
				behaviour = "scope recording is printed interim citing correspondence (round 62), whether each scope, include, exclude, nest and scope-change event is recorded, where, and whether it survives save, load and destruction stated, no-scope never carrying a scoped subject, scope source, inclusion rule, exclusion rule, scope-change trigger or nested-scope handling"
	return {"ok": true, "classic": false, "reachable": reachable, "scoped_subject": "scoped subject interim (individual announcement/combat report entry/filter result/report text entry/standing historical entry/no scoped subject as rowed), no scoped subject stated in words where that is the ruling, unscoped distinct from global, ambiguous from no-scope, nested from unscoped", "scope_source": "scope source interim (report category/filter setting/event source/historical record/no source as rowed), no source stated in words where that is the ruling, scope never taken from an unrowed source", "scope_kind": "scope kind interim (global/local/conditional/excluded/none as rowed), none stated in words where that is the ruling, never a blended or unnamed kind, conditional never presented as global, excluded never invented contrary to rows", "inclusion_rule": "inclusion rule interim, no inclusion rule stated in words where that is the ruling, shown or hidden stated, scoping only on the rowed rule", "exclusion_rule": "exclusion rule interim, no exclusion rule stated in words where that is the ruling, excluded distinct from included, never invented contrary to rows", "scope_change_trigger": "scope-change trigger interim, no invented classic trigger, never changed without its rowed trigger", "nested_scope_handling": "nested-scope handling interim, nested scopes held/returned/prioritised/merged/released/left unscoped as rowed, nested distinct from unscoped", "scope_display_rule": "scope display rule interim, all nine variants distinguishable as rowed, no-scope never collapsed into unscoped", "scope_recording": "scope recording interim, no record stated in words where that is the ruling, no-scope never carrying a scoped subject, scope source, inclusion rule, exclusion rule, scope-change trigger or nested-scope handling", "persistence": "persistence across save, load, transform and transfer interim, scoped subject, scope source, scope kind, inclusion rule, exclusion rule, scope-change trigger, nested-scope handling and scope display state preserved or recomputation point printed, scope/include/exclude/nest/scope-change rowed transitions, a reload neither reverting a scope-changed report to its earlier scope nor displaying an excluded report as included, a contradicted row reopens its Check", "unknown_scope": "unknown scope interim, unknown represented unknown, never shown as unscoped, global, local, conditional, included, excluded, nested, ambiguous or no-scope, unrowed scope gets no invented scope source, inclusion rule or scope-change ruling", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Scope assessment interim: displayed included while
## excluded, scope-changed reverting after reload,
## scope from unrowed source, changed without
## trigger, excluded invented, no-scope collapsed
## into unscoped flagged.
static func assess(displayed_included_scope_excluded_other_shares: bool, scope_changed_reverts_earlier_after_reload: bool, scope_taken_unrowed_source: bool, scope_changed_without_rowed_trigger: bool, excluded_invented_contrary_to_rows: bool, no_scope_collapsed_unscoped: bool) -> Dictionary:
	var flags: Array = []
	if displayed_included_scope_excluded_other_shares:
		flags.append("a report displayed as included in a filtered list while its rowed scope excluded it while a second report silently shares that inclusion")
	if scope_changed_reverts_earlier_after_reload:
		flags.append("a scope-changed report reverting to its earlier scope after save and load where the rowed trigger had already fired")
	if scope_taken_unrowed_source:
		flags.append("a scope taken from an unrowed source")
	if scope_changed_without_rowed_trigger:
		flags.append("a report scope changed without its rowed trigger")
	if excluded_invented_contrary_to_rows:
		flags.append("excluded invented contrary to rows")
	if no_scope_collapsed_unscoped:
		flags.append("no-scope collapsed into unscoped")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 5, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
