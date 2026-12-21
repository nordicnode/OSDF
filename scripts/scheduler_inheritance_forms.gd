class_name SchedulerInheritanceForms
extends RefCounted
## Prompt 14.91 sole owner: interim
## scheduler inheritance forms,
## inherited subject, predecessor
## and successor, inheritance kind,
## trigger, share, contest, display
## and recording. Cites host 14.90,
## neighbours attestation 84,
## custody 61, provenance 48,
## delegation 83, identity 58,
## failure 47, absence 43,
## signalling 77, template 70.80,
## registers 140.65/444.62 by
## label; none restated. No live
## consumers rewired, no screen
## changed, no visual debt.
## Genuine evidence first: shipped
## interface pins D_JOBLIST,
## D_BURROWS and
## MANAGER_NEW_ORDER; announcements
## pin CANCEL_JOB and QUOTA_FILLED
## A_D:D_D. Research R1 pins job
## auction every 100 ticks
## staggered, heap cap 2000,
## priority 1-7 strict. Research
## R16 pins manager precedence 160,
## manager binds 7, condition binds
## 11, standing-order binds 42, and
## job-list x removes the worker;
## manager and trigger surfaces are
## pinned as surfaces only, never
## as classic inheritance. Zero
## inheritance, predecessor,
## successor, succession, share or
## contest vocabulary is claimed
## for genuine scheduler behaviour
## (grep of genuine interface,
## d_init, init and announcements,
## 2026-12-20). Interim candidate,
## project-chosen, non-classic,
## PARTIAL naming
## VERIFY-264-01-F18-14-91-inheritance,
## spec VERIFY-85-01-F20-14-91-inheritance,
## deadline before consumers rely.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-264-01-F18-14-91-inheritance"
const SPEC_VERIFY := "VERIFY-85-01-F20-14-91-inheritance"
const GENUINE := {"joblist_bind_evidenced": true, "burrows_bind_evidenced": true, "manager_binds_evidenced": true, "cancel_quota_announcements_evidenced": true, "auction_heap_cap_evidenced": true, "designation_priority_strict_evidenced": true, "manager_precedence_binds_evidenced": true, "job_list_x_removes_worker_evidenced": true, "standing_order_binds_evidenced": true, "inherited_subject_evidenced": false, "predecessor_evidenced": false, "successor_evidenced": false, "inheritance_kind_evidenced": false, "succession_trigger_evidenced": false, "share_division_rule_evidenced": false, "contest_handling_evidenced": false, "succession_display_rule_evidenced": false, "succession_recording_evidenced": false}
const SURFACES := ["manager_work_order_lists", "repeating_job_entries", "scheduled_task_entries", "season_condition_triggers", "order_completion_cancellation_lists"]
const INHERITANCE_FORMS := ["inherited_subject", "predecessor", "successor", "inheritance_kind", "succession_trigger", "share_division_rule", "contest_handling", "succession_display_rule", "succession_recording"]
const FORMS := ["inheritance_census", "inheritance_tuple", "inheritance_trigger_rule", "contest_revocation_boundary", "hazard_labelling", "inheritance_surface"]
const VARIANTS := ["unclaimed", "claiming", "inherited", "succeeded", "contested", "revoking", "revoked", "lapsed", "no_succession"]
static func reachable(surface: String, inheritance_form: String) -> bool:
	if not SURFACES.has(surface) or not INHERITANCE_FORMS.has(inheritance_form):
		return false
	if surface == "season_condition_triggers" and inheritance_form == "contest_handling":
		return false
	if surface == "order_completion_cancellation_lists" and inheritance_form == "share_division_rule":
		return false
	return true
const HAZARDS := {
	"succeeded_shown_revoked_second_shares_succession": "repaired interim",
	"revoked_returning_no_succession_after_reload": "repaired interim",
	"inherited_by_unrowed_successor": "repaired interim",
	"accepted_beyond_unrowed_share_division": "repaired interim",
	"contest_outcome_invented_contrary_rows": "repaired interim",
	"succeeded_presented_as_merely_inherited": "repaired interim",
	"revoked_presented_as_no_succession": "repaired interim",
	"no_succession_collapsed_into_unclaimed": "repaired interim",
}
## Interim inheritance: a case is
## inherited only from rowed
## predecessor to rowed successor
## in rowed kind on rowed trigger
## within rowed share; unmet
## refused stated, never inherited
## by display accident.
static func inherit(predecessor_rowed: bool, successor_rowed: bool, kind_rowed: bool, trigger_rowed: bool, within_share: bool) -> String:
	if not predecessor_rowed:
		return "inheritance_refused_no_rowed_predecessor_nothing_inherited_stated"
	if not successor_rowed:
		return "inheritance_refused_no_rowed_successor_nothing_inherited_stated"
	if not kind_rowed:
		return "inheritance_refused_no_rowed_kind_nothing_inherited_stated"
	if not trigger_rowed:
		return "inheritance_refused_no_rowed_trigger_nothing_inherited_stated"
	if not within_share:
		return "refused_beyond_rowed_share_division_stated_never_inherited"
	return "inherited_rowed_predecessor_successor_kind_trigger_share_stated_never_succeeded_or_unclaimed"
## Interim succeeded/contested
## presentation: only inherited
## cases succeed, only rowed
## contest handling; succeeded
## never merely inherited,
## contested never succeeded.
static func present(state: String, succession_rowed: bool, contest_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if state != "inherited":
		return "presentation_refused_state_" + state + "_stated_never_succeeded"
	if contest_rowed:
		return "contested_rowed_contest_stated_never_succeeded_or_inherited"
	if not succession_rowed:
		return "presentation_refused_no_rowed_succession_case_held_inherited_stated_never_succeeded"
	return "succeeded_rowed_succession_stated_never_merely_inherited"
## Interim revocation/lapse: only
## inherited, succeeded, contested
## or revoking revokes, only rowed
## trigger; floor revoked, never
## shown as no-succession or
## unclaimed. Lapsed apart from
## revoked.
static func revoke(state: String, trigger_rowed: bool, complete: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["inherited", "succeeded", "contested", "revoking"].has(state):
		return "revocation_refused_state_" + state + "_stated_never_revoked"
	if not trigger_rowed:
		return "revocation_refused_no_rowed_trigger_case_held_stated_never_revoking"
	if complete:
		return "revoked_rowed_revocation_complete_stated_never_no_succession_or_unclaimed"
	return "revoking_rowed_trigger_stated_never_revoked"
static func lapse(state: String, lapse_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["inherited", "succeeded", "contested"].has(state):
		return "lapse_refused_state_" + state + "_stated_never_lapsed"
	if not lapse_rowed:
		return "lapse_refused_no_rowed_lapse_case_held_stated_never_lapsed"
	return "lapsed_rowed_lapse_stated_never_revoked_or_no_succession"
static func boundary(event: String) -> String:
	match event:
		"no_subject":
			return "no_inherited_subject_absence_stated_never_blank"
		"no_predecessor":
			return "no_predecessor_absence_stated_nothing_inherited"
		"no_successor":
			return "no_successor_absence_stated_nothing_inherited"
		"no_kind":
			return "no_inheritance_kind_absence_stated_nothing_inherited"
		"no_trigger":
			return "no_succession_trigger_absence_stated_never_inherited"
		"no_share":
			return "no_share_division_rule_absence_stated_never_divided"
		"no_contest":
			return "no_contest_handling_absence_stated_never_invented"
		"no_display_rule":
			return "no_succession_display_rule_absence_stated_never_shown"
		"no_succession":
			return "no_succession_surface_row_stated_never_unclaimed"
	return "refused"
static func variant_state(variant: String) -> String:
	match variant:
		"unclaimed":
			return "unclaimed_stated_never_claiming"
		"claiming":
			return "claiming_stated_never_inherited"
		"inherited":
			return "inherited_stated_never_succeeded"
		"succeeded":
			return "succeeded_stated_never_contested_or_merely_inherited"
		"contested":
			return "contested_stated_never_revoking"
		"revoking":
			return "revoking_stated_never_revoked"
		"revoked":
			return "revoked_stated_never_lapsed_or_no_succession"
		"lapsed":
			return "lapsed_stated_never_no_succession"
		"no_succession":
			return "no_succession_stated_never_unclaimed"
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
		"inheritance_census":
			behaviour = "every surface manager and work-order lists repeating job entries scheduled task entries season and condition triggers and order completion and cancellation lists crossed with every inheritance form in the 70.80 tuple interim, forty-five combinations forty-three reachable two impossible printed impossible, season and condition triggers print no contest handling of their own and order completion and cancellation lists print no share or division rule, unclaimed claiming inherited succeeded contested revoking revoked lapsed and no-succession variants distinct, absence stated never blank, no-succession row explicit never unclaimed"
		"inheritance_tuple":
			behaviour = "the full 70.80 inheritance tuple prints per row interim citing template restating none, inherited subject predecessor successor inheritance kind succession trigger share or division rule contest handling display rule recording, subjects work order repeating job entry scheduled task trigger condition completion entry, predecessors previous work order earlier repeating entry superseded trigger condition prior scheduled task, successors succeeding work order replacement repeating entry later trigger condition retained scheduled task exactly as rowed, neighbours attestation custody provenance delegation identity failure absence signalling cited by label, absent fields stated, variants distinct"
		"inheritance_trigger_rule":
			behaviour = "inheritance and trigger rows state interim what is inherited from which predecessor to which successor in which kind and what succession trigger share or division rule and contest handling decide unclaimed claiming inherited succeeded contested revoking revoked lapsed, claiming only rowed rule never display accident or unrowed successor, succeeded only where rowed, genuine job-list burrow manager binds heap-capped auction strict priority manager precedence printed"
		"contest_revocation_boundary":
			behaviour = "contest revocation rows state interim trigger what share or standing is kept divided or withdrawn and revoked rather than revoking lapsed rather than revoked contested rather than merely inherited, no invented classic condition, inherited cases held divided prioritised merged released or left unclaimed exactly as stated, succeeded apart from inherited revoked apart from no-succession, boundary absences stated, save load transform transfer preserve tuple or recomputation point, revoked never returns merely no-succession where none rowed"
		"hazard_labelling":
			behaviour = "hazard rows explicit interim, succeeded shown for revoked case while second silently shares succession and revoked returning merely no-succession after save load where no no-succession rowed and unrowed successor or share division and contest outcome invented and succeeded as merely inherited revoked as no-succession no-succession as unclaimed ruled repaired candidate project-chosen non-classic, genuine announcements printed not ruled away"
		"inheritance_surface":
			behaviour = "each row states subject predecessor successor kind trigger share contest display recording full 70.80 tuple and variant interim, succeeded distinguishable from inherited revoked from no-succession no-succession from unclaimed, unknown shows unknown, no surface presents interim as classic"
	return {"ok": true, "classic": false, "reachable": true, "inheritance_census": "inheritance census interim, five surfaces nine forms forty-three reachable two impossible, none classic", "inheritance_tuple": "inheritance tuple interim citing 70.80, none classic", "inheritance_trigger_rule": "inheritance trigger interim rowed successor only, none classic", "contest_revocation_boundary": "contest revocation interim, succeeded never merely inherited, none classic", "hazard_labelling": "hazard labelling interim repaired, none classic", "inheritance_surface": "inheritance surface interim unknown never inherited, none classic", "persistence": "persistence interim tuple carried pause save load retire transform transfer re-judged load, never unrowed successor share contest invented succeeded as inherited revoked as no-succession no-succession as unclaimed", "unknown_surface": "unknown surface interim represented unknown never inherited unclaimed or classic", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(a: bool, b: bool, c: bool, d: bool, e: bool, f: bool, g: bool, h: bool) -> Dictionary:
	var flags: Array = []
	if a: flags.append("succeeded shown revoked second shares succession")
	if b: flags.append("revoked returned no-succession after reload none rowed")
	if c: flags.append("inherited by unrowed successor")
	if d: flags.append("accepted beyond unrowed share division")
	if e: flags.append("contest outcome invented contrary to rows")
	if f: flags.append("succeeded presented as merely inherited")
	if g: flags.append("revoked presented as no-succession")
	if h: flags.append("no-succession collapsed into unclaimed")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in INHERITANCE_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "inheritance_forms": INHERITANCE_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * INHERITANCE_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * INHERITANCE_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 9, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
