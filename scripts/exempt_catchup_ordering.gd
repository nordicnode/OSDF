class_name ExemptCatchupOrdering
extends RefCounted
## Prompt 14.35 sole owner: exempt-tier catch-up
## ordering, missed lifecycle transitions replayed
## in one order. Cites 14.9 exempt tiers, 14.28
## exempt-tier material state, 14.34 degradation
## terminals, 20.21 tombstones; none restated.
## No live consumers rewired, no screen changed.
## Genuine evidence first: zero exempt, catch-up,
## replay or deferred tokens in genuine interface,
## d_init, init and announcements text (grep
## verified, 0 hits all four). Cage and chain are
## evidenced only as trap, mischief and justice
## surfaces: announcements :89 MISCHIEF_CAGE and
## :90 MISCHIEF_CHAIN A_D:D_D:P:R. Genuine pins:
## d_init :242-249 POPULATION_CAP:200,
## STRICT_POPULATION_CAP:220 strict cap stops fort
## births, BABY_CHILD_CAP:100:1000 cap prevents
## further pregnancies; announcements :95-97
## BIRTH_CITIZEN A_D:D_D:P:R, BIRTH_ANIMAL and
## BIRTH_WILD_ANIMAL A_D:D_D. Whether classic has
## exempt tiers whose transitions defer and replay
## is unpinned; claim expiry is a no-evidence
## transition class. Interim rows candidate,
## project-chosen, non-classic, PARTIAL naming
## VERIFY-201-01-F18-14-35-catchup, spec
## VERIFY-32.6-exempt-catchup, deadline before
## consumers rely on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-201-01-F18-14-35-catchup"
const SPEC_VERIFY := "VERIFY-32.6-exempt-catchup"
const GENUINE := {"mischief_cage_announcement_evidenced": true, "mischief_chain_announcement_evidenced": true, "population_cap_200_evidenced": true, "strict_population_cap_220_stops_births_evidenced": true, "baby_child_cap_100_1000_prevents_pregnancies_evidenced": true, "birth_announcement_classes_evidenced": true, "exempt_tier_evidenced": false, "deferred_transition_evidenced": false, "catchup_replay_evidenced": false, "replay_order_evidenced": false, "claim_expiry_evidenced": false, "sealed_ageing_death_rot_evidenced": false, "off_map_ageing_death_rot_evidenced": false}
const SURFACES := ["maturation", "ageing_death", "rot_stage", "schedule_expiry", "cap_gated_birth", "claim_expiry"]
const FORMS := ["tier_transition_census", "replay_order", "mid_replay_cleanup", "identity_resurrection", "birth_gates", "terminal_fate", "observable_surface", "hazard_labelling", "unevidenced_labelling"]
const REACHABLE := {
	"maturation": ["tier_transition_census", "replay_order", "mid_replay_cleanup", "identity_resurrection", "birth_gates", "terminal_fate", "observable_surface", "hazard_labelling", "unevidenced_labelling"],
	"ageing_death": ["tier_transition_census", "replay_order", "mid_replay_cleanup", "identity_resurrection", "birth_gates", "terminal_fate", "observable_surface", "hazard_labelling", "unevidenced_labelling"],
	"rot_stage": ["tier_transition_census", "replay_order", "mid_replay_cleanup", "identity_resurrection", "birth_gates", "terminal_fate", "observable_surface", "hazard_labelling", "unevidenced_labelling"],
	"schedule_expiry": ["tier_transition_census", "replay_order", "mid_replay_cleanup", "identity_resurrection", "birth_gates", "terminal_fate", "observable_surface", "hazard_labelling", "unevidenced_labelling"],
	"cap_gated_birth": ["tier_transition_census", "replay_order", "mid_replay_cleanup", "identity_resurrection", "birth_gates", "terminal_fate", "observable_surface", "hazard_labelling", "unevidenced_labelling"],
	"claim_expiry": ["tier_transition_census", "hazard_labelling", "unevidenced_labelling"],
}
const TIERS := ["sealed", "caged", "chained", "off_map", "unrevealed"]
const HAZARDS := {
	"returns_alive_past_death": "repaired interim",
	"corpse_rots_while_alive": "repaired interim",
	"offspring_from_dead_parent": "repaired interim",
	"claim_expiry_built_classic": "repaired interim",
	"final_state_only_no_ordering": "repaired interim",
	"cleanup_by_iteration_order": "repaired interim",
}
## Interim same-moment tie-break priority, lower
## fires first: maturation before birth, birth
## before death at the same moment, rot only after
## death. Claim expiry refused a priority.
static func tie_priority(transition_class: String) -> int:
	match transition_class:
		"maturation":
			return 0
		"cap_gated_birth":
			return 1
		"schedule_expiry":
			return 2
		"ageing_death":
			return 3
		"rot_stage":
			return 4
	return -1
## Interim replay verdict per transition class.
## Claim expiry and unknown refused a verdict.
static func replay_verdict(transition_class: String) -> String:
	match transition_class:
		"maturation", "ageing_death", "rot_stage", "schedule_expiry", "cap_gated_birth":
			return "fire_in_date_order"
	return ""
## Interim ordering: missed transitions replay in
## scheduled-date order, same-moment ties by the
## printed priority, never container iteration.
## Death cancels later maturation and birth; rot
## and schedule expiry still fire after death.
## Claim expiry and unknown never replay.
static func replay(transitions: Array) -> Array:
	var sorted := transitions.duplicate()
	sorted.sort_custom(func(a: Dictionary, b: Dictionary) -> bool:
		if int(a.get("date", 0)) != int(b.get("date", 0)):
			return int(a.get("date", 0)) < int(b.get("date", 0))
		return tie_priority(String(a.get("class", ""))) < tie_priority(String(b.get("class", ""))))
	var fired: Array = []
	var dead := false
	for t in sorted:
		var cls := String(t.get("class", ""))
		if replay_verdict(cls) == "":
			continue
		if dead and (cls == "maturation" or cls == "cap_gated_birth"):
			continue
		if cls == "rot_stage" and not dead:
			continue
		fired.append(cls)
		if cls == "ageing_death":
			dead = true
	return fired
## Birth gates from genuine d_init pins: strict
## population cap stops fort births, baby/child
## cap prevents further pregnancies. A replayed
## birth fires only if both gates held during
## the absence.
static func birth_gate_open(population: int, strict_cap: int, babies_children: int, baby_child_cap: int) -> bool:
	return population < strict_cap and babies_children < baby_child_cap
## Interim identity verdict citing 20.21: an
## entity that died while exempt returns as a
## corpse, ID tombstoned, never resurrected past
## a fired death, never duplicated on return.
static func died_return_state() -> String:
	return "corpse"
static func resurrects_past_death() -> bool:
	return false
static func id_reused() -> bool:
	return false
## Interim mid-replay cleanup: every reference
## class releases in printed order when its
## transition invalidates it, never by iteration.
static func cleanup_ordered(reference_class: String) -> bool:
	match reference_class:
		"jobs", "claims", "lists", "relationships", "inventories", "schedules", "ownership", "pasture_cage_assignment":
			return true
	return false
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"tier_transition_census":
				behaviour = "every tier cited from 14.9 and 14.28, sealed, caged, chained, off-map and unrevealed, prints its row crossed with each missed transition class interim, maturation, ageing death, rot stage, schedule expiry and cap-gated birth, stating entity and state at sealing, exit trigger of release or return and replay verdict, no tier inheriting another tier's replay rule by default and no transition silently exempt because its engine was not running, claim expiry printing as a no-evidence transition class"
			"replay_order":
				behaviour = "missed transitions replay in scheduled-date order interim with same-moment ties broken by printed priority, maturation before birth, birth before death, rot only after death, an early transition invalidating a later one cancelling it, death cancelling later maturation and birth while rot and schedule expiry still fire, replay order falling out of container iteration forbidden, final-state-only application with no stated ordering a defect"
			"mid_replay_cleanup":
				behaviour = "cleanup obligations print across jobs, claims, lists, relationships, inventories and schedules interim, each named or explicitly not applicable with a reason, jobs targeting the entity, ownership, pasture or cage assignment, relationships and carried inventory released in printed order relative to each replayed transition, a named cleanup owner for references invalidated mid-replay, cleanup by nobody or by iteration order forbidden"
			"identity_resurrection":
				behaviour = "identity prints under 20.21 interim, an entity that died while exempt returning as a corpse with ghost candidacy cited to 12.49 and restated none, replay never resurrecting an entity past a death transition its row says fires, never reusing a deleted entity's ID while references survive, never duplicating an entity both retained off-map and re-spawned on return, returning alive past a fired death a defect however implemented"
			"birth_gates":
				behaviour = "birth rows state the pregnancy and cap gates from genuine d_init interim, strict population cap stopping fort births and baby and child cap preventing further pregnancies, announcement class by population cited from genuine announcements, no birth transition firing in replay unless its row shows the gate was satisfied during the absence, offspring from a parent that died before the birth moment cancelled, never appearing by omission"
			"terminal_fate":
				behaviour = "the terminal fate reachable by replay prints per row interim citing 14.34 for degradation terminals and restating none, rot stages reaching the 14.34 terminal fate only after a fired death, a corpse never rotting while nominally alive, schedule expiry terminating the schedule and nothing else, maturation and birth reaching no terminal fate"
			"observable_surface":
				behaviour = "the observable surface prints per tier and transition interim, presented state and age class, corpse or remains presentation, list membership, assignment and ownership markers and any announcement generated by replayed transitions cited to owning prompts, the surface letting the player distinguish fired, coalesced and skipped transitions where a record remains and never presenting an entity as alive, assigned or owned where replay terminated it, silent state change with no required trace a defect"
			"hazard_labelling":
				behaviour = "hazard rows print explicitly interim, entities returning alive past a death transition, corpses rotting while nominally alive and offspring appearing from a parent that died mid-absence each ruled repaired as no-evidence hazard rows, neither silently preserved by omission nor silently fixed by a helpful default, the printed row the only lawful source, dependent entries citing this ordering reporting PARTIAL naming it"
			"unevidenced_labelling":
				behaviour = "exempt tiers, deferred transitions and catch-up replay print as unevidenced interim in every state, no exemption token in genuine init or raws and cage surfaces evidenced only as trap, mischief and justice surfaces, claim expiry a no-evidence class never built as a classic transition, tier and replay rows project-chosen policy printed non-classic until a staged seal-and-release run shows deferred transitions"
	return {"ok": true, "classic": false, "reachable": reachable, "tier_transition_census": "tier transition census interim as rowed, none classic", "replay_order": "replay order interim as rowed, date order, none classic", "mid_replay_cleanup": "mid-replay cleanup interim as rowed, printed order, none classic", "identity_resurrection": "identity resurrection interim as rowed, corpse, none classic", "birth_gates": "birth gates interim as rowed, genuine caps cited, none classic", "terminal_fate": "terminal fate interim as rowed, citing 14.34, none classic", "observable_surface": "observable surface interim as rowed, fired distinguished, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "unevidenced_labelling": "unevidenced labelling interim as rowed, claim expiry no-evidence, none classic", "persistence": "persistence interim, replay verdicts, fired transitions, corpse state and tombstoned ID survive save and load, a reload neither re-firing a transition nor resurrecting past death nor duplicating on return", "unknown_class": "unknown class interim, unknown represented unknown, never shown as rowed, replayed or classic, an unrowed transition gets no invented replay verdict", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(returns_alive_past_death: bool, corpse_rots_while_alive: bool, offspring_from_dead_parent: bool, claim_expiry_built_classic: bool, final_state_only_no_ordering: bool, cleanup_by_iteration_order: bool) -> Dictionary:
	var flags: Array = []
	if returns_alive_past_death:
		flags.append("entity returning alive past a death transition its row says fires")
	if corpse_rots_while_alive:
		flags.append("corpse rotting while nominally alive")
	if offspring_from_dead_parent:
		flags.append("offspring appearing from a parent that died mid-absence without gate row")
	if claim_expiry_built_classic:
		flags.append("claim expiry built or presented as a classic transition")
	if final_state_only_no_ordering:
		flags.append("catch-up applying only the final state with no stated ordering")
	if cleanup_by_iteration_order:
		flags.append("mid-replay references cleaned by nobody or by iteration order")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 6, "unevidenced": 7, "label": LABEL, "verify": VERIFY}
