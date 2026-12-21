class_name SchedulerClassificationForms
extends RefCounted
## Prompt 14.81 sole owner: interim
## scheduler classification forms,
## classified subject and class
## source, assignment,
## reclassification trigger,
## overlapping-class handling and
## display. Cites host 14.80,
## neighbours 14.46/14.47, template
## 70.70, registers 140.55/444.52
## by label; none restated. No live
## consumers rewired, no screen
## changed, so no visual debt.
## Genuine evidence first: shipped
## interface pins D_JOBLIST,
## D_STOCKPILES, BUILDJOB_NOW,
## MANAGER_NEW_ORDER and
## MANAGER_CONDITIONS, so job and
## order surfaces are evidenced in
## outline; announcements pin
## CANCEL_JOB,
## CONSTRUCTION_SUSPENDED and
## QUOTA_FILLED A_D:D_D.
## Research R1 pins the job auction
## checked every 100 ticks staggered
## with heap cap 2000 and highest
## value winning, designation
## priority 1-7 strict; R11 pins
## manager quantity 0 perpetual
## with no 30-job cap.
## Zero classification,
## reclassification, overlapping-class
## or class-assignment vocabulary in
## genuine interface, d_init, init
## and announcements text (grep
## verified 2026-12-20).
## No classic scheduler class
## source, kind, assignment rule,
## reclassification trigger,
## overlapping handling, display
## rule or recording evidenced, and
## no invented classic behaviour.
## Interim rows candidate,
## project-chosen, non-classic,
## PARTIAL naming
## VERIFY-254-01-F18-14-81-classification,
## spec VERIFY-75-01-F20-14-81-classification,
## deadline before consumers rely
## on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-254-01-F18-14-81-classification"
const SPEC_VERIFY := "VERIFY-75-01-F20-14-81-classification"
const GENUINE := {"joblist_bind_evidenced": true, "stockpiles_bind_evidenced": true, "buildjob_now_bind_evidenced": true, "manager_binds_evidenced": true, "cancel_suspended_quota_announcements_evidenced": true, "auction_heap_cap_evidenced": true, "designation_priority_strict_evidenced": true, "class_source_evidenced": false, "class_kind_evidenced": false, "assignment_rule_evidenced": false, "reclassification_trigger_evidenced": false, "overlapping_handling_evidenced": false, "display_rule_evidenced": false, "class_recording_evidenced": false}
const SURFACES := ["scheduled_entry", "work_order_entry", "repeating_order_entry", "scheduler_queue_entry", "condition_entry", "manager_order_entry"]
const CLASSIFICATION_FORMS := ["classified_subject", "class_source", "class_kind", "class_assignment_rule", "reclassification_trigger", "overlapping_class_handling", "class_display_rule", "class_recording"]
const FORMS := ["classification_census", "classification_tuple", "assign_kind_source", "reclassify_overlap_boundary", "hazard_labelling", "classification_surface"]
const VARIANTS := ["unclassified", "classified", "single", "multiple", "overlapping", "reclassified", "excluded", "ambiguous", "no_class"]
const KINDS := ["single", "multiple", "overlapping", "excluded", "none"]
static func reachable(surface: String, classification_form: String) -> bool:
	if not SURFACES.has(surface) or not CLASSIFICATION_FORMS.has(classification_form):
		return false
	if surface == "repeating_order_entry" and classification_form == "reclassification_trigger":
		return false
	if surface == "condition_entry" and classification_form == "overlapping_class_handling":
		return false
	return true
const HAZARDS := {
	"invented_single_for_multiple_overlapping_shares_class": "repaired interim",
	"reclassified_reverts_former_class_after_reload": "repaired interim",
	"class_assigned_from_unrowed_source": "repaired interim",
	"reclassified_without_rowed_trigger": "repaired interim",
	"excluded_invented_contrary_to_rows": "repaired interim",
	"overlapping_presented_as_unclassified": "repaired interim",
	"no_class_collapsed_into_unclassified": "repaired interim",
}
## Interim assignment: a class
## attaches only on the rowed
## source and assignment rule, in
## the rowed kind; unrowed source
## or rule refused with nothing
## classified, kind none prints its
## no-class row, never unclassified,
## excluded only where rowed.
static func assign(kind: String, source_rowed: bool, rule_rowed: bool) -> String:
	if not KINDS.has(kind):
		return "assign_refused_unrowed_kind_nothing_classified_stated"
	if not source_rowed:
		return "assign_refused_no_rowed_class_source_nothing_classified_stated"
	if not rule_rowed:
		return "assign_refused_no_rowed_assignment_rule_nothing_classified_stated"
	if kind == "none":
		return "no_class_kind_none_stated_never_unclassified"
	if kind == "excluded":
		return "excluded_kind_excluded_stated_never_classified"
	return "classified_kind_" + kind + "_stated_never_unclassified"
## Interim reclassification: a class
## changes only on the rowed
## trigger; reclassified is never
## shown as single, and a fired
## trigger never reverts to the
## former class on reload.
static func reclassify(kind: String, trigger_rowed: bool) -> String:
	if not KINDS.has(kind):
		return "refused"
	if not trigger_rowed:
		return "reclassify_refused_no_rowed_trigger_class_unchanged_stated_never_reclassified_silently"
	if kind == "none":
		return "no_class_nothing_to_reclassify_stated_never_unclassified"
	return "reclassified_kind_" + kind + "_stated_never_single"
## Interim overlap: a subject in
## more than one class is
## overlapping, never unclassified,
## and is held, merged, released or
## excluded exactly as rowed; one
## class does not overlap, and an
## unresolved overlap is ambiguous,
## never silently single.
static func overlap(classes: int, handling_rowed: bool) -> String:
	if classes < 0:
		return "refused"
	if classes <= 1:
		return "no_overlap_classes_" + str(classes) + "_stated_never_overlapping"
	if not handling_rowed:
		return "ambiguous_overlapping_classes_" + str(classes) + "_held_no_rowed_handling_stated_never_unclassified_never_single"
	return "overlapping_classes_" + str(classes) + "_handled_rowed_handling_stated_never_unclassified"
## Interim boundary rows: absence
## of a subject, a source, an
## assignment rule, a
## reclassification trigger or an
## overlapping rule is stated in
## words, never blank, and a
## surface with no class prints its
## no-class row.
static func boundary(event: String) -> String:
	match event:
		"no_subject":
			return "no_classified_subject_absence_stated_never_blank"
		"no_source":
			return "no_class_source_absence_stated_nothing_classified"
		"no_assignment_rule":
			return "no_assignment_rule_absence_stated_nothing_classified"
		"no_reclassification_trigger":
			return "no_reclassification_trigger_absence_stated_class_unchanged"
		"no_overlapping_handling":
			return "no_overlapping_handling_absence_stated_overlapping_held_ambiguous"
		"no_class":
			return "no_class_kind_none_stated_never_unclassified"
	return "refused"
static func variant_state(variant: String) -> String:
	match variant:
		"unclassified":
			return "unclassified_stated_never_classified"
		"classified":
			return "classified_stated_never_single"
		"single":
			return "single_stated_never_multiple"
		"multiple":
			return "multiple_stated_never_overlapping"
		"overlapping":
			return "overlapping_stated_never_reclassified"
		"reclassified":
			return "reclassified_stated_never_excluded"
		"excluded":
			return "excluded_stated_never_ambiguous"
		"ambiguous":
			return "ambiguous_stated_never_no_class"
		"no_class":
			return "no_class_stated_never_unclassified"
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
		"classification_census":
			behaviour = "every surface scheduled entry work order entry repeating order entry scheduler queue entry condition entry and manager order entry crossed with every classification form in the 70.70 tuple interim, forty-eight combinations forty-six reachable two impossible printed impossible, repeating order entries print no reclassification trigger of their own and condition entries print no overlapping handling, unclassified classified single multiple overlapping reclassified excluded ambiguous and no-class variants kept distinct, no row inherits another fields and absence of a classified subject a class source an assignment rule a reclassification trigger or an overlapping rule is stated never blank, a surface with no class prints its no-class row explicitly"
		"classification_tuple":
			behaviour = "the full 70.70 classification tuple prints per row interim citing the template and restating none, classified subject class source class kind single multiple overlapping excluded or none class assignment rule reclassification trigger overlapping-class handling class display rule and class recording, classified subjects a scheduled entry a work order a repeating order a queue entry or a condition entry and class sources player order manager condition repeating schedule queue state or a generated task grouping exactly as rowed, neighbours naming partitioning equivalence selection granularity measurement failure absence and correspondence cited by label, absent fields stated in words, unclassified distinct from classified classified from single single from multiple multiple from overlapping overlapping from reclassified reclassified from excluded excluded from ambiguous ambiguous from no-class overlapping from unclassified"
		"assign_kind_source":
			behaviour = "assignment rows state interim what subject is classified from which class source and what assignment rule decides the class before it counts as single multiple overlapping or excluded, classification only on the rowed rule never by display accident or an unrowed source, single or multiple presentation only where rowed at its rowed class resolution with its rowed overlapping outcome, excluded only where rowed never invented, genuine job-list stockpile do-it-now and manager binds and the heap-capped auction with strict designation priority printed with these rows"
		"reclassify_overlap_boundary":
			behaviour = "reclassification and overlap rows state interim the assignment rule the reclassification trigger what is kept what is discarded and the point past which a further class counts as overlapping rather than merely unclassified with no invented classic trigger, overlapping classes are held returned merged released excluded or left unclassified exactly as stated keeping overlapping strictly apart from unclassified and reclassified strictly apart from single, an unresolved overlap is ambiguous never silently single, boundary rows state no subject no source no assignment rule no reclassification trigger no overlapping handling and no class in words never blank, save load and transfer preserve subject source kind assignment reclassification overlap display and recording or print the recomputation point so a reload neither reverts a reclassified subject to its former class nor presents overlapping as unclassified"
		"hazard_labelling":
			behaviour = "hazard rows print explicitly interim, a surface displaying an invented single class for a subject whose rowed class was multiple while an overlapping subject silently shares that class and a reclassified subject reverting to its former class after save load where the rowed trigger had already fired and a class assigned from an unrowed source or reclassified without its rowed trigger and excluded invented contrary to rows and overlapping presented as unclassified and no-class collapsed into unclassified are ruled repaired as candidate interim rulings labelled project-chosen and non-classic, genuine cancel construction-suspended and quota-filled announcements printed with these rows and not ruled away, no classification form collapsed and no quirk silently preserved fixed or presented as classic"
		"classification_surface":
			behaviour = "each row states the subject source kind assignment rule reclassification trigger overlapping handling display rule or recording flag the full 70.70 tuple and unclassified classified single multiple overlapping reclassified excluded ambiguous or no-class state interim where the row grants a surface, overlapping is distinguishable from unclassified reclassified from single and no-class from unclassified, unrowed classification shows no invented class, unclassified shows unclassified classified shows classified single shows single multiple shows multiple overlapping shows overlapping reclassified shows reclassified excluded shows excluded ambiguous shows ambiguous no-class shows no-class unknown shows unknown, no surface presents interim as classic overlapping as unclassified reclassified as single or no-class as unclassified, identical rows present identical surfaces"
	return {"ok": true, "classic": false, "reachable": true, "classification_census": "classification census interim as rowed, six surfaces eight classification forms forty-six reachable two impossible, none classic", "classification_tuple": "classification tuple interim as rowed, citing 70.70, none classic", "assign_kind_source": "assign kind and source interim as rowed, rowed source only, none classic", "reclassify_overlap_boundary": "reclassify overlap and boundary interim as rowed, overlapping never unclassified, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "classification_surface": "classification surface interim as rowed, unknown never classified, none classic", "persistence": "persistence interim, subject source kind assignment reclassification overlap display and recording carried across pause save load retire transform transfer and re-judged on load, never unrowed source, reclassify without trigger, invented excluded, reclassified reverting former, overlapping as unclassified, reclassified as single, or no-class as unclassified", "unknown_surface": "unknown surface interim, unknown classification represented unknown, never shown as classified unclassified or classic, unrowed classification gets no invented class", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(invented_single: bool, reverts_former: bool, unrowed_source: bool, reclassify_no_trigger: bool, excluded_invented: bool, overlapping_unclassified: bool, no_class_unclassified: bool) -> Dictionary:
	var flags: Array = []
	if invented_single:
		flags.append("invented single for multiple overlapping shares class")
	if reverts_former:
		flags.append("reclassified reverts former class after reload")
	if unrowed_source:
		flags.append("class assigned from unrowed source")
	if reclassify_no_trigger:
		flags.append("reclassified without rowed trigger")
	if excluded_invented:
		flags.append("excluded invented contrary to rows")
	if overlapping_unclassified:
		flags.append("overlapping presented as unclassified")
	if no_class_unclassified:
		flags.append("no-class collapsed into unclassified")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in CLASSIFICATION_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "classification_forms": CLASSIFICATION_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * CLASSIFICATION_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * CLASSIFICATION_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 7, "unevidenced": 7, "label": LABEL, "verify": VERIFY}
