class_name OrderAcceptance
extends RefCounted
## Prompt 14.33 sole owner: order
## acceptance, binding moment, paused
## issuance and retraction scope.
## Cites 14.29 decision phase, 14.30
## re-decision cadence, 14.31 equal-priority
## breakers, 14.32 budget deferral, 14.8
## input quantisation and pause preemption,
## 14.23 held-key repeat, 12.44 threat
## response, 12.45 mood stack, 12.46
## cancellation agency, 16.11 intent fields,
## 12.39 cancellation reporting; none
## restated. Agency register and preemption
## legs cite 140.12 and 88.8, arbitration
## matrix 177.12, ladder and register
## 218.47 and 284.33, cadence register
## 286.14, intent record and ladder 379.5
## and 373.8; never restated. No live
## consumers rewired, no screen changed.
## Genuine evidence first: genuine 0.47.05
## interface text evidences the order binds
## themselves, D_DESIGNATE, D_SQUADS_MOVE,
## D_SQUADS_KILL, D_SQUADS_CANCEL_ORDER,
## D_SQUADS_ALERT, D_BURROWS, D_JOBLIST,
## BUILDJOB_CANCEL, BUILDJOB_SUSPEND,
## UNITJOB_REMOVE_CRE and UNITVIEW_GEN_LABOR,
## and announcements carry MUST_UNRETRACT_FIRST;
## classic surfaces show designation verbs
## and priority, standing orders superseded
## by negative preferences, and Inactive and
## No Job job states with Remove Worker,
## Suspend Job and Cancel Job as separate
## verbs, and livestock marking per creature
## (Toggle pet availability, Slaughter, Geld).
## Zero binding-moment, acceptance-latency,
## retraction-scope or pending and refused
## indicator tokens in genuine interface,
## d_init, init and announcements text (grep
## verified; binding hits are SAVE_BINDINGS
## and LOAD_BINDINGS keybinding binds, the
## pending hit ASSIGNTRADE_PENDING, neither
## an order-acceptance rule). Classic
## order-binding latency and retraction
## scope are unpinned per order class; every
## row below candidate, interim,
## project-chosen and non-classic, PARTIAL
## naming VERIFY-199-01-F18-14-33-acceptance,
## spec VERIFY-31.8-order-acceptance,
## deadline before consumers rely on this
## insert. No pending or refused indicator
## is claimed as classic and no v50 labour
## or work-detail semantics are imported.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-199-01-F18-14-33-acceptance"
const SPEC_VERIFY := "VERIFY-31.8-order-acceptance"
const GENUINE := {"order_binds_evidenced": true, "job_retraction_verbs_separate_evidenced": true, "livestock_marking_per_creature_evidenced": true, "classic_binding_latency_evidenced": false, "classic_retraction_scope_evidenced": false, "classic_paused_issuance_evidenced": false, "pending_refused_indicator_evidenced": false, "bulk_livestock_marking_evidenced": false}
const SURFACES := ["designation", "labour_toggle", "military_order", "job_remove_worker", "job_suspend", "job_cancel", "burrow_alert_change", "livestock_marking"]
const FORMS := ["binding_moment", "paused_issuance", "same_pause_ordering", "retraction_scope", "retraction_latency", "autonomous_conflict", "feedback_surface", "assertable_surface", "unevidenced_labelling"]
const REACHABLE := {
	"designation": ["binding_moment", "paused_issuance", "same_pause_ordering", "retraction_scope", "retraction_latency", "autonomous_conflict", "feedback_surface", "assertable_surface", "unevidenced_labelling"],
	"labour_toggle": ["binding_moment", "paused_issuance", "same_pause_ordering", "retraction_scope", "retraction_latency", "autonomous_conflict", "feedback_surface", "assertable_surface", "unevidenced_labelling"],
	"military_order": ["binding_moment", "paused_issuance", "same_pause_ordering", "retraction_scope", "retraction_latency", "autonomous_conflict", "feedback_surface", "assertable_surface", "unevidenced_labelling"],
	"job_remove_worker": ["binding_moment", "paused_issuance", "same_pause_ordering", "retraction_scope", "retraction_latency", "autonomous_conflict", "feedback_surface", "assertable_surface", "unevidenced_labelling"],
	"job_suspend": ["binding_moment", "paused_issuance", "same_pause_ordering", "retraction_scope", "retraction_latency", "autonomous_conflict", "feedback_surface", "assertable_surface", "unevidenced_labelling"],
	"job_cancel": ["binding_moment", "paused_issuance", "same_pause_ordering", "retraction_scope", "retraction_latency", "autonomous_conflict", "feedback_surface", "assertable_surface", "unevidenced_labelling"],
	"burrow_alert_change": ["binding_moment", "paused_issuance", "same_pause_ordering", "retraction_scope", "retraction_latency", "autonomous_conflict", "feedback_surface", "assertable_surface", "unevidenced_labelling"],
	"livestock_marking": ["binding_moment", "paused_issuance", "same_pause_ordering", "retraction_scope", "retraction_latency", "autonomous_conflict", "feedback_surface", "assertable_surface", "unevidenced_labelling"],
}
const HAZARDS := {
	"order_class_without_binding_moment": "repaired interim",
	"retraction_strands_in_flight_intent": "repaired interim",
	"paused_orders_bind_screen_dependent_order": "repaired interim",
	"refused_order_presents_as_obeyed": "repaired interim",
	"job_retraction_collapsed_one_class": "repaired interim",
	"screen_private_acceptance_latency": "repaired interim",
}
## Interim binding moment, project-chosen in
## frames citing 14.29 decision phase and
## the 14.29 one-frame player-order latency
## boundary restated none: an order issued
## in frame N binds at the input phase of
## frame N+1 for idle deciders; mid-job
## deciders observe it at their next decision
## point citing 14.30 cadence; mood and
## threat stacks may refuse under their
## owners. Latest observation is bounded,
## never open-ended.
static func binding_frame(issued_frame: int) -> int:
	return issued_frame + 1
static func observes(order_class: String, target_state: String) -> String:
	if not SURFACES.has(order_class):
		return ""
	match target_state:
		"idle":
			return "binding_frame_input_phase"
		"mid_job":
			return "next_decision_point"
		"in_mood":
			return "refused_by_mood_stack"
		"under_military_orders":
			return "next_decision_point_unless_military_order"
	return ""
## Interim paused issuance, project-chosen:
## orders issued while paused are pre-decided
## in issuance order and bind at the input
## phase of the first unpaused frame, never
## queued behind decisions pending at pause
## and never in screen-dependent order. An
## order and its own retraction in one pause
## net to no binding if retraction precedes
## unpause. Pending state is observable on
## the interim feedback surface only.
static func paused_verdict(order_class: String) -> String:
	if not SURFACES.has(order_class):
		return ""
	return "pre_decided_issuance_order_first_unpaused_frame"
static func same_pause_net(issued_then_retracted: bool) -> String:
	if issued_then_retracted:
		return "never_binds"
	return "binds_first_unpaused_frame"
## Interim retraction scope per class,
## project-chosen citing 12.46 cancellation
## agency restated none: designation,
## military and job cancel recall in-flight
## intent at the next decision point with
## partial work and carried materials
## handed to 12.46; remove worker releases
## the worker immediately and leaves the job
## standing; suspend freezes future takes
## and pauses in-flight work in place;
## labour, burrow and livestock changes
## affect future takes only. Retraction
## binds at the same one-frame latency as
## issuance interim, no distinct latency.
static func retraction_scope(order_class: String) -> String:
	match order_class:
		"designation", "military_order", "job_cancel":
			return "recall_in_flight_next_decision_point"
		"job_remove_worker":
			return "release_worker_immediately_job_stands"
		"job_suspend":
			return "freeze_future_takes_pause_in_flight"
		"labour_toggle", "burrow_alert_change", "livestock_marking":
			return "future_takes_only"
	return ""
static func retraction_latency_frames(order_class: String) -> int:
	if not SURFACES.has(order_class):
		return -1
	return 1
## Interim conflict verdict, project-chosen
## citing owning stacks restated none: mood
## under 12.45 and threat response under
## 12.44 may refuse, need interrupt defers
## to its next decision point, equal-priority
## residues break only under 14.31. A refused
## order is never presented as obeyed.
static func conflict_verdict(stack: String) -> String:
	match stack:
		"mood", "threat_response":
			return "may_refuse_named_stack"
		"need_interrupt":
			return "defer_next_decision_point"
		"equal_priority":
			return "break_under_14_31"
	return ""
## Interim feedback states, project-chosen
## and labelled non-classic: pending,
## obeyed, refused and retracted are four
## distinct states, job retraction verbs
## stated separately, no classic string
## claimed and no pending or refused
## indicator claimed as classic.
static func feedback_state(state: String) -> String:
	match state:
		"pending", "obeyed", "refused", "retracted_recalled", "retracted_left_standing":
			return "interim_" + state
	return ""
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"binding_moment":
				behaviour = "binding tick and decision phase printed per order class interim citing 14.29 phase and the one-frame player-order latency boundary restating neither, earliest observation the input phase of the frame after issuance for idle deciders and latest observation bounded at the next decision point citing 14.30, target states idle mid-job in a mood and under military orders each their own row, an order class with no binding moment incomplete, no latency baked in as classic fact"
			"paused_issuance":
				behaviour = "paused issuance ruled per order class interim, orders pre-decided in issuance order binding at the first unpaused decision phase never queued behind decisions pending at pause nor held to each decider cadence point, pending state observable before unpausing only on the project-chosen interim feedback surface, pause preemption mechanics citing 14.8 and held-key repeat citing 14.23 restating neither"
			"same_pause_ordering":
				behaviour = "ordering among several orders issued during one pause printed interim as issuance order for every screen, an order and its own retraction in the same pause netting to never binding when retraction precedes unpause, paused orders binding in screen-dependent order a defect"
			"retraction_scope":
				behaviour = "retraction scope ruled per order class interim citing 12.46 cancellation agency and retry ownership restated none, designation military and job cancel recalling in-flight intent at a stated decision point with partial work carried materials and travelling units handed to 12.46, remove worker releasing the worker and leaving the job standing, suspend freezing future takes and pausing in-flight work, labour burrow and livestock affecting future takes only, retraction silently stranding in-flight intent with no printed row a defect, job retraction split per verb remove worker suspend cancel never collapsed"
			"retraction_latency":
				behaviour = "retraction binding latency printed interim equal to issuance at one frame with no distinct retraction latency, a retracted order never observable as still binding past that boundary, latency candidate project-chosen non-classic while classic retraction scope is unpinned"
			"autonomous_conflict":
				behaviour = "conflict with autonomous intent printed interim citing owning stacks restating none, mood under 12.45 and threat response under 12.44 may refuse, need interrupt defers to its next decision point, equal-priority residues break only under 14.31, the player never left believing an order bound when a stack row refused it"
			"feedback_surface":
				behaviour = "project-chosen interim feedback printed per order class labelled non-classic, pending binding-and-obeyed binding-but-refused-by-named-stack and retracted with in-flight intent recalled or left standing four distinct states with remove worker suspend and cancel stated separately, citing 16.11 intent fields and 12.39 cancellation reporting restating neither, no pending or refused indicator claimed as classic, classic surfaces showing designation verbs and priority standing orders superseded by negative preferences and Inactive and No Job job states, identical feedback for obeyed and refused failing"
			"assertable_surface":
				behaviour = "assertable surface printed interim, deciders obey from exactly the stated frame and phase paused and unpaused with deciders idle mid-job and in a mood, same-pause orderings resolve as printed and retracted in-flight intent follows its row, livestock marking seeded per creature with any bulk-marking row project-chosen labelled non-classic, job retraction seeded separately per verb"
			"unevidenced_labelling":
				behaviour = "every binding paused-issuance retraction conflict and feedback row prints candidate interim project-chosen non-classic, genuine pins only the order binds themselves separate job-retraction verbs per-creature livestock marking and classic designation standing-order and job-state surfaces, zero binding-moment acceptance-latency retraction-scope or pending-refused indicator evidence, no row described as classic until staged genuine evidence discharges VERIFY-31.8-order-acceptance, no v50 labour or work-detail semantics imported"
	return {"ok": true, "classic": false, "reachable": reachable, "binding_moment": "binding moment interim as rowed, one frame, none classic", "paused_issuance": "paused issuance interim as rowed, pre-decided, none classic", "same_pause_ordering": "same-pause ordering interim as rowed, issuance order, none classic", "retraction_scope": "retraction scope interim as rowed, 12.46 cited, none classic", "retraction_latency": "retraction latency interim as rowed, one frame, none classic", "autonomous_conflict": "autonomous conflict interim as rowed, stacks cited, none classic", "feedback_surface": "feedback surface interim as rowed, four states distinct, none classic", "assertable_surface": "assertable surface interim as rowed, none classic", "unevidenced_labelling": "unevidenced labelling interim as rowed, none classic", "persistence": "persistence interim, pending and binding orders survive save and load with issuance order and binding frame unchanged citing their persistence owner, a pending order never silently dropped or bound early by loading", "unknown_class": "unknown class interim, unknown represented unknown, never shown as rowed or classic, an unrowed order class gets no invented binding moment", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(order_class_without_binding_moment: bool, retraction_strands_in_flight_intent: bool, paused_orders_bind_screen_dependent_order: bool, refused_order_presents_as_obeyed: bool, job_retraction_collapsed_one_class: bool, screen_private_acceptance_latency: bool) -> Dictionary:
	var flags: Array = []
	if order_class_without_binding_moment:
		flags.append("order class with no binding moment")
	if retraction_strands_in_flight_intent:
		flags.append("retraction silently stranding in-flight intent")
	if paused_orders_bind_screen_dependent_order:
		flags.append("paused orders binding in screen-dependent order")
	if refused_order_presents_as_obeyed:
		flags.append("refused order presenting as obeyed")
	if job_retraction_collapsed_one_class:
		flags.append("job retraction collapsed into one class")
	if screen_private_acceptance_latency:
		flags.append("screen inventing a private acceptance latency")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 3, "unevidenced": 5, "label": LABEL, "verify": VERIFY}
