class_name SchedulerAuthorityForms
extends RefCounted
## Prompt 14.58 sole owner: interim
## scheduler authority forms, who
## may create/cancel/reprioritise
## jobs, manager-order authority
## and worker refusal. Cites host
## 14.57, neighbours 14.46/14.47,
## template 70.47, registers
## 140.32/444.29 by label; none
## restated. No live consumers
## rewired, no screen changed, so
## no visual debt is created.
## Genuine evidence first: research
## R1 (2026-12-20) pins manager
## work orders validated in office
## before tasks reach workshops,
## workshop profiles restricting
## named workers and skill range,
## profiles persisting if the
## manager dies, labour enabled as
## a hard gate, and workers
## cancelling for needs with
## thresholds. Shipped interface
## pins D_JOBLIST and BUILDJOB
## add/cancel/promote/now/repeat/
## suspend/workshop-profile binds;
## announcements pin CANCEL_JOB,
## NEW_MANDATE, NEW_WORK_MANDATE
## and MANDATE_ENDS, all A_D:D_D.
## Zero authority, delegation,
## revocation, refusal or contested
## vocabulary in genuine interface,
## d_init, init and announcements
## text (grep verified 2026-12-20).
## No classic authority holder,
## source, scope, grant, delegation,
## revocation, contested-control,
## override, refusal or transfer
## rule evidenced.
## Interim rows candidate,
## project-chosen, non-classic,
## PARTIAL naming
## VERIFY-231-01-F18-14-58-authority,
## spec VERIFY-52.20-14-58-authority,
## deadline before consumers rely
## on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-231-01-F18-14-58-authority"
const SPEC_VERIFY := "VERIFY-52.20-14-58-authority"
const GENUINE := {"manager_validates_orders_evidenced": true, "workshop_profile_restricts_evidenced": true, "profile_persists_manager_death_evidenced": true, "labour_hard_gate_evidenced": true, "worker_cancels_for_needs_evidenced": true, "buildjob_cancel_promote_now_repeat_suspend_binds_evidenced": true, "cancel_job_mandate_announcements_evidenced": true, "authority_holder_evidenced": false, "delegation_revocation_evidenced": false, "contested_control_evidenced": false, "override_refusal_evidenced": false, "transfer_on_death_evidenced": false, "forbidden_toggle_authority_evidenced": false}
const SURFACES := ["job_creation_assignment", "hauling", "workshop_jobs", "cancellations"]
const AUTHORITY_FORMS := ["holder_source_scope", "grant_delegation_revocation", "contested_control", "override_refusal", "transfer_death_appointment_absence", "player_simulation_boundary", "forbidden_allowed_toggles"]
const FORMS := ["authority_census", "authority_tuple", "creation_and_hauling", "workshop_and_cancellation", "hazard_labelling", "feedback_surface"]
const VARIANTS := ["granted", "delegated", "revoked", "contested", "overridden", "refused", "expired", "no_authority"]
static func reachable(surface: String, authority_form: String) -> bool:
	if not SURFACES.has(surface) or not AUTHORITY_FORMS.has(authority_form):
		return false
	if surface == "cancellations" and authority_form == "forbidden_allowed_toggles":
		return false
	if surface == "cancellations" and authority_form == "transfer_death_appointment_absence":
		return false
	return true
const HAZARDS := {
	"job_created_cancelled_reprioritised_by_unrowed_actor": "repaired interim",
	"manager_and_designation_contesting_one_worker_by_accident": "repaired interim",
	"worker_refusal_silently_overridden": "repaired interim",
	"revoked_or_expired_delegation_still_acting": "repaired interim",
	"unknown_holder_shown_authorised": "repaired interim",
	"granted_shown_delegated_or_revoked_shown_expired": "repaired interim",
}
## Interim creation authority: a
## player designation, a manager
## order and a simulation job are
## three distinct granted sources
## with distinct scopes; no source
## is no-authority in words, never
## assumed player-issued; an
## unrowed actor is refused.
static func creation_authority(source: String) -> String:
	match source:
		"player_designation":
			return "granted_player_scope"
		"manager_order":
			return "granted_manager_scope"
		"simulation_generated":
			return "granted_simulation_scope"
		"none":
			return "no_authority"
		"unknown":
			return "unknown_holder_not_authorised"
	return "refused_unrowed_actor"
## Interim act permission: granted
## and in-scope delegated holders
## may create, cancel or
## reprioritise; revoked, expired
## and no-authority holders may
## not, each stated distinctly;
## contested holds, overridden is
## refused, unknown never acts.
static func act_permission(holder_state: String, act: String) -> String:
	if not ["create", "cancel", "reprioritise", "suspend", "repeat"].has(act):
		return "refused"
	match holder_state:
		"granted":
			return "act_allowed_granted"
		"delegated":
			return "act_allowed_delegated"
		"revoked":
			return "act_refused_revoked"
		"expired":
			return "act_refused_expired"
		"no_authority":
			return "act_refused_no_authority"
		"contested":
			return "act_held_contested"
		"overridden":
			return "act_refused_overridden"
		"unknown":
			return "unknown_not_authorised"
	return "refused"
## Interim delegation lifetime: a
## delegation acts strictly before
## its expiry tick and is expired
## at or after it; revocation is
## its own state at any tick,
## never shown as expiry.
static func delegation_state(revoked: bool, tick: int, expiry_tick: int) -> String:
	if tick < 0 or expiry_tick < 0:
		return "refused"
	if revoked:
		return "revoked"
	if tick >= expiry_tick:
		return "expired"
	return "delegated_active"
## Interim contested control: one
## stated precedence, player over
## manager over simulation, so
## contest never resolves by
## ordering accident; equal rank
## holds contested for a stated
## decision, never silently wins.
static func contested_control(first: String, second: String) -> String:
	var rank := {"player_designation": 3, "manager_order": 2, "simulation_generated": 1}
	if not rank.has(first) or not rank.has(second):
		return "refused"
	if rank[first] == rank[second]:
		return "contested_held_equal_rank"
	return "contested_" + (first if rank[first] > rank[second] else second) + "_wins"
## Interim worker refusal: needs,
## mood and incapacity refusals
## surface and are never silently
## overridden by player or
## manager; a mere preference is
## no refusal right and the job
## continues, stated distinctly.
static func worker_refusal(reason: String) -> String:
	match reason:
		"hunger", "thirst", "drowsiness", "strange_mood", "incapacitated", "tantrum":
			return "refusal_surfaced_not_overridden"
		"preference":
			return "no_refusal_right_job_continues"
		"unknown":
			return "unknown_refusal_surfaced"
	return "refused"
static func override_attempt(actor: String, reason: String) -> String:
	if not ["player_designation", "manager_order", "simulation_generated"].has(actor):
		return "refused"
	if worker_refusal(reason) == "refusal_surfaced_not_overridden":
		return "override_refused_refusal_stands"
	if worker_refusal(reason) == "no_refusal_right_job_continues":
		return "no_override_needed"
	return "refused"
## Interim transfer: manager
## authority passes to the
## successor office holder on
## death, appointment or absence,
## as profiles persist genuine;
## player and simulation authority
## do not transfer; a personal
## delegation ends with its holder;
## unknown stays unknown.
static func transfer(source: String, event: String) -> String:
	if not ["death", "appointment", "absence", "none"].has(event):
		return "refused"
	match source:
		"manager_order":
			return "transfers_to_successor_office" if event != "none" else "held_by_office"
		"player_designation":
			return "player_authority_never_transfers"
		"simulation_generated":
			return "simulation_authority_never_transfers"
		"delegated_personal":
			return "delegation_ends_with_holder" if event == "death" else "delegation_held"
		"unknown":
			return "unknown_holder_not_authorised"
	return "refused"
## Interim forbidden toggle: only
## the player forbids or allows
## goods; manager, simulation and
## worker toggles are refused, so
## hauling authority over claimed
## or forbidden goods is explicit.
static func forbidden_toggle(actor: String, toggle: String) -> String:
	if not ["forbid", "allow"].has(toggle):
		return "refused"
	if actor == "player_designation":
		return "toggle_granted_player"
	if ["manager_order", "simulation_generated", "worker"].has(actor):
		return "toggle_refused_no_authority"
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
		"authority_census":
			behaviour = "every surface job creation and assignment hauling workshop jobs and cancellations crossed with every authority form holder source scope grant delegation revocation contested control override refusal transfer on death appointment absence player-versus-simulation boundary and forbidden allowed toggles as authority acts interim, twenty-eight combinations twenty-six reachable two impossible printed impossible, a cancellation is not a toggle and a cancelled job authority does not transfer so those are impossible there, granted delegated revoked contested overridden refused expired and no-authority variants kept distinct, no row inherits another fields"
		"authority_tuple":
			behaviour = "the full 70.47 authority tuple prints per row interim citing the template and restating none, authority site and act owner holder kinds and source player office ownership delegation simulation scope and duration grant delegation revocation acts and actors contested-control resolution override and refusal handling and reporters transfer on death appointment absence and observers player-versus-simulation boundary forbidden allowed toggles persistence across save load retire transform transfer and mode transfer unknown and unmapped holder representation and VERIFY status per row, together with job worker workshop manager order work order designation hauling task and cancelling actor identity markers, no holder recorded no source no scope or duration no grant delegation revocation act no contested-control resolution no refusal override handling and no transfer stated in words where ruled, granted distinct from delegated revoked from expired contested from overridden refused from no-authority overridden from refused"
		"creation_and_hauling":
			behaviour = "creation rows state interim player designation manager order and simulation-generated jobs are three distinct granted sources with distinct scopes, no source is no-authority in words never assumed player-issued, an unrowed actor is refused, granted and in-scope delegated holders may create cancel or reprioritise revoked expired and no-authority holders may not each stated distinctly contested holds overridden is refused unknown never acts, a delegation acts strictly before its expiry tick expired at or after it revocation its own state never shown as expiry, genuine manager validation workshop profile and labour gate printed with these rows, hauling rows state only the player forbids or allows goods manager simulation and worker toggles refused so hauling authority over forbidden or claimed goods is explicit"
		"workshop_and_cancellation":
			behaviour = "workshop rows state interim suspend and repeat are authority acts under the same holder rules, contested control of one workshop or one worker resolves by one stated precedence player over manager over simulation never by ordering accident and equal rank holds contested for a stated decision, cancellation rows state worker refusal for hunger thirst drowsiness strange mood incapacity or tantrum surfaces and is never silently overridden by player or manager a mere preference is no refusal right and the job continues stated distinctly, manager authority transfers to the successor office holder on death appointment or absence as profiles persist genuine player and simulation authority never transfer a personal delegation ends with its holder, grant delegation revocation expiry contest override refusal and transfer are rowed change events with named actors reporters and observers, save load retire transform transfer and mode transfer preserve holder scope and duration or print the recomputation point, unknown holder unknown never authorised"
		"hazard_labelling":
			behaviour = "hazard rows print explicitly interim, jobs created cancelled or reprioritised by unrowed actors manager and designation authority contesting one worker by accident and worker refusal silently overridden each ruled repaired as candidate interim rulings labelled project-chosen and non-classic, a revoked or expired delegation still acting unknown shown authorised and granted shown delegated or revoked shown expired likewise repaired, genuine manager validation workshop profile persistence labour gate worker need cancellations job-list and build-job binds and mandate announcements printed with these rows and not ruled away, no authority form collapsed and no quirk silently preserved or fixed"
		"feedback_surface":
			behaviour = "each row states holder source scope and duration grant delegation revocation state contested-control outcome override refusal handling and transfer state interim where the row grants a surface, unrowed authority shows no invented holder grant or transfer, granted shows granted delegated shows delegated revoked shows revoked expired shows expired contested shows contested overridden shows overridden refused shows refused no-authority shows no-authority unknown shows unknown, no surface presents interim as classic granted as delegated revoked as expired contested as overridden refused as no-authority overridden as refused or unknown holder as authorised, identical rows present identical surfaces"
	return {"ok": true, "classic": false, "reachable": true, "authority_census": "authority census interim as rowed, four surfaces seven authority forms twenty-six reachable two impossible, none classic", "authority_tuple": "authority tuple interim as rowed, citing 70.47, none classic", "creation_and_hauling": "creation and hauling interim as rowed, distinct sources forbidden toggle player only, none classic", "workshop_and_cancellation": "workshop and cancellation interim as rowed, contested precedence refusal stands transfer, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "feedback_surface": "feedback surface interim as rowed, granted delegated revoked expired distinct, none classic", "persistence": "persistence interim, holder source scope duration delegation expiry contest and refusal state carried across pause save load retire transform transfer and mode transfer, never reviving a revoked or expired delegation or showing unknown as authorised", "unknown_surface": "unknown surface interim, unknown holder represented unknown, never shown as granted delegated authorised or classic, unrowed authority gets no invented holder", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(unrowed_actor: bool, contest_by_accident: bool, refusal_overridden: bool, revoked_acting: bool, unknown_authorised: bool, forms_collapsed: bool) -> Dictionary:
	var flags: Array = []
	if unrowed_actor:
		flags.append("unrowed actor acted")
	if contest_by_accident:
		flags.append("contest resolved by accident")
	if refusal_overridden:
		flags.append("refusal silently overridden")
	if revoked_acting:
		flags.append("revoked or expired delegation acting")
	if unknown_authorised:
		flags.append("unknown shown authorised")
	if forms_collapsed:
		flags.append("authority forms collapsed")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in AUTHORITY_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "authority_forms": AUTHORITY_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * AUTHORITY_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * AUTHORITY_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 7, "unevidenced": 6, "label": LABEL, "verify": VERIFY}
