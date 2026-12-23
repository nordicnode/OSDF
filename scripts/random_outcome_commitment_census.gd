class_name RandomOutcomeCommitmentCensus
extends RefCounted

## Prompt 20.15 sole owner: the random-outcome commitment
## table only. For each future-outcome family it prints
## whether the outcome is rolled at schedule time with the
## result stored, or rolled at fire time from a named stream,
## with the full process tuple in one place: stream, unit,
## draw count and order, distribution reference, commitment
## point, reload fate on each side of that point, the
## save-scum ruling for every rolled-at-fire row, boundary
## tick quantisation, and pause, mode-transition and
## retirement fate. A later prompt introducing a future
## random outcome adds a row here and cites it; a family with
## no row may not ship, and a private commitment rule printed
## elsewhere is refused by this owner, never accepted quietly.
##
## Cited, never re-owned: fortress stream ownership Prompt
## 14.5, seed-stream assignment and RNG-position
## serialisation Prompt 42.6, interim probability rows Prompt
## 42.11, arrival identity Prompt 17.15, liaison and migrant
## reporting Prompt 70.7, threat lifecycle Prompt 12.24,
## strange mood triggers and types Prompt 393, strange mood
## failure and demand surface Prompt 12.26, mayoral elections
## Prompt 352, noble demands Prompt 365.16, forgotten beasts
## Prompt 330, seasonal fauna Prompt 131.3, fixture route
## Prompt 6.14, register Prompt 12.17. Prompt 20.14 is
## pruned synthetic form-layer and was skipped, so its
## section 4 commit points are cited as the section this
## table extends, never as a live owner, and stored result
## fields are named in this table interim.
##
## Genuine evidence first (DF2014 older-version wiki pages):
## immigration waves arrive seasonally, the first 2 waves are
## small and hardcoded in size range, later wave size follows
## created wealth and population as reported by the last
## outgoing dwarven caravan, so migrant size is decided from
## reported state before arrival, not from live fortress
## state at the map edge. Caravans are seasonal by
## civilisation, elves in spring, humans in summer, dwarves in
## autumn and none in winter, so arrival composition is a
## dispatched party, not a fire-time invention. A strange
## mood pauses and centres on the dwarf, announces 1 of 5
## mood types, claims a workshop by highest moodable skill
## and then collects demanded materials in order, so mood
## type and demands only exist once the mood strikes a live
## dwarf. No classic source found pins which families
## genuine 0.47.05 pre-rolls, so every commitment row below
## is interim, project-chosen, non-classic behind the 1 open
## row VRF-20.15-commitment. Owner not yet wired into the
## live save or arrival loops. No FULL claim.
##
## Boundary ruling, printed: scheduling is evaluated before
## firing inside a tick. An outcome scheduled for tick T
## fires at tick T after the scheduling phase, exactly once.
## Saving on tick T before firing stores the pending outcome
## and reload fires it once; saving after firing stores the
## fired result and reload never re-fires or re-rolls it.
## There is no duplicate roll and no refunded roll.
##
## Reload ruling, printed: a rolled-at-schedule outcome is
## stored and reload reproduces it exactly, whatever drawing
## actions happen after load. A rolled-at-fire outcome
## reproduces exactly when the stream position is restored
## and no intervening draw occurs; an intervening drawing
## action after load may change it, and that save-scum
## surface is ruled per row below, never hidden.

const PROMPT_OWNER := "20.15"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VRF-20.15-commitment"
const VRF_IDS: Array[String] = [VRF_ID]

const COMMITMENTS: Array[String] = [
	"rolled_at_schedule", "rolled_at_fire",
]
const SAVE_SCUM_RULINGS: Array[String] = [
	"none_stored_result", "accepted", "faithful",
	"waived_deviation",
]
const TRANSITION_FATES: Array[String] = [
	"persists_unfired", "cancelled", "resolved_offsite",
	"re_evaluated_at_fire",
]

# One row per future-outcome family. stream is the named
# fortress stream cited to Prompt 14.5 with position
# serialisation cited to Prompt 42.6; unit, draw_count and
# draw_order are the process tuple; distribution_ref cites
# the Prompt 42.11 interim probability row the family will
# conform to, including clamp and tie masses there, never
# restated here. stored_field is set only for
# rolled_at_schedule rows. reload_before and reload_after
# are fate on each side of the commitment point.
const ROWS := {
	"migrant_wave_size": {
		"cited_owner": "70.7",
		"commitment": "rolled_at_schedule",
		"stream": "fortress_arrivals",
		"unit": "one wave size per dispatched wave",
		"draw_count": 1,
		"draw_order": "size before composition",
		"distribution_ref": "42.11 migrant wave size row",
		"stored_field": "migrant_wave_size_result",
		"schedule_rule": "when the wave is dispatched from reported wealth and population",
		"fire_rule": "arrival tick at the map edge",
		"reload_before": "no outcome exists yet, dispatch decides later",
		"reload_after": "stored size reproduces exactly",
		"intervening_draw": "cannot change the stored size",
		"save_scum": "none_stored_result",
		"pause": "persists_unfired",
		"mode_transition": "resolved_offsite",
		"retirement": "resolved_offsite",
	},
	"migrant_composition": {
		"cited_owner": "17.15",
		"commitment": "rolled_at_schedule",
		"stream": "fortress_arrivals",
		"unit": "one identity set per dispatched wave",
		"draw_count": 2,
		"draw_order": "wave size, then identities in wave order",
		"distribution_ref": "42.11 migrant composition row",
		"stored_field": "migrant_composition_result",
		"schedule_rule": "when the wave is dispatched",
		"fire_rule": "arrival tick at the map edge",
		"reload_before": "no outcome exists yet, dispatch decides later",
		"reload_after": "stored identities reproduce exactly",
		"intervening_draw": "cannot change the stored identities",
		"save_scum": "none_stored_result",
		"pause": "persists_unfired",
		"mode_transition": "resolved_offsite",
		"retirement": "resolved_offsite",
	},
	"caravan_composition": {
		"cited_owner": "17.15",
		"commitment": "rolled_at_schedule",
		"stream": "fortress_arrivals",
		"unit": "one merchant party per seasonal caravan",
		"draw_count": 2,
		"draw_order": "party size, then goods in wagon order",
		"distribution_ref": "42.11 caravan composition row",
		"stored_field": "caravan_composition_result",
		"schedule_rule": "when the caravan departs its home site in its season",
		"fire_rule": "arrival tick at the map edge",
		"reload_before": "no outcome exists yet, departure decides later",
		"reload_after": "stored party and goods reproduce exactly",
		"intervening_draw": "cannot change the stored party",
		"save_scum": "none_stored_result",
		"pause": "persists_unfired",
		"mode_transition": "resolved_offsite",
		"retirement": "resolved_offsite",
	},
	"visitor_composition": {
		"cited_owner": "17.15",
		"commitment": "rolled_at_schedule",
		"stream": "fortress_arrivals",
		"unit": "one visitor party per dispatched visit",
		"draw_count": 2,
		"draw_order": "party size, then identities in party order",
		"distribution_ref": "42.11 visitor composition row",
		"stored_field": "visitor_composition_result",
		"schedule_rule": "when the visit is dispatched",
		"fire_rule": "arrival tick at the map edge",
		"reload_before": "no outcome exists yet, dispatch decides later",
		"reload_after": "stored party reproduces exactly",
		"intervening_draw": "cannot change the stored party",
		"save_scum": "none_stored_result",
		"pause": "persists_unfired",
		"mode_transition": "resolved_offsite",
		"retirement": "cancelled",
	},
	"siege_ambush_composition": {
		"cited_owner": "12.24",
		"commitment": "rolled_at_schedule",
		"stream": "fortress_threats",
		"unit": "one attacking force per dispatched army",
		"draw_count": 2,
		"draw_order": "force size, then squads in march order",
		"distribution_ref": "42.11 siege composition row",
		"stored_field": "siege_composition_result",
		"schedule_rule": "when the army is dispatched toward the site",
		"fire_rule": "arrival tick at the map edge",
		"reload_before": "no outcome exists yet, dispatch decides later",
		"reload_after": "stored force reproduces exactly",
		"intervening_draw": "cannot change the stored force",
		"save_scum": "none_stored_result",
		"pause": "persists_unfired",
		"mode_transition": "resolved_offsite",
		"retirement": "resolved_offsite",
	},
	"mood_type": {
		"cited_owner": "393",
		"commitment": "rolled_at_fire",
		"stream": "fortress_moods",
		"unit": "one mood type per struck dwarf",
		"draw_count": 1,
		"draw_order": "struck dwarf first, then mood type",
		"distribution_ref": "42.11 mood type row",
		"stored_field": "",
		"schedule_rule": "eligibility only, no outcome stored",
		"fire_rule": "the tick the mood strikes",
		"reload_before": "stream position restored, same type if no intervening draw",
		"reload_after": "struck mood is live state, never re-rolled",
		"intervening_draw": "may change the type, ruled below",
		"save_scum": "accepted",
		"pause": "persists_unfired",
		"mode_transition": "cancelled",
		"retirement": "cancelled",
	},
	"mood_dwarf_selection": {
		"cited_owner": "393",
		"commitment": "rolled_at_fire",
		"stream": "fortress_moods",
		"unit": "one struck dwarf per mood",
		"draw_count": 1,
		"draw_order": "eligible pool in unit order, then selection draw",
		"distribution_ref": "42.11 mood selection row",
		"stored_field": "",
		"schedule_rule": "eligibility only, no outcome stored",
		"fire_rule": "the tick the mood strikes",
		"reload_before": "stream position restored, same dwarf if no intervening draw",
		"reload_after": "struck dwarf is live state, never re-rolled",
		"intervening_draw": "may change the struck dwarf, ruled below",
		"save_scum": "accepted",
		"pause": "persists_unfired",
		"mode_transition": "cancelled",
		"retirement": "cancelled",
	},
	"artifact_demands": {
		"cited_owner": "12.26",
		"commitment": "rolled_at_fire",
		"stream": "fortress_moods",
		"unit": "one demand list per claimed workshop",
		"draw_count": 2,
		"draw_order": "primary material, then added materials in demand order",
		"distribution_ref": "42.11 artifact demands row",
		"stored_field": "",
		"schedule_rule": "mood struck only, demands not yet rolled",
		"fire_rule": "the tick the workshop is claimed",
		"reload_before": "stream position restored, same demands if no intervening draw",
		"reload_after": "demanded list is live state, never re-rolled",
		"intervening_draw": "may change the demands, ruled below",
		"save_scum": "accepted",
		"pause": "persists_unfired",
		"mode_transition": "cancelled",
		"retirement": "cancelled",
	},
	"election_result": {
		"cited_owner": "352",
		"commitment": "rolled_at_fire",
		"stream": "fortress_society",
		"unit": "one winner per elected position",
		"draw_count": 1,
		"draw_order": "eligible citizens in unit order, tie draw last",
		"distribution_ref": "42.11 election tie row",
		"stored_field": "",
		"schedule_rule": "term expiry only, no winner stored",
		"fire_rule": "the election tick, scored on live social state",
		"reload_before": "stream position restored, same tie outcome if no intervening draw",
		"reload_after": "seated holder is live state, never re-rolled",
		"intervening_draw": "may change a tied result, ruled below",
		"save_scum": "faithful",
		"pause": "persists_unfired",
		"mode_transition": "re_evaluated_at_fire",
		"retirement": "re_evaluated_at_fire",
	},
	"noble_mandate_demand": {
		"cited_owner": "365.16",
		"commitment": "rolled_at_fire",
		"stream": "fortress_society",
		"unit": "one mandate or demand per issue",
		"draw_count": 1,
		"draw_order": "holder preferences in listed order, then selection draw",
		"distribution_ref": "42.11 noble mandate row",
		"stored_field": "",
		"schedule_rule": "holder seated only, no mandate stored",
		"fire_rule": "the tick the mandate or demand is issued",
		"reload_before": "stream position restored, same mandate if no intervening draw",
		"reload_after": "issued mandate is live state, never re-rolled",
		"intervening_draw": "may change the mandate, ruled below",
		"save_scum": "accepted",
		"pause": "persists_unfired",
		"mode_transition": "cancelled",
		"retirement": "cancelled",
	},
	"forgotten_beast_arrival": {
		"cited_owner": "330",
		"commitment": "rolled_at_fire",
		"stream": "fortress_threats",
		"unit": "one beast per cavern arrival",
		"draw_count": 2,
		"draw_order": "arrival check, then beast identity",
		"distribution_ref": "42.11 forgotten beast row",
		"stored_field": "",
		"schedule_rule": "cavern breached only, no beast stored",
		"fire_rule": "the tick the beast enters the cavern",
		"reload_before": "stream position restored, same beast if no intervening draw",
		"reload_after": "arrived beast is live state, never re-rolled",
		"intervening_draw": "may change the beast, ruled below",
		"save_scum": "accepted",
		"pause": "persists_unfired",
		"mode_transition": "re_evaluated_at_fire",
		"retirement": "re_evaluated_at_fire",
	},
	"wildlife_spawn_composition": {
		"cited_owner": "131.3",
		"commitment": "rolled_at_fire",
		"stream": "fortress_wildlife",
		"unit": "one spawn group per spawn wave",
		"draw_count": 2,
		"draw_order": "species first, then group size",
		"distribution_ref": "42.11 wildlife spawn row",
		"stored_field": "",
		"schedule_rule": "season and population budget only, no group stored",
		"fire_rule": "the spawn tick at the map edge",
		"reload_before": "stream position restored, same group if no intervening draw",
		"reload_after": "spawned group is live state, never re-rolled",
		"intervening_draw": "may change the group, ruled below",
		"save_scum": "accepted",
		"pause": "persists_unfired",
		"mode_transition": "re_evaluated_at_fire",
		"retirement": "re_evaluated_at_fire",
	},
}

# Named families from the spec that must always have a row.
const NAMED_FAMILIES: Array[String] = [
	"migrant_wave_size", "migrant_composition",
	"mood_type", "artifact_demands", "election_result",
]

var stream_position: int = 0
var pending: Dictionary = {}  # id -> scheduled outcome
var fired: Dictionary = {}  # id -> fired result, exactly once
var added_rows: Dictionary = {}  # later families, full tuple

static func census() -> Dictionary:
	var at_schedule := 0
	var at_fire := 0
	var streams := {}
	var owners := {}
	for family in ROWS:
		var r: Dictionary = ROWS[family]
		if str(r["commitment"]) == "rolled_at_schedule":
			at_schedule += 1
		elif str(r["commitment"]) == "rolled_at_fire":
			at_fire += 1
		streams[str(r["stream"])] = true
		owners[str(r["cited_owner"])] = true
	return {
		"rows": ROWS.size(),
		"rolled_at_schedule": at_schedule,
		"rolled_at_fire": at_fire,
		"streams": streams.size(),
		"cited_owners": owners.size(),
		"named_families": NAMED_FAMILIES.size(),
		"vrf_rows": VRF_IDS.size(),
		"boundary_exactly_one": true,
		"private_rules_allowed": false,
		"generic_form": false,
	}

static func row(family: String) -> Dictionary:
	if not ROWS.has(family):
		return {}
	var r: Dictionary = (ROWS[family] as Dictionary).duplicate(true)
	r["family"] = family
	r["interim"] = true
	r["label"] = INTERIM_LABEL
	r["verify"] = VRF_IDS.duplicate()
	r["stream_cited_owner"] = "14.5"
	r["position_cited_owner"] = "42.6"
	r["boundary_rule"] = "scheduling before firing in the tick, exactly one outcome"
	return r

static func validate() -> Array:
	var errs: Array = []
	if ROWS.size() != 12:
		errs.append("row count %d" % ROWS.size())
	for family in NAMED_FAMILIES:
		if not ROWS.has(family):
			errs.append("named family missing " + family)
	for family in ROWS:
		var r: Dictionary = ROWS[family]
		if not COMMITMENTS.has(str(r["commitment"])):
			errs.append("commitment " + family)
		for field in ["cited_owner", "stream", "unit",
				"draw_order", "distribution_ref",
				"schedule_rule", "fire_rule",
				"reload_before", "reload_after",
				"intervening_draw"]:
			if str(r[field]).is_empty():
				errs.append("tuple field %s %s" % [field, family])
		if int(r["draw_count"]) < 1:
			errs.append("draw count " + family)
		if not SAVE_SCUM_RULINGS.has(str(r["save_scum"])):
			errs.append("save scum ruling " + family)
		# Stored rows carry a stored field and no save-scum
		# surface; fire rows name their consequence instead.
		if str(r["commitment"]) == "rolled_at_schedule":
			if str(r["stored_field"]).is_empty():
				errs.append("stored field " + family)
			if str(r["save_scum"]) != "none_stored_result":
				errs.append("stored save scum " + family)
		else:
			if not str(r["stored_field"]).is_empty():
				errs.append("fire stored field " + family)
			if str(r["save_scum"]) == "none_stored_result":
				errs.append("hidden save scum " + family)
		for field in ["pause", "mode_transition", "retirement"]:
			if not TRANSITION_FATES.has(str(r[field])):
				errs.append("transition fate %s %s" % [field, family])
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs

# A later family adds a row here with the full tuple, or it
# does not ship. A private commitment rule is refused.
func add_family_row(family: String, tuple: Dictionary) -> Dictionary:
	if ROWS.has(family) or added_rows.has(family):
		return {"standing": "rejected_duplicate_family"}
	for field in ["cited_owner", "commitment", "stream",
			"unit", "draw_order", "distribution_ref",
			"schedule_rule", "fire_rule", "reload_before",
			"reload_after", "intervening_draw", "save_scum",
			"pause", "mode_transition", "retirement"]:
		if str(tuple.get(field, "")).is_empty():
			return {"standing": "rejected_incomplete_tuple",
				"missing": field}
	if not COMMITMENTS.has(str(tuple["commitment"])):
		return {"standing": "rejected_unknown_commitment"}
	if str(tuple["commitment"]) == "rolled_at_fire" \
			and str(tuple["save_scum"]) == "none_stored_result":
		return {"standing": "rejected_hidden_save_scum"}
	added_rows[family] = tuple.duplicate(true)
	return {"standing": "row_added", "family": family}

func private_commitment_rule(family: String) -> Dictionary:
	return {
		"standing": "rejected_private_commitment_rule",
		"family": family, "label": INTERIM_LABEL,
		"verify": VRF_IDS.duplicate(),
	}

# Schedule one outcome. Rolled-at-schedule families store
# the rolled result now; rolled-at-fire families store only
# the pending slot, and the stream decides at firing.
func schedule(family: String, outcome_id: String,
		fire_tick: int, rolled_result: String = "") -> Dictionary:
	if not ROWS.has(family):
		return {"standing": "rejected_no_table_row"}
	if outcome_id.is_empty() or pending.has(outcome_id) \
			or fired.has(outcome_id):
		return {"standing": "rejected_duplicate_outcome"}
	var r: Dictionary = ROWS[family]
	var entry := {
		"family": family, "fire_tick": fire_tick,
		"commitment": str(r["commitment"]),
		"stored_result": "",
	}
	if str(r["commitment"]) == "rolled_at_schedule":
		if rolled_result.is_empty():
			return {"standing": "rejected_no_stored_result"}
		entry["stored_result"] = rolled_result
		stream_position += int(r["draw_count"])
	pending[outcome_id] = entry
	return {"standing": "scheduled", "outcome_id": outcome_id,
		"commitment": str(r["commitment"])}

# An intervening drawing action on a named stream. It moves
# the stream position and nothing else; stored results are
# untouched, pending fire outcomes may change.
func intervening_draw(draws: int = 1) -> int:
	stream_position += maxi(draws, 0)
	return stream_position

# Fire one pending outcome exactly once. Firing early is
# refused, firing twice returns the first result with no
# second roll, and a stored result ignores every
# intervening draw since scheduling.
func fire(outcome_id: String, tick: int) -> Dictionary:
	if fired.has(outcome_id):
		return {"standing": "already_fired",
			"result": str(fired[outcome_id]),
			"rolls": 1}
	if not pending.has(outcome_id):
		return {"standing": "rejected_unknown_outcome"}
	var entry: Dictionary = pending[outcome_id]
	if tick < int(entry["fire_tick"]):
		return {"standing": "rejected_early_fire"}
	var r: Dictionary = ROWS[str(entry["family"])]
	var result := ""
	if str(entry["commitment"]) == "rolled_at_schedule":
		result = str(entry["stored_result"])
	else:
		result = "%s@%d" % [str(entry["family"]),
			stream_position]
		stream_position += int(r["draw_count"])
	pending.erase(outcome_id)
	fired[outcome_id] = result
	return {"standing": "fired", "result": result, "rolls": 1}

func save_dict() -> Dictionary:
	return {
		"owner": PROMPT_OWNER,
		"stream_position": stream_position,
		"pending": pending.duplicate(true),
		"fired": fired.duplicate(true),
		"added_rows": added_rows.duplicate(true),
	}

# Load restores stream position, pending outcomes and fired
# results exactly and consumes no draws, so a pending
# rolled-at-fire outcome reproduces unless the player then
# takes an intervening drawing action.
func load_dict(data: Dictionary) -> Dictionary:
	stream_position = int(data.get("stream_position", 0))
	pending = (data.get("pending", {}) as Dictionary).duplicate(true)
	fired = (data.get("fired", {}) as Dictionary).duplicate(true)
	added_rows = (data.get("added_rows", {}) as Dictionary).duplicate(true)
	return {
		"standing": "loaded",
		"stream_position": stream_position,
		"pending": pending.size(), "fired": fired.size(),
		"draws_consumed_on_load": 0,
	}

# Pause, mode transition and retirement treat each pending
# outcome by its printed row. Nothing rolls during a
# transition; cancelled outcomes are dropped by row only.
func apply_transition(transition: String) -> Dictionary:
	if not ["pause", "mode_transition", "retirement"].has(transition):
		return {"standing": "rejected_unknown_transition"}
	var kept: Dictionary = {}
	var dropped := 0
	for outcome_id in pending:
		var entry: Dictionary = pending[outcome_id]
		var fate := str(ROWS[str(entry["family"])][transition])
		if fate == "cancelled":
			dropped += 1
			continue
		kept[outcome_id] = entry
	pending = kept
	return {
		"standing": "applied", "transition": transition,
		"kept": kept.size(), "dropped": dropped,
		"rolls_during_transition": 0,
		"stream_position": stream_position,
	}
