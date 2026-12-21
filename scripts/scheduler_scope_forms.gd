class_name SchedulerScopeForms
extends RefCounted
## Prompt 14.82 sole owner: interim
## scheduler scope forms, scoped
## subject and scope source,
## inclusion, exclusion,
## scope-change trigger,
## nested-scope handling and
## display. Cites host 14.81,
## neighbours 14.46/14.47, template
## 70.71, registers 140.56/444.53
## by label; none restated. No live
## consumers rewired, no screen
## changed, so no visual debt.
## Genuine evidence first: shipped
## interface pins D_JOBLIST,
## D_STOCKPILES, D_BURROWS,
## BUILDJOB_NOW, MANAGER_NEW_ORDER
## and MANAGER_CONDITIONS, so job,
## burrow and order surfaces are
## evidenced in outline;
## announcements pin CANCEL_JOB,
## CONSTRUCTION_SUSPENDED and
## QUOTA_FILLED A_D:D_D.
## Research R1 pins the job auction
## checked every 100 ticks staggered
## with heap cap 2000 and highest
## value winning, designation
## priority 1-7 strict, burrow as a
## hard eligibility gate; R11 pins
## manager quantity 0 perpetual
## with no 30-job cap.
## Zero scope, applicability or
## nested vocabulary in genuine
## interface, d_init, init and
## announcements text (grep
## verified 2026-12-20).
## No classic scheduler scope
## source, kind, inclusion rule,
## exclusion rule, scope-change
## trigger, nested handling,
## display rule or recording
## evidenced, and no invented
## classic behaviour.
## Interim rows candidate,
## project-chosen, non-classic,
## PARTIAL naming
## VERIFY-255-01-F18-14-82-scope,
## spec VERIFY-76-01-F20-14-82-scope,
## deadline before consumers rely
## on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-255-01-F18-14-82-scope"
const SPEC_VERIFY := "VERIFY-76-01-F20-14-82-scope"
const GENUINE := {"joblist_bind_evidenced": true, "stockpiles_bind_evidenced": true, "burrows_bind_evidenced": true, "buildjob_now_bind_evidenced": true, "manager_binds_evidenced": true, "cancel_suspended_quota_announcements_evidenced": true, "auction_heap_cap_evidenced": true, "designation_priority_strict_evidenced": true, "scope_source_evidenced": false, "scope_kind_evidenced": false, "inclusion_rule_evidenced": false, "exclusion_rule_evidenced": false, "scope_change_trigger_evidenced": false, "nested_handling_evidenced": false, "display_rule_evidenced": false, "scope_recording_evidenced": false}
const SURFACES := ["job_schedule_list", "workshop_order_queue", "manager_order_list", "timed_event_entry", "recurring_order_entry"]
const SCOPE_FORMS := ["scoped_subject", "scope_source", "scope_kind", "inclusion_rule", "exclusion_rule", "scope_change_trigger", "nested_scope_handling", "scope_display_rule", "scope_recording"]
const FORMS := ["scope_census", "scope_tuple", "assign_kind_source", "change_nest_boundary", "hazard_labelling", "scope_surface"]
const VARIANTS := ["unscoped", "global", "local", "conditional", "included", "excluded", "nested", "ambiguous", "no_scope"]
const KINDS := ["global", "local", "conditional", "excluded", "none"]
static func reachable(surface: String, scope_form: String) -> bool:
	if not SURFACES.has(surface) or not SCOPE_FORMS.has(scope_form):
		return false
	if surface == "timed_event_entry" and scope_form == "nested_scope_handling":
		return false
	if surface == "recurring_order_entry" and scope_form == "scope_change_trigger":
		return false
	return true
const HAZARDS := {
	"conditional_displayed_global_second_inherits": "repaired interim",
	"scope_changed_reverts_earlier_after_reload": "repaired interim",
	"scope_taken_from_unrowed_source": "repaired interim",
	"scope_changed_without_rowed_trigger": "repaired interim",
	"excluded_invented_contrary_to_rows": "repaired interim",
	"nested_presented_as_unscoped": "repaired interim",
	"no_scope_collapsed_into_unscoped": "repaired interim",
}
## Interim assignment: a scope
## attaches only on the rowed
## source and inclusion rule, in
## the rowed kind; unrowed source
## or rule refused with nothing
## scoped, kind none prints its
## no-scope row, never unscoped,
## excluded only where rowed,
## conditional never global.
static func assign(kind: String, source_rowed: bool, rule_rowed: bool) -> String:
	if not KINDS.has(kind):
		return "assign_refused_unrowed_kind_nothing_scoped_stated"
	if not source_rowed:
		return "assign_refused_no_rowed_scope_source_nothing_scoped_stated"
	if not rule_rowed:
		return "assign_refused_no_rowed_inclusion_rule_nothing_scoped_stated"
	if kind == "none":
		return "no_scope_kind_none_stated_never_unscoped"
	if kind == "excluded":
		return "excluded_kind_excluded_stated_never_included"
	return "included_kind_" + kind + "_stated_never_unscoped"
## Interim scope change: a scope
## changes only on the rowed
## trigger; a changed scope is
## never shown as its earlier kind,
## and a fired trigger never
## reverts on reload.
static func change_scope(kind: String, trigger_rowed: bool) -> String:
	if not KINDS.has(kind):
		return "refused"
	if not trigger_rowed:
		return "change_refused_no_rowed_trigger_scope_unchanged_stated_never_changed_silently"
	if kind == "none":
		return "no_scope_nothing_to_change_stated_never_unscoped"
	return "scope_changed_kind_" + kind + "_stated_never_earlier_kind"
## Interim nesting: a subject in
## more than one scope level is
## nested, never unscoped, and is
## held, returned, prioritised,
## merged, released or left
## unscoped exactly as rowed; one
## level does not nest, and an
## unresolved nest is ambiguous,
## never silently global.
static func nest(levels: int, handling_rowed: bool) -> String:
	if levels < 0:
		return "refused"
	if levels <= 1:
		return "no_nest_levels_" + str(levels) + "_stated_never_nested"
	if not handling_rowed:
		return "ambiguous_nested_levels_" + str(levels) + "_held_no_rowed_handling_stated_never_unscoped_never_global"
	return "nested_levels_" + str(levels) + "_handled_rowed_handling_stated_never_unscoped"
## Interim boundary rows: absence
## of a subject, a source, an
## inclusion rule, an exclusion
## rule, a scope-change trigger or
## a nested rule is stated in
## words, never blank, and a
## surface with no scope prints its
## no-scope row.
static func boundary(event: String) -> String:
	match event:
		"no_subject":
			return "no_scoped_subject_absence_stated_never_blank"
		"no_source":
			return "no_scope_source_absence_stated_nothing_scoped"
		"no_inclusion_rule":
			return "no_inclusion_rule_absence_stated_nothing_scoped"
		"no_exclusion_rule":
			return "no_exclusion_rule_absence_stated_nothing_excluded"
		"no_scope_change_trigger":
			return "no_scope_change_trigger_absence_stated_scope_unchanged"
		"no_nested_handling":
			return "no_nested_handling_absence_stated_nested_held_ambiguous"
		"no_scope":
			return "no_scope_kind_none_stated_never_unscoped"
	return "refused"
static func variant_state(variant: String) -> String:
	match variant:
		"unscoped":
			return "unscoped_stated_never_global"
		"global":
			return "global_stated_never_local"
		"local":
			return "local_stated_never_conditional"
		"conditional":
			return "conditional_stated_never_included"
		"included":
			return "included_stated_never_excluded"
		"excluded":
			return "excluded_stated_never_nested"
		"nested":
			return "nested_stated_never_ambiguous"
		"ambiguous":
			return "ambiguous_stated_never_no_scope"
		"no_scope":
			return "no_scope_stated_never_unscoped"
	return "refused"
static func state_after_reload(surface: String) -> String:
	if SURFACES.has(surface):
		return surface
	return "refused"
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var behaviour := ""
	match form:
		"scope_census":
			behaviour = "every surface job schedule list workshop order queue manager order list timed event entry and recurring order entry crossed with every scope form in the 70.71 tuple interim, forty-five combinations forty-three reachable two impossible printed impossible, timed event entries print no nested-scope handling of their own and recurring order entries print no scope-change trigger, unscoped global local conditional included excluded nested ambiguous and no-scope variants kept distinct, no row inherits another fields and absence of a scoped subject a scope source an inclusion rule an exclusion rule a scope-change trigger or a nested rule is stated never blank, a surface with no scope prints its no-scope row explicitly"
		"scope_tuple":
			behaviour = "the full 70.71 scope tuple prints per row interim citing the template and restating none, scoped subject scope source scope kind global local conditional excluded or none inclusion rule exclusion rule scope-change trigger nested-scope handling scope display rule and scope recording, scoped subjects an individual scheduled entry a workshop order a manager order a timed event entry or a standing recurring entry and scope sources a schedule definition an order definition a timing rule or a recurrence setting exactly as rowed, neighbours classification boundary partitioning selection granularity measurement failure absence and correspondence cited by label, absent fields stated in words, unscoped distinct from global global from local local from conditional conditional from included included from excluded excluded from nested nested from ambiguous ambiguous from no-scope nested from unscoped"
		"assign_kind_source":
			behaviour = "assignment rows state interim what subject is scoped from which scope source and what inclusion and exclusion rules decide the scope before it counts as global local conditional included or excluded, scoping only on the rowed rule never by display accident or an unrowed source, global or local presentation only where rowed at its rowed scope resolution with its rowed nested outcome, excluded only where rowed never invented, conditional never presented as global, genuine job-list stockpile burrow do-it-now and manager binds and the heap-capped auction with strict designation priority printed with these rows"
		"change_nest_boundary":
			behaviour = "scope-change and nesting rows state interim the inclusion rule the exclusion rule the scope-change trigger what is kept what is discarded and the point past which a further scope counts as nested rather than merely unscoped with no invented classic trigger, nested scopes are held returned prioritised merged released or left unscoped exactly as stated keeping nested strictly apart from unscoped and conditional strictly apart from global, an unresolved nest is ambiguous never silently global, boundary rows state no subject no source no inclusion rule no exclusion rule no scope-change trigger no nested handling and no scope in words never blank, save load and transfer preserve subject source kind inclusion exclusion change nesting display and recording or print the recomputation point so a reload neither reverts a changed scope to its earlier kind nor presents nested as unscoped"
		"hazard_labelling":
			behaviour = "hazard rows print explicitly interim, a scheduled entry displayed as global while its rowed scope was conditional while a second entry silently inherits that global scope and a scope-changed entry reverting to its earlier scope after save load where the rowed trigger had already fired and a scope taken from an unrowed source or changed without its rowed trigger and excluded invented contrary to rows and nested presented as unscoped and no-scope collapsed into unscoped are ruled repaired as candidate interim rulings labelled project-chosen and non-classic, genuine cancel construction-suspended and quota-filled announcements printed with these rows and not ruled away, no scope form collapsed and no quirk silently preserved fixed or presented as classic"
		"scope_surface":
			behaviour = "each row states the subject source kind inclusion rule exclusion rule scope-change trigger nested handling display rule or recording flag the full 70.71 tuple and unscoped global local conditional included excluded nested ambiguous or no-scope state interim where the row grants a surface, nested is distinguishable from unscoped conditional from global and no-scope from unscoped, unrowed scope shows no invented scope, unscoped shows unscoped global shows global local shows local conditional shows conditional included shows included excluded shows excluded nested shows nested ambiguous shows ambiguous no-scope shows no-scope unknown shows unknown, no surface presents interim as classic nested as unscoped conditional as global or no-scope as unscoped, identical rows present identical surfaces"
	return {"ok": true, "classic": false, "reachable": true, "scope_census": "scope census interim as rowed, five surfaces nine scope forms forty-three reachable two impossible, none classic", "scope_tuple": "scope tuple interim as rowed, citing 70.71, none classic", "assign_kind_source": "assign kind and source interim as rowed, rowed source only, none classic", "change_nest_boundary": "change nest and boundary interim as rowed, nested never unscoped, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "scope_surface": "scope surface interim as rowed, unknown never scoped, none classic", "persistence": "persistence interim, subject source kind inclusion exclusion change nesting display and recording carried across pause save load retire transform transfer and re-judged on load, never unrowed source, change without trigger, invented excluded, changed reverting earlier, conditional as global, nested as unscoped, or no-scope as unscoped", "unknown_surface": "unknown surface interim, unknown scope represented unknown, never shown as scoped unscoped or classic, unrowed scope gets no invented scope", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(conditional_global_inherit: bool, reverts_earlier: bool, unrowed_source: bool, change_no_trigger: bool, excluded_invented: bool, nested_unscoped: bool, no_scope_unscoped: bool) -> Dictionary:
	var flags: Array = []
	if conditional_global_inherit:
		flags.append("conditional displayed global second inherits")
	if reverts_earlier:
		flags.append("scope-changed reverts earlier after reload")
	if unrowed_source:
		flags.append("scope taken from unrowed source")
	if change_no_trigger:
		flags.append("scope changed without rowed trigger")
	if excluded_invented:
		flags.append("excluded invented contrary to rows")
	if nested_unscoped:
		flags.append("nested presented as unscoped")
	if no_scope_unscoped:
		flags.append("no-scope collapsed into unscoped")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in SCOPE_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "scope_forms": SCOPE_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * SCOPE_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * SCOPE_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 8, "unevidenced": 8, "label": LABEL, "verify": VERIFY}
