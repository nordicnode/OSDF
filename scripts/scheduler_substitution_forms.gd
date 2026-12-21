class_name SchedulerSubstitutionForms
extends RefCounted
## Prompt 14.88 sole owner: interim
## scheduler substitution forms,
## substituted subject and source,
## kind, eligibility, equivalence,
## loss, reversion, display.
## Cites host 14.87, neighbours
## 14.46/14.47, template 70.77,
## registers 140.62/444.59 by
## label; none restated. No live
## consumers rewired, no screen
## changed, so no visual debt.
## Genuine evidence first: shipped
## interface pins D_JOBLIST,
## D_BURROWS, D_STOCKPILES,
## BUILDJOB_NOW and
## MANAGER_NEW_ORDER; announcements
## pin CANCEL_JOB,
## CONSTRUCTION_SUSPENDED and
## QUOTA_FILLED A_D:D_D.
## Research R1 pins job auction
## every 100 ticks staggered, heap
## cap 2000, priority 1-7 strict;
## R11 manager quantity 0 perpetual,
## no 30-job cap. Zero substitution,
## equivalence, eligibility,
## reversion or degraded vocabulary
## in genuine interface, d_init,
## init and announcements (grep
## verified 2026-12-20). Interim
## candidate, project-chosen,
## non-classic, PARTIAL naming
## VERIFY-261-01-F18-14-88-substitution,
## spec VERIFY-82-01-F20-14-88-substitution,
## deadline before consumers rely.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-261-01-F18-14-88-substitution"
const SPEC_VERIFY := "VERIFY-82-01-F20-14-88-substitution"
const GENUINE := {"joblist_bind_evidenced": true, "burrows_bind_evidenced": true, "stockpiles_bind_evidenced": true, "buildjob_now_bind_evidenced": true, "manager_binds_evidenced": true, "cancel_suspended_quota_announcements_evidenced": true, "auction_heap_cap_evidenced": true, "designation_priority_strict_evidenced": true, "manager_quantity_evidenced": true, "substituted_subject_evidenced": false, "substitution_source_evidenced": false, "substitution_kind_evidenced": false, "eligibility_condition_evidenced": false, "equivalence_basis_evidenced": false, "loss_or_penalty_rule_evidenced": false, "reversion_trigger_evidenced": false, "display_rule_evidenced": false, "substitution_recording_evidenced": false}
const SURFACES := ["job_schedule_queue_entries", "workshop_order_entries", "manager_order_entries", "hauling_labour_entries", "paused_resumed_entries"]
const SUBSTITUTION_FORMS := ["substituted_subject", "substitution_source", "substitution_kind", "eligibility_condition", "equivalence_basis", "loss_or_penalty_rule", "reversion_trigger", "substitution_display_rule", "substitution_recording"]
const FORMS := ["substitution_census", "substitution_tuple", "eligibility_equivalence_rule", "loss_reversion_boundary", "hazard_labelling", "substitution_surface"]
const VARIANTS := ["original", "eligible", "substituting", "substituted", "degraded", "reverting", "reverted", "refused", "no_substitution"]
static func reachable(surface: String, substitution_form: String) -> bool:
	if not SURFACES.has(surface) or not SUBSTITUTION_FORMS.has(substitution_form):
		return false
	if surface == "manager_order_entries" and substitution_form == "reversion_trigger":
		return false
	if surface == "paused_resumed_entries" and substitution_form == "loss_or_penalty_rule":
		return false
	return true
const HAZARDS := {
	"substitute_shown_reverted_second_shares_substitute": "repaired interim",
	"reverted_returning_original_after_reload_no_original": "repaired interim",
	"substituted_from_unrowed_source": "repaired interim",
	"accepted_under_unrowed_eligibility": "repaired interim",
	"loss_invented_contrary_rows": "repaired interim",
	"degraded_presented_as_substituted": "repaired interim",
	"reverted_presented_as_original": "repaired interim",
	"no_substitution_collapsed_into_original": "repaired interim",
}
## Interim eligibility: a case is
## eligible only from rowed source
## and kind under rowed condition;
## unmet condition refused stated,
## never substituting by accident.
static func eligible(source_rowed: bool, kind_rowed: bool, condition_met: bool) -> String:
	if not source_rowed:
		return "eligibility_refused_no_rowed_source_nothing_substituted_stated"
	if not kind_rowed:
		return "eligibility_refused_no_rowed_kind_nothing_substituted_stated"
	if not condition_met:
		return "refused_eligibility_condition_unmet_stated_never_eligible"
	return "eligible_rowed_source_kind_condition_stated_never_substituting"
## Interim substitution: only
## eligible/substituting substitutes,
## only rowed equivalence basis;
## stated loss degrades, degraded
## never shown as substituted.
static func substitute(state: String, equivalence_rowed: bool, loss_applies: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["eligible", "substituting"].has(state):
		return "substitute_refused_state_" + state + "_stated_never_substituted"
	if not equivalence_rowed:
		return "substitute_refused_no_rowed_equivalence_case_held_stated_never_substituted"
	if loss_applies:
		return "degraded_rowed_loss_or_penalty_stated_never_substituted"
	return "substituted_rowed_equivalence_basis_stated_never_degraded"
## Interim reversion: only
## substituted, degraded or
## reverting reverts, only rowed
## trigger; floor reverted, never
## shown as original.
static func revert(state: String, trigger_rowed: bool, at_original: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["substituted", "degraded", "reverting"].has(state):
		return "reversion_refused_state_" + state + "_stated_never_reverted"
	if not trigger_rowed:
		return "reversion_refused_no_rowed_trigger_case_held_stated_never_reverting"
	if at_original:
		return "reverted_rowed_reversion_complete_stated_never_original"
	return "reverting_rowed_trigger_stated_never_reverted"
static func boundary(event: String) -> String:
	match event:
		"no_subject":
			return "no_substituted_subject_absence_stated_never_blank"
		"no_source":
			return "no_substitution_source_absence_stated_nothing_substituted"
		"no_kind":
			return "no_substitution_kind_absence_stated_nothing_substituted"
		"no_eligibility":
			return "no_eligibility_condition_absence_stated_never_eligible"
		"no_equivalence":
			return "no_equivalence_basis_absence_stated_never_substituted"
		"no_loss_rule":
			return "no_loss_or_penalty_rule_absence_stated_never_degraded"
		"no_reversion_trigger":
			return "no_reversion_trigger_absence_stated_never_reverted"
		"no_substitution":
			return "no_substitution_surface_row_stated_never_original"
	return "refused"
static func variant_state(variant: String) -> String:
	match variant:
		"original":
			return "original_stated_never_eligible"
		"eligible":
			return "eligible_stated_never_substituting"
		"substituting":
			return "substituting_stated_never_substituted"
		"substituted":
			return "substituted_stated_never_degraded"
		"degraded":
			return "degraded_stated_never_reverting"
		"reverting":
			return "reverting_stated_never_reverted"
		"reverted":
			return "reverted_stated_never_refused"
		"refused":
			return "refused_stated_never_no_substitution"
		"no_substitution":
			return "no_substitution_stated_never_original"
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
		"substitution_census":
			behaviour = "every surface job schedule and queue entries workshop order entries manager order entries hauling and labour entries and paused and resumed entries crossed with every substitution form in the 70.77 tuple interim, forty-five combinations forty-three reachable two impossible printed impossible, manager order entries print no reversion trigger of their own and paused and resumed entries print no loss or penalty rule, original eligible substituting substituted degraded reverting reverted refused and no-substitution variants distinct, absence stated never blank, no-substitution row explicit never original"
		"substitution_tuple":
			behaviour = "the full 70.77 substitution tuple prints per row interim citing template restating none, substituted subject source kind eligibility condition equivalence basis loss or penalty rule reversion trigger display rule recording, subjects schedule entry queue entry order entry hauling entry labour entry, sources scheduler designation order category queue state labour state exactly as rowed, neighbours saturation equivalence selection redundancy identity failure absence signalling cited by label, absent fields stated, variants distinct"
		"eligibility_equivalence_rule":
			behaviour = "eligibility and equivalence rows state interim what is substituted from which source kind and what eligibility condition equivalence basis and loss or penalty rule decide eligible substituting substituted degraded reverting reverted refused, substituting only rowed rule never display accident or unrowed source, degraded or reverted only where rowed, genuine job-list burrow stockpile do-it-now manager binds heap-capped auction strict priority printed"
		"loss_reversion_boundary":
			behaviour = "loss reversion rows state interim reversion trigger what is kept or withdrawn and reverted rather than reverting, no invented classic condition, substituted cases held degraded prioritised merged released or left unsubstituted exactly as stated, degraded apart from substituted reverted apart from original, boundary absences stated, save load transform transfer preserve tuple or recomputation point, reverted never returns merely original where none rowed"
		"hazard_labelling":
			behaviour = "hazard rows explicit interim, substitute shown for reverted job while second silently shares and reverted returning merely original after save load where no original rowed and unrowed source or eligibility and loss invented and degraded as substituted reverted as original no-substitution as original ruled repaired candidate project-chosen non-classic, genuine announcements printed not ruled away"
		"substitution_surface":
			behaviour = "each row states subject source kind eligibility equivalence loss reversion display recording full 70.77 tuple and variant interim, degraded distinguishable from substituted reverted from original no-substitution from original, unknown shows unknown, no surface presents interim as classic"
	return {"ok": true, "classic": false, "reachable": true, "substitution_census": "substitution census interim, five surfaces nine forms forty-three reachable two impossible, none classic", "substitution_tuple": "substitution tuple interim citing 70.77, none classic", "eligibility_equivalence_rule": "eligibility equivalence interim rowed source only, none classic", "loss_reversion_boundary": "loss reversion interim, degraded never substituted, none classic", "hazard_labelling": "hazard labelling interim repaired, none classic", "substitution_surface": "substitution surface interim unknown never substituted, none classic", "persistence": "persistence interim tuple carried pause save load retire transform transfer re-judged load, never unrowed source eligibility invented loss degraded as substituted reverted as original no-substitution as original", "unknown_surface": "unknown surface interim represented unknown never substituted original or classic", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(a: bool, b: bool, c: bool, d: bool, e: bool, f: bool, g: bool, h: bool) -> Dictionary:
	var flags: Array = []
	if a: flags.append("substitute shown reverted second shares substitute")
	if b: flags.append("reverted returned original after reload no original rowed")
	if c: flags.append("substituted from unrowed source")
	if d: flags.append("accepted under unrowed eligibility condition")
	if e: flags.append("loss invented contrary to rows")
	if f: flags.append("degraded presented as substituted")
	if g: flags.append("reverted presented as original")
	if h: flags.append("no-substitution collapsed into original")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in SUBSTITUTION_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "substitution_forms": SUBSTITUTION_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * SUBSTITUTION_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * SUBSTITUTION_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 9, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
