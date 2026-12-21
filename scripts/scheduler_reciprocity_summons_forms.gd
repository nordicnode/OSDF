class_name SchedulerReciprocitySummonsForms
extends RefCounted
## Prompt 14.107 sole owner: interim scheduler summons forms, summoned subject, summoner, summoned party, beneficiary, trigger, scope, deadline, excuse rule, display and recording. Cites host 14.106, neighbours nomination 100, registration 99, attestation 98, custody 97, waiver 96, ratification 95, delegation 94, guarantee 93, commitment 92, consent 91, reciprocity 90, reward 89, sanction 88, exemption 87, appeal 86, authority 52, obligation 53, identity 58, failure 47, absence 43, signalling 77, template 70.96, registers 140.81/444.78 by label; none restated. No live consumers rewired, no screen changed, no visual debt.
## Genuine evidence first: shipped world_gen pins ALLOW_NECROMANCER_SUMMONS:1 (world-generation necromancer surface only, never scheduler summons); shipped announcements pin ELECTION_RESULTS, MANDATE_ENDS, NEW_MANDATE, NEW_WORK_MANDATE A_D:D_D; shipped interface pins MANAGER_NEW_ORDER, MANAGER_CONDITIONS, MANAGER_REMOVE, MANAGER_PROMOTE, MANAGER_MAX, MANAGER_DETAILS binds. Research R1 pins job auction every 100 ticks staggered, heap cap 2000, priority 1-7 strict; R16 manager precedence 160, binds 7/11/42, job-list x removes worker. Summons vocabulary in genuine init text (grep 2026-12-21): announcements/interface/d_init/init/colors/arena count 0 for summon stem, world_gen 10 all ALLOW_NECROMANCER_SUMMONS; necromancer/manager/mandate surfaces pinned as surfaces only, never as classic scheduler summons. Interim candidate, project-chosen, non-classic, PARTIAL naming VERIFY-280-01-F18-14-107-summons, spec VERIFY-101-01-F20-14-107-summons, deadline before consumers rely.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-280-01-F18-14-107-summons"
const SPEC_VERIFY := "VERIFY-101-01-F20-14-107-summons"
const GENUINE := {"necromancer_summons_worldgen_evidenced": true, "election_results_announcement_evidenced": true, "manager_order_binds_evidenced": true, "mandate_announcements_evidenced": true, "auction_heap_cap_evidenced": true, "designation_priority_strict_evidenced": true, "manager_precedence_binds_evidenced": true, "job_list_x_removes_worker_evidenced": true, "summoned_subject_evidenced": false, "summoner_evidenced": false, "summoned_party_evidenced": false, "summons_beneficiary_evidenced": false, "summons_trigger_evidenced": false, "summons_scope_evidenced": false, "summons_deadline_evidenced": false, "excuse_rule_evidenced": false, "summons_display_rule_evidenced": false, "summons_recording_evidenced": false}
const SURFACES := ["job_and_workshop_schedules", "manager_order_queues", "hauling_and_labour_lists", "burrow_and_alert_schedules", "seasonal_and_repeat_entries"]
const SUMMONS_FORMS := ["summoned_subject", "summoner", "summoned_party", "summons_beneficiary", "summons_trigger", "summons_scope", "summons_deadline", "excuse_rule", "summons_display_rule", "summons_recording"]
const FORMS := ["summons_census", "summons_tuple", "summons_rule", "refusal_expiry_boundary", "hazard_labelling", "summons_surface"]
const VARIANTS := ["unsummoned", "issued", "summoned", "conditional", "acknowledged", "refused", "expired", "excused", "void", "no_summons"]
static func reachable(surface: String, summons_form: String) -> bool:
	if not SURFACES.has(surface) or not SUMMONS_FORMS.has(summons_form):
		return false
	if surface == "seasonal_and_repeat_entries" and summons_form == "excuse_rule":
		return false
	if surface == "hauling_and_labour_lists" and summons_form == "summoned_party":
		return false
	return true
const HAZARDS := {
	"void_shown_acknowledged_second_shares_summoned_party": "repaired interim",
	"expired_returning_unsummoned_after_reload": "repaired interim",
	"summoned_by_unrowed_summoner_for_unrowed_beneficiary": "repaired interim",
	"summoned_beyond_unrowed_scope_or_deadline": "repaired interim",
	"summons_outcome_invented_contrary_rows": "repaired interim",
	"void_presented_as_merely_conditional": "repaired interim",
	"excused_presented_as_no_summons": "repaired interim",
	"no_summons_collapsed_into_unsummoned": "repaired interim",
}
static func summon_case(summoner_rowed: bool, party_rowed: bool, beneficiary_rowed: bool, trigger_rowed: bool, scope_rowed: bool, within_scope: bool) -> String:
	if not summoner_rowed:
		return "summons_refused_no_rowed_summoner_nothing_summoned_stated"
	if not party_rowed:
		return "summons_refused_no_rowed_summoned_party_nothing_summoned_stated"
	if not beneficiary_rowed:
		return "summons_refused_no_rowed_beneficiary_nothing_summoned_stated"
	if not trigger_rowed:
		return "summons_refused_no_rowed_trigger_nothing_summoned_stated"
	if not scope_rowed:
		return "summons_refused_no_rowed_scope_nothing_summoned_stated"
	if not within_scope:
		return "refused_beyond_rowed_scope_stated_never_summoned_or_no_summons"
	return "summoned_rowed_summoner_party_beneficiary_trigger_scope_stated_never_issued_or_unsummoned"
static func present(state: String, deadline_rowed: bool, outcome: String) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if state != "issued":
		return "presentation_refused_state_" + state + "_stated_never_summoned"
	if not deadline_rowed:
		return "presentation_refused_no_rowed_deadline_case_held_issued_stated_never_summoned"
	match outcome:
		"summoned":
			return "summoned_rowed_deadline_stated_never_merely_issued"
		"conditional":
			return "conditional_rowed_deadline_stated_never_summoned_or_void"
		"acknowledged":
			return "acknowledged_rowed_deadline_stated_never_refused_or_summoned"
		"refused":
			return "refused_rowed_deadline_stated_never_expired_or_no_summons"
		"expired":
			return "expired_rowed_deadline_stated_never_excused_or_no_summons"
		"excused":
			return "excused_rowed_deadline_stated_never_void_or_no_summons"
		"void":
			return "void_rowed_deadline_stated_never_conditional_or_no_summons"
	return "issued_rowed_deadline_stated_never_summoned_or_unsummoned"
static func refuse(state: String, rule_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["issued", "summoned", "conditional"].has(state):
		return "refusal_refused_state_" + state + "_stated_never_refused"
	if not rule_rowed:
		return "refusal_refused_no_rowed_rule_case_held_stated_never_refused"
	return "refused_rowed_rule_stated_never_expired_void_or_no_summons"
static func expire(state: String, deadline_rowed: bool, elapsed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["summoned", "conditional", "acknowledged"].has(state):
		return "expiry_refused_state_" + state + "_stated_never_expired"
	if not deadline_rowed:
		return "expiry_refused_no_rowed_deadline_case_held_stated_never_expired"
	if elapsed:
		return "expired_rowed_deadline_elapsed_stated_never_excused_or_no_summons"
	return "standing_rowed_deadline_unelapsed_stated_never_expired"
static func excuse(state: String, rule_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["issued", "summoned", "conditional", "acknowledged"].has(state):
		return "excuse_refused_state_" + state + "_stated_never_excused"
	if not rule_rowed:
		return "excuse_refused_no_rowed_rule_case_held_stated_never_excused"
	return "excused_rowed_rule_stated_never_void_expired_or_no_summons"
static func void_case(state: String, rule_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["summoned", "conditional", "acknowledged", "refused"].has(state):
		return "void_refused_state_" + state + "_stated_never_void"
	if not rule_rowed:
		return "void_refused_no_rowed_rule_case_held_stated_never_void"
	return "void_rowed_rule_stated_never_conditional_excused_or_no_summons"
static func boundary(event: String) -> String:
	match event:
		"no_subject":
			return "no_summoned_subject_absence_stated_never_blank"
		"no_summoner":
			return "no_summoner_absence_stated_nothing_summoned"
		"no_party":
			return "no_summoned_party_absence_stated_nothing_summoned"
		"no_beneficiary":
			return "no_summons_beneficiary_absence_stated_nothing_summoned"
		"no_trigger":
			return "no_summons_trigger_absence_stated_nothing_summoned"
		"no_scope":
			return "no_summons_scope_absence_stated_never_summoned"
		"no_deadline":
			return "no_summons_deadline_absence_stated_never_expired"
		"no_excuse_rule":
			return "no_excuse_rule_absence_stated_never_excused"
		"no_display_rule":
			return "no_summons_display_rule_absence_stated_never_shown"
		"no_summons":
			return "no_summons_surface_row_stated_never_unsummoned"
	return "refused"
static func variant_state(variant: String) -> String:
	match variant:
		"unsummoned":
			return "unsummoned_stated_never_issued"
		"issued":
			return "issued_stated_never_summoned"
		"summoned":
			return "summoned_stated_never_conditional_or_merely_issued"
		"conditional":
			return "conditional_stated_never_acknowledged_or_void"
		"acknowledged":
			return "acknowledged_stated_never_refused"
		"refused":
			return "refused_stated_never_expired"
		"expired":
			return "expired_stated_never_excused"
		"excused":
			return "excused_stated_never_void"
		"void":
			return "void_stated_never_conditional_or_no_summons"
		"no_summons":
			return "no_summons_stated_never_unsummoned"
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
		"summons_census":
			behaviour = "every surface job and workshop schedules manager order queues hauling and labour lists burrow and alert schedules seasonal and repeat entries crossed with unsummoned summoned refused transition cited and every summons form in the 70.96 tuple interim, fifty combinations forty-eight reachable two impossible printed impossible, seasonal and repeat entries print no excuse rule of their own and hauling and labour lists print no separate summoned party, unsummoned issued summoned conditional acknowledged refused expired excused void and no-summons variants distinct, absence stated never blank, no-summons row explicit never unsummoned"
		"summons_tuple":
			behaviour = "the full 70.96 summons tuple prints per row interim citing template restating none, summoned subject summoner summoned party summons beneficiary summons trigger summons scope summons deadline excuse rule display rule recording, subjects individual scheduled job order entry queue figure labour record standing schedule list, summoners manager designation order or job list schedule category, summoned party named separately from summoned subject where rowed and beneficiaries original workshop schedule designation repeat state exactly as rowed, neighbours nomination registration attestation custody waiver ratification delegation guarantee commitment consent reciprocity reward sanction exemption appeal authority obligation identity failure absence signalling cited by label, absent fields stated, variants distinct"
		"summons_rule":
			behaviour = "summons rows state interim what subject is summoned by which summoner naming which summoned party for which beneficiary on which trigger within which scope and what deadline and excuse rule decide unsummoned issued summoned conditional acknowledged refused expired excused void, summoned only where rowed never display accident or unrowed summoner party or beneficiary, re-summons renewal transfer to another summoner or summoned party, removal unavailability of summoner summoned party beneficiary summoned subject and binding later cases stated, genuine necromancer summons worldgen token election mandate announcements manager binds heap-capped auction strict priority manager precedence printed"
		"refusal_expiry_boundary":
			behaviour = "refusal expiry excuse void rows state interim trigger and refused rather than expired expired rather than excused excused rather than void acknowledged rather than conditional summoned rather than merely issued, no invented classic condition, unsummoned and no-summons proceed unsummoned exactly as stated, unsummoned apart from issued no-summons apart from void, boundary absences stated, save load transfer preserve tuple or recomputation point, expired never returns merely unsummoned where none rowed"
		"hazard_labelling":
			behaviour = "hazard rows explicit interim, void shown acknowledged while second silently shares summoned party and expired returning merely unsummoned after save load where no unsummoned rowed and unrowed summoner beneficiary scope or deadline and summons outcome invented and void as merely conditional excused as no-summons no-summons as unsummoned ruled repaired candidate project-chosen non-classic, genuine announcement binds printed not ruled away"
		"summons_surface":
			behaviour = "each row states subject summoner summoned party beneficiary trigger scope deadline excuse rule display recording full 70.96 tuple and variant interim, void distinguishable from conditional excused from no-summons no-summons from unsummoned, unknown shows unknown, no surface presents interim as classic"
	return {"ok": true, "classic": false, "reachable": true, "summons_census": "summons census interim, five surfaces ten forms forty-eight reachable two impossible, none classic", "summons_tuple": "summons tuple interim citing 70.96, none classic", "summons_rule": "summons interim rowed summoner only, none classic", "refusal_expiry_boundary": "refusal expiry interim, void never merely conditional, none classic", "hazard_labelling": "hazard labelling interim repaired, none classic", "summons_surface": "summons surface interim unknown never summoned, none classic", "persistence": "persistence interim tuple carried save load transfer re-judged load, never unrowed summoner party beneficiary trigger scope deadline excuse rule invented void as conditional excused as no-summons no-summons as unsummoned", "unknown_surface": "unknown surface interim represented unknown never summoned unsummoned or classic", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(a: bool, b: bool, c: bool, d: bool, e: bool, f: bool, g: bool, h: bool) -> Dictionary:
	var flags: Array = []
	if a: flags.append("void shown acknowledged second shares summoned party")
	if b: flags.append("expired returned unsummoned after reload none rowed")
	if c: flags.append("summoned by unrowed summoner for unrowed beneficiary")
	if d: flags.append("summoned beyond unrowed scope or deadline")
	if e: flags.append("summons outcome invented contrary to rows")
	if f: flags.append("void presented as merely conditional")
	if g: flags.append("excused presented as no-summons")
	if h: flags.append("no-summons collapsed into unsummoned")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in SUMMONS_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "summons_forms": SUMMONS_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * SUMMONS_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * SUMMONS_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 8, "unevidenced": 10, "label": LABEL, "verify": VERIFY}
