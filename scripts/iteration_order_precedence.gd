class_name IterationOrderPrecedence
extends RefCounted
## Prompt 14.40 sole owner: iteration order as a
## silent precedence rule for same-tick entity
## claims; claims are collected then resolved by
## a printed breaker, never by whichever
## container happened to be walked first. Cites
## 14.5 RNG/iteration/tie-break host, 14.31
## intent ties, 14.39 rule precedence, 70.27
## precedence template; none restated. No live
## consumers rewired, no screen changed.
## Genuine evidence first: zero iteration,
## claimant, precedence or hash-order tokens in
## genuine 0.47.05 interface, d_init, init and
## announcements text (grep verified, 0 hits all
## four). Research R1 (2026-12-20) pins the one
## evidenced claim mechanism: job assignment is
## a two-sided auction since 0.40.20, assignment
## and application checks every 100 ticks
## staggered (developer statement), contention
## through an application binary heap capped at
## 2000 nodes, highest application value wins,
## equal-value ties resolve by heap mechanics /
## insertion order, not a documented secondary
## key (df-structures issue 387, 2020-03-26,
## quoting the developer, contemporaneous with
## 0.47.05). No classic breaker is evidenced
## for tile, item, target or container claims,
## and no save/load or hash-seed invariance is
## evidenced anywhere; every non-job verdict and
## the equal-value job verdict below is interim.
## Interim rows candidate, project-chosen,
## non-classic, PARTIAL naming
## VERIFY-206-01-F18-14-40-iteration, spec
## VERIFY-35.6-precedence, deadline before
## consumers rely on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-206-01-F18-14-40-iteration"
const SPEC_VERIFY := "VERIFY-35.6-precedence"
const GENUINE := {"job_auction_evidenced": true, "job_heap_cap_2000_evidenced": true, "job_highest_value_wins_evidenced": true, "job_equal_tie_heap_mechanics_evidenced": true, "assignment_application_100_tick_evidenced": true, "tile_claim_breaker_evidenced": false, "item_claim_breaker_evidenced": false, "target_claim_breaker_evidenced": false, "container_claim_breaker_evidenced": false, "permutation_invariance_evidenced": false, "save_load_invariance_evidenced": false, "loser_fate_evidenced": false}
const SURFACES := ["tile_occupancy", "item_claim", "job_assignment", "target_selection", "container_space", "workshop_claim"]
const FORMS := ["claimant_census", "precedence_tuple", "collection_resolution", "permutation_invariance", "loser_fate", "runner_up_promotion", "hazard_labelling", "feedback_surface", "unevidenced_labelling"]
const REACHABLE := {
	"tile_occupancy": ["claimant_census", "precedence_tuple", "collection_resolution", "permutation_invariance", "loser_fate", "runner_up_promotion", "hazard_labelling", "feedback_surface", "unevidenced_labelling"],
	"item_claim": ["claimant_census", "precedence_tuple", "collection_resolution", "permutation_invariance", "loser_fate", "runner_up_promotion", "hazard_labelling", "feedback_surface", "unevidenced_labelling"],
	"job_assignment": ["claimant_census", "precedence_tuple", "collection_resolution", "permutation_invariance", "loser_fate", "runner_up_promotion", "hazard_labelling", "feedback_surface", "unevidenced_labelling"],
	"target_selection": ["claimant_census", "precedence_tuple", "collection_resolution", "permutation_invariance", "loser_fate", "runner_up_promotion", "hazard_labelling", "feedback_surface", "unevidenced_labelling"],
	"container_space": ["claimant_census", "precedence_tuple", "collection_resolution", "permutation_invariance", "loser_fate", "hazard_labelling", "feedback_surface", "unevidenced_labelling"],
	"workshop_claim": ["claimant_census", "precedence_tuple", "collection_resolution", "permutation_invariance", "loser_fate", "hazard_labelling", "feedback_surface", "unevidenced_labelling"],
}
## Interim lawful breaker per claim type. Job
## assignment prints the evidenced auction
## (highest application value) with an interim
## stable-identifier equal-value verdict that
## may diverge from genuine heap mechanics and
## is labelled so; every other type is interim.
const BREAKER := {"tile_occupancy": "stable_identifier", "item_claim": "stable_identifier", "job_assignment": "highest_application_value_then_stable_identifier_interim", "target_selection": "distance_then_stable_identifier", "container_space": "stable_identifier", "workshop_claim": "stable_identifier"}
const JOB_HEAP_CAP := 2000
const JOB_LOOP_TICKS := 100
const HAZARDS := {
	"winner_changes_with_insertion_or_hash_order": "repaired interim",
	"claim_type_without_printed_breaker": "repaired interim",
	"first_iterated_wins_unrowed": "repaired interim",
	"draw_from_unowned_rng_stream": "repaired interim",
	"equal_value_job_tie_presented_classic": "repaired interim",
	"loser_vanishes_without_fate": "repaired interim",
}
static func breaker(claim_type: String) -> String:
	return String(BREAKER.get(claim_type, ""))
## Collect-then-resolve interim: claims arrive as
## dictionaries with id, value and distance; the
## winner is highest value, then nearest, then
## lowest stable identifier, invariant under any
## permutation of insertion order. Unknown or
## malformed claims refuse the whole resolution.
static func resolve(claims: Array) -> int:
	if claims.is_empty():
		return -1
	var best_id := -1
	var best_value := -2147483648
	var best_distance := 2147483647
	for c in claims:
		if typeof(c) != TYPE_DICTIONARY or not c.has("id"):
			return -1
		var cid := int(c["id"])
		var value := int(c.get("value", 0))
		var distance := int(c.get("distance", 0))
		if value > best_value or (value == best_value and distance < best_distance) or (value == best_value and distance == best_distance and (best_id < 0 or cid < best_id)):
			best_id = cid
			best_value = value
			best_distance = distance
	return best_id
## A winner ineligible before commitment passes
## the claim to the runner-up interim for tile,
## item, job and target claims; container space
## and workshop claims void and re-collect next
## tick interim, printed per row.
static func runner_up_promoted(claim_type: String) -> bool:
	return ["tile_occupancy", "item_claim", "job_assignment", "target_selection"].has(claim_type)
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"claimant_census":
				behaviour = "every same-tick claim type prints its row interim, tile occupancy, item claim, job assignment, target selection, container space and workshop claim, claimant classes and the contested object named, explicit rank cited to its owning system where one exists or no-rank printed with the lawful breaker governing alone, equal-priority intent conflicts cited to 14.31 and never re-ruled, no claimant inheriting another's rank, exemption or fate by default"
			"precedence_tuple":
				behaviour = "the full precedence tuple prints per row interim citing the 70.27 template and restating none, claimant classes, rank and composition, exemption scope and duration, stacking ceiling one winner per contested object per tick, lawful breaker as stable identifier, distance then stable identifier, or for jobs highest application value with an interim stable-identifier equal-value verdict, loser fate, evaluation order and feedback surface, no rival rank vocabulary minted"
			"collection_resolution":
				behaviour = "all claims on one contested object in a tick are gathered before any winner is committed interim, resolution after collection and before commitment, claims arriving from different phases composing into the same collection, first-iterated-wins forbidden everywhere because no row prints it, a claim committed before a same-tick rival is collected a defect"
			"permutation_invariance":
				behaviour = "the winner is invariant interim under permuted insertion order, changed hash seed, rehashing and save and load mid-claim, the printed breaker a function of claim fields only and never of container position, genuine job equal-value ties resolving by heap mechanics and insertion order in the real game, so this invariance is a labelled project repair for that case and never presented as classic"
			"loser_fate":
				behaviour = "the loser fate prints per claim type interim, tile and target losers re-claim next tick, item and workshop losers keep their intent deferred, job losers remain available for other postings in the same auction round as research evidences, container losers queue for space, no loser presented as never having claimed and none vanishing without fate"
			"runner_up_promotion":
				behaviour = "a winner becoming ineligible before commitment passes the claim to the runner-up interim for tile, item, job and target claims, the runner-up chosen by the same printed breaker over the remaining collected claims, never by re-walking a container in a new order"
			"hazard_labelling":
				behaviour = "hazard rows print explicitly interim, the winner changing when insertion order, hash seed or save and load changes iteration order, a claim type with no printed breaker, first-iterated-wins operating unrowed, a seeded draw taken from a stream the claim does not own and the equal-value job tie presented as classic each ruled repaired as candidate interim rulings labelled project-chosen and non-classic, none silently preserved or fixed"
			"feedback_surface":
				behaviour = "the feedback surface prints per row interim, which claimant visibly wins each contested tile, item, job slot, target, container slot or workshop, what the loser does next, and what distinguishes a lost tie-break from a lost rank contest where a surface exists, replaying the same tick from the same save showing the same winner interim"
			"unevidenced_labelling":
				behaviour = "classic precedence unpinned for every row interim beyond the researched job auction, zero iteration, claimant, precedence or hash-order tokens in genuine interface, d_init, init and announcements text, the job heap cap 2000, highest-value-wins and 100-tick staggered loops evidenced by developer statement contemporaneous with 0.47.05, equal-value heap mechanics evidenced as mechanism but not as a reproducible secondary key, absence printing as absence, no row described as reproducing classic claim order"
	return {"ok": true, "classic": false, "reachable": reachable, "claimant_census": "claimant census interim as rowed, six claim types, none classic", "precedence_tuple": "precedence tuple interim as rowed, citing 70.27, none classic", "collection_resolution": "collection resolution interim as rowed, gather before commit, none classic", "permutation_invariance": "permutation invariance interim as rowed, labelled repair, none classic", "loser_fate": "loser fate interim as rowed, never vanished, none classic", "runner_up_promotion": "runner-up promotion interim as rowed where reachable, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "feedback_surface": "feedback surface interim as rowed, loser visible, none classic", "unevidenced_labelling": "unevidenced labelling interim as rowed, absence prints absence, none classic", "persistence": "persistence interim, collected claims, breaker fields and loser fates survive save and load, a reload neither reordering a collection by container order nor resurrecting a committed loser nor changing the winner", "unknown_class": "unknown class interim, unknown represented unknown, never shown as rowed or classic, an unrowed claim type gets no invented breaker or fate", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(order_dependent: bool, no_breaker: bool, first_iterated: bool, unowned_draw: bool, tie_presented_classic: bool, loser_vanishes: bool) -> Dictionary:
	var flags: Array = []
	if order_dependent:
		flags.append("winner changing with insertion or hash order")
	if no_breaker:
		flags.append("claim type with no printed breaker")
	if first_iterated:
		flags.append("first-iterated-wins operating without a printed row")
	if unowned_draw:
		flags.append("seeded draw from a stream the claim does not own")
	if tie_presented_classic:
		flags.append("equal-value job tie presented as classic")
	if loser_vanishes:
		flags.append("loser vanishing without printed fate")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 5, "unevidenced": 7, "label": LABEL, "verify": VERIFY}
