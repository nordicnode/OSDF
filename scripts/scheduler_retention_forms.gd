class_name SchedulerRetentionForms
extends RefCounted
## Prompt 14.84 sole owner: interim
## scheduler retention forms,
## retained subject and source,
## kind, duration, refresh,
## forgetting, stale handling
## and display.
## Cites host 14.83, neighbours
## 14.46/14.47, template 70.73,
## registers 140.58/444.55 by
## label; none restated. No live
## consumers rewired, no screen
## changed, so no visual debt.
## Genuine evidence first: shipped
## interface pins D_JOBLIST,
## D_STOCKPILES, D_BURROWS and
## MANAGER_NEW_ORDER, so job,
## stockpile, burrow and order
## surfaces are evidenced in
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
## Zero retention, forgetting,
## stale, archive or decay
## vocabulary in genuine
## interface, d_init, init and
## announcements text (grep
## verified 2026-12-20).
## No classic scheduler retained
## subject, retention source,
## kind, duration rule, refresh
## trigger, forgetting trigger,
## stale handling, display rule
## or recording evidenced, and
## no invented classic behaviour.
## Interim rows candidate,
## project-chosen, non-classic,
## PARTIAL naming
## VERIFY-257-01-F18-14-84-retention,
## spec VERIFY-78-01-F20-14-84-retention,
## deadline before consumers rely
## on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-257-01-F18-14-84-retention"
const SPEC_VERIFY := "VERIFY-78-01-F20-14-84-retention"
const GENUINE := {"joblist_bind_evidenced": true, "stockpiles_bind_evidenced": true, "burrows_bind_evidenced": true, "manager_binds_evidenced": true, "cancel_suspended_quota_announcements_evidenced": true, "auction_heap_cap_evidenced": true, "designation_priority_strict_evidenced": true, "manager_quantity_evidenced": true, "retained_subject_evidenced": false, "retention_source_evidenced": false, "retention_kind_evidenced": false, "retention_duration_rule_evidenced": false, "refresh_trigger_evidenced": false, "forgetting_trigger_evidenced": false, "stale_handling_evidenced": false, "display_rule_evidenced": false, "retention_recording_evidenced": false}
const SURFACES := ["job_task_queues", "workshop_order_lists", "hauling_labour_assignments", "manager_order_totals", "pending_suspended_task_displays"]
const RETENTION_FORMS := ["retained_subject", "retention_source", "retention_kind", "retention_duration_rule", "refresh_trigger", "forgetting_trigger", "stale_handling", "retention_display_rule", "retention_recording"]
const FORMS := ["retention_census", "retention_tuple", "retain_refresh_rule", "stale_forget_boundary", "hazard_labelling", "retention_surface"]
const VARIANTS := ["unretained", "retained", "refreshed", "stale", "decaying", "forgotten", "expired", "archived", "no_retention"]
static func reachable(surface: String, retention_form: String) -> bool:
	if not SURFACES.has(surface) or not RETENTION_FORMS.has(retention_form):
		return false
	if surface == "manager_order_totals" and retention_form == "forgetting_trigger":
		return false
	if surface == "hauling_labour_assignments" and retention_form == "stale_handling":
		return false
	return true
const HAZARDS := {
	"expired_current_second_shares_refreshed": "repaired interim",
	"stale_archived_after_reload_no_archive": "repaired interim",
	"retained_from_unrowed_source": "repaired interim",
	"refreshed_by_unrowed_trigger": "repaired interim",
	"expiry_invented_contrary_rows": "repaired interim",
	"stale_presented_as_current": "repaired interim",
	"forgotten_presented_as_archived": "repaired interim",
	"no_retention_collapsed_into_unretained": "repaired interim",
}
## Interim retaining: a record is
## retained only from the rowed
## source with the rowed kind for
## the rowed duration; unrowed
## source, kind or duration
## refused with nothing retained,
## never by display accident.
static func retain(source_rowed: bool, kind_rowed: bool, duration_rowed: bool) -> String:
	if not source_rowed:
		return "retain_refused_no_rowed_source_nothing_retained_stated"
	if not kind_rowed:
		return "retain_refused_no_rowed_kind_nothing_retained_stated"
	if not duration_rowed:
		return "retain_refused_no_rowed_duration_nothing_retained_stated"
	return "retained_rowed_source_kind_duration_stated_never_refreshed"
## Interim refresh: only a
## retained, stale or decaying
## record refreshes, only on the
## rowed trigger; refreshed stays
## apart from retained and never
## revives forgotten or expired.
static func refresh(state: String, trigger_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not trigger_rowed:
		return "refresh_refused_no_rowed_trigger_record_held_stated_never_refreshed"
	if not ["retained", "stale", "decaying"].has(state):
		return "refresh_refused_state_" + state + "_stated_never_refreshed"
	return "refreshed_rowed_trigger_stated_never_merely_retained"
## Interim forgetting and expiry:
## forgetting only on the rowed
## trigger, expiry only where
## rowed; forgotten never
## archived, expired never
## refreshed, stale never current.
static func forget(state: String, trigger_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not trigger_rowed:
		return "forget_refused_no_rowed_trigger_record_held_stated_never_forgotten"
	if not ["retained", "refreshed", "stale", "decaying"].has(state):
		return "forget_refused_state_" + state + "_stated_never_forgotten"
	return "forgotten_rowed_trigger_stated_never_archived"
static func expire(state: String, expiry_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not expiry_rowed:
		return "expiry_refused_no_rowed_rule_record_held_stated_never_expired"
	if not ["retained", "refreshed", "stale", "decaying"].has(state):
		return "expiry_refused_state_" + state + "_stated_never_expired"
	return "expired_rowed_rule_stated_never_refreshed"
## Interim staleness: past the
## stated bound a record counts
## stale, at or under it merely
## retained; no bound rowed
## means no staleness invented.
static func staleness(age: int, bound: int, bound_rowed: bool) -> String:
	if age < 0 or bound < 0:
		return "refused"
	if not bound_rowed:
		return "staleness_refused_no_rowed_bound_record_held_stated_never_stale"
	if age > bound:
		return "stale_past_stated_bound_stated_never_current"
	return "retained_within_stated_bound_stated_never_stale"
## Interim boundary rows: absence
## of a subject, a source, a
## kind, a duration rule, a
## refresh trigger, a forgetting
## trigger or a stale handling
## rule is stated in words, never
## blank, and a surface with no
## retention prints its
## no-retention row.
static func boundary(event: String) -> String:
	match event:
		"no_subject":
			return "no_retained_subject_absence_stated_never_blank"
		"no_source":
			return "no_retention_source_absence_stated_nothing_retained"
		"no_kind":
			return "no_retention_kind_absence_stated_nothing_retained"
		"no_duration":
			return "no_duration_rule_absence_stated_nothing_retained"
		"no_refresh_trigger":
			return "no_refresh_trigger_absence_stated_never_refreshed"
		"no_forgetting_trigger":
			return "no_forgetting_trigger_absence_stated_never_forgotten"
		"no_stale_handling":
			return "no_stale_handling_absence_stated_record_held"
		"no_retention":
			return "no_retention_surface_row_stated_never_unretained"
	return "refused"
static func variant_state(variant: String) -> String:
	match variant:
		"unretained":
			return "unretained_stated_never_retained"
		"retained":
			return "retained_stated_never_refreshed"
		"refreshed":
			return "refreshed_stated_never_stale"
		"stale":
			return "stale_stated_never_decaying"
		"decaying":
			return "decaying_stated_never_forgotten"
		"forgotten":
			return "forgotten_stated_never_expired"
		"expired":
			return "expired_stated_never_archived"
		"archived":
			return "archived_stated_never_no_retention"
		"no_retention":
			return "no_retention_stated_never_unretained"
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
		"retention_census":
			behaviour = "every surface job and task queues workshop order lists hauling and labour assignments manager order totals and pending and suspended task displays crossed with every retention form in the 70.73 tuple interim, forty-five combinations forty-three reachable two impossible printed impossible, manager order totals print no forgetting trigger of their own and hauling and labour assignments print no stale handling, unretained retained refreshed stale decaying forgotten expired archived and no-retention variants kept distinct, no row inherits another fields and absence of a retained subject a retention source a retention kind a duration rule a refresh trigger a forgetting trigger or a stale handling rule is stated never blank, a surface with no retention prints its no-retention row explicitly"
		"retention_tuple":
			behaviour = "the full 70.73 retention tuple prints per row interim citing the template and restating none, retained subject retention source retention kind retention duration rule refresh trigger forgetting trigger stale handling retention display rule and retention recording, retained subjects an individual scheduled task an order entry a queue figure an assignment entry or a standing scheduler list and retention sources manager order workshop designation labour assignment or a queue state exactly as rowed, kind duration rule and refresh trigger stated exactly as rowed never blended or unnamed, neighbours signalling information provenance absence reversibility synchronisation failure scope and classification cited by label, absent fields stated in words, unretained distinct from retained retained from refreshed refreshed from stale stale from decaying decaying from forgotten forgotten from expired expired from archived archived from no-retention stale from unretained"
		"retain_refresh_rule":
			behaviour = "retaining and refresh rows state interim what subject is retained from which retention source with which retention kind for how long under which duration rule and what refresh trigger decides the record before it counts as retained or refreshed, retaining only on the rowed retention rule never by display accident or an unrowed source, refreshed or archived presentation only where rowed at its rowed kind with its rowed duration outcome, genuine job-list stockpile burrow and manager binds and the heap-capped auction with strict designation priority printed with these rows"
		"stale_forget_boundary":
			behaviour = "stale decay expiry and forgetting rows state interim the stale handling what is kept what is discarded and the point past which a further record counts as stale rather than merely unretained with no invented classic duration, forgotten and expired records are held returned prioritised merged released or left unretained exactly as stated keeping forgotten strictly apart from archived and expired strictly apart from refreshed, boundary rows state no subject no source no kind no duration no refresh trigger no forgetting trigger no stale handling and no retention in words never blank, save load transform and transfer preserve subject source kind duration refresh forgetting stale display and recording or print the recomputation point so a stale record never arrives as archived where no archive was rowed"
		"hazard_labelling":
			behaviour = "hazard rows print explicitly interim, a queue display showing a current task for a workshop whose rowed record was expired while a second workshop silently shares that refreshed record and a stale scheduler record arriving as archived after save load where no archive was rowed and a record retained from an unrowed source or refreshed by an unrowed trigger and expiry invented contrary to rows and stale presented as current and forgotten presented as archived and no-retention collapsed into unretained are ruled repaired as candidate interim rulings labelled project-chosen and non-classic, genuine cancel construction-suspended and quota-filled announcements printed with these rows and not ruled away, no retention form collapsed and no quirk silently preserved fixed or presented as classic"
		"retention_surface":
			behaviour = "each row states the subject source kind duration refresh forgetting stale handling display rule or recording flag the full 70.73 tuple and unretained retained refreshed stale decaying forgotten expired archived or no-retention state interim where the row grants a surface, stale is distinguishable from current forgotten from archived and no-retention from unretained, unrowed retention shows no invented record, unretained shows unretained retained shows retained refreshed shows refreshed stale shows stale decaying shows decaying forgotten shows forgotten expired shows expired archived shows archived no-retention shows no-retention unknown shows unknown, no surface presents interim as classic stale as current forgotten as archived or no-retention as unretained, identical rows present identical surfaces"
	return {"ok": true, "classic": false, "reachable": true, "retention_census": "retention census interim as rowed, five surfaces nine retention forms forty-three reachable two impossible, none classic", "retention_tuple": "retention tuple interim as rowed, citing 70.73, none classic", "retain_refresh_rule": "retain and refresh interim as rowed, rowed source only, none classic", "stale_forget_boundary": "stale forgetting and boundary interim as rowed, stale never current, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "retention_surface": "retention surface interim as rowed, unknown never retained, none classic", "persistence": "persistence interim, subject source kind duration refresh forgetting stale display and recording carried across pause save load retire transform transfer and re-judged on load, never unrowed source, unrowed refresh trigger, invented expiry, expired shown current, stale as archived, forgotten as archived, or no-retention as unretained", "unknown_surface": "unknown surface interim, unknown retention represented unknown, never shown as retained unretained or classic, unrowed retention gets no invented record", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(expired_current_second: bool, stale_archived_reload: bool, unrowed_source: bool, unrowed_refresh: bool, expiry_invented: bool, stale_current: bool, forgotten_archived: bool, no_retention_unretained: bool) -> Dictionary:
	var flags: Array = []
	if expired_current_second:
		flags.append("expired shown current second shares refreshed")
	if stale_archived_reload:
		flags.append("stale arrived archived after reload no archive rowed")
	if unrowed_source:
		flags.append("retained from unrowed source")
	if unrowed_refresh:
		flags.append("refreshed by unrowed trigger")
	if expiry_invented:
		flags.append("expiry invented contrary to rows")
	if stale_current:
		flags.append("stale presented as current")
	if forgotten_archived:
		flags.append("forgotten presented as archived")
	if no_retention_unretained:
		flags.append("no-retention collapsed into unretained")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in RETENTION_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "retention_forms": RETENTION_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * RETENTION_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * RETENTION_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 8, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
