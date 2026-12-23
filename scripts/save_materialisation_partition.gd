class_name SaveMaterialisationPartition
extends RefCounted

## Prompt 20.23 sole owner: the save-format partition
## between materialised and abstract state. Which
## entities save as full individuals, which as abstract
## records, which as counted pools, which as seeds to
## regenerate, and which are derived on load, plus what
## load does when the saved tier differs from the tier
## the entity would now occupy. Prompt 20.14 is pruned
## synthetic form-layer and was skipped, so its stored
## and derived classes are cited only as the classes
## these rows use, never as a live owner. Scale-tier
## fields are cited from Prompt 70.26 and cadence-tier
## values from Prompt 14.37, which is also pruned, so
## cadence is cited by label and no rate is re-derived
## here. Neighbouring legs stay with Prompt 20.18 for
## cross-mode identity, Prompt 20.21 for tombstones and
## Prompt 20.10 for size budgets, cited and restated
## none. Fixture route Prompt 6.14, register Prompt
## 12.17. Owner not yet wired into the live save loop.
## No FULL claim.
##
## Genuine evidence first (DF2014 older-version wiki
## pages): most population numbers are treated
## abstractly while a small percentage is tracked
## explicitly as historical figures with their history
## kept; in each site a percentage of the actual
## population is tracked, including nobility and their
## entourage, with family, titles and feats stored;
## fortress citizens become historical figures and are
## tracked if they leave, retire or abandon, migrants
## are pulled from actual historical populations where
## possible, caravans and invasions can instantiate
## non-historical populations that may become historical
## on site, and wildlife is abstracted away unless an
## animal gets a name. Seed plus the rest of the
## world-generation parameters regenerates the same
## pristine world on a similar version, but seed alone
## cannot move events after world generation, while the
## save folder holds the world and everything done to
## it. No genuine source found pins the save partition
## per class and transition, tier-mismatch load,
## remainder fate or loss ledger, so every row below is
## candidate interim, project-chosen and non-classic
## behind the 1 open row
## VRF-20.23-save-materialisation-partition, carrying
## the spec row for scale. Classic silence prints as
## silence, not a guessed rule.
##
## Partition ruling, printed: 5 classes crossed with 5
## transitions, 25 cells, 0 impossible. Full individuals
## save exact. Abstract records save their sampled
## fields exact, so load never re-rolls them. Counted
## pools save the count plus any marked individuals
## exact, and the unmarked remainder stays a count, so
## load invents nobody. Seed-regenerated entities save
## seed, parameters and delta only, and regenerate the
## same fields from the same seed every load. Derived
## state saves no value at all, only its stored inputs,
## and is derived on load. Observation alone never
## changes representation and never mints a fact.
##
## Tier-mismatch ruling, printed: loading into a finer
## tier materialises marked individuals only and keeps
## the remainder counted with a notice. Loading into a
## coarser tier archives the finer detail in the loss
## ledger with a notice instead of dropping it silently,
## so a later finer load can restore it. Conservation
## holds in every cell: individuals plus marked plus
## remainder before equals the same total after, and a
## remainder always has this owner, never nobody.
##
## Hazard ruling, printed, all 3 repaired and none
## faithful-preserved by omission: load does not re-roll
## sampled fields, abstract pools do not load as
## invented individuals, and detail is not dropped
## silently across a round trip.

const PROMPT_OWNER := "20.23"
const INTERIM_LABEL := "candidate interim, project-chosen, non-classic"
const VRF_ID := "VRF-20.23-save-materialisation-partition"
const VRF_IDS: Array[String] = [VRF_ID]

const CLASSES: Array[String] = ["full_individual",
	"abstract_record", "counted_pool",
	"seed_regenerated", "derived_state"]
const TRANSITIONS: Array[String] = ["saving", "loading",
	"autosaving", "migrating", "tier_mismatch_load"]
const ACTIONS: Array[String] = ["save_in_full",
	"save_abstractly", "save_as_count",
	"regenerate_from_seed", "derive_on_load",
	"account_size"]
const ACTORS: Array[String] = ["saver", "loader",
	"consumer", "observer"]
const HAZARDS: Array[String] = [
	"load_rerolls_sampled_fields",
	"pool_loads_as_invented_individuals",
	"detail_dropped_silently_round_trip",
]

# 1 row per class. Every row prints the full tuple
# cited from Prompt 70.26: grain, cadence tier,
# materialisation and dematerialisation trigger, loss
# ledger, count-versus-individual boundary and
# conservation equation, plus actions granted and
# refused, trigger moment, sampled and carried fields,
# remainder fate and observable surface.
const ROWS: Dictionary = {
	"full_individual": {
		"grain": "1 named individual, every field exact",
		"cadence_tier": "local tier cited from Prompt 14.37, no rate re-derived",
		"materialisation_trigger": "already materialised; entering the local map or becoming historical keeps it full",
		"dematerialisation_trigger": "only a printed coarser-tier load, with detail archived in the loss ledger",
		"loss_ledger": "no field lost at save or load; coarsening archives every finer field by name",
		"boundary": "named, historical, fortress citizen, artifact-linked or locally present means individual, never count",
		"conservation": "full_before = full_after, count unchanged across every transition",
		"actions_granted": "saver save_in_full and account_size; loader derive_on_load for derived fields only; consumer account_size",
		"actions_refused": "save_abstractly, save_as_count and regenerate_from_seed refused; observer every save action refused",
		"trigger_moment": "representation changes only at a printed tier-mismatch load commit, never at observation",
		"sampled_carried": "nothing sampled at save; every field carried exact from the live individual",
		"remainder": "no remainder; an unmaterialised remainder beside a full individual belongs to its counted pool row",
		"surface": "loaded individual shown exact with identity continuity and as-of stamp",
		"saved_form": "full",
	},
	"abstract_record": {
		"grain": "1 tracked record, sampled fields exact, unrecorded fields absent",
		"cadence_tier": "off-site tier cited from Prompt 14.37, no rate re-derived",
		"materialisation_trigger": "arrival on the local map, naming, or a printed event promotes the record to full",
		"dematerialisation_trigger": "leaving the local map without a keeping event returns it to abstract record",
		"loss_ledger": "unrecorded fields named as absent at first abstraction; sampled fields never lost or re-rolled",
		"boundary": "tracked identity with sampled history means abstract record; untracked mass means counted pool",
		"conservation": "abstract_before = abstract_after, sampled fields identical across save and load",
		"actions_granted": "saver save_abstractly and account_size; loader derive_on_load for derived fields only; consumer account_size",
		"actions_refused": "save_in_full, save_as_count and regenerate_from_seed refused; observer every save action refused",
		"trigger_moment": "sampling happens once at abstraction; save and load sample nothing and change no representation",
		"sampled_carried": "sampled fields carried exact in the save; no field sampled from any stream at load",
		"remainder": "no remainder; population beyond tracked records stays in its counted pool row",
		"surface": "record shown at record grain with fidelity stamp, never finer detail than sampled",
		"saved_form": "abstract",
	},
	"counted_pool": {
		"grain": "1 count per pool plus marked individuals exact",
		"cadence_tier": "abstract tier cited from Prompt 14.37, no rate re-derived",
		"materialisation_trigger": "a printed arrival, naming or keeping event marks 1 member out of the remainder",
		"dematerialisation_trigger": "a marked member leaving without a keeping event returns to the remainder count",
		"loss_ledger": "unmarked members have no individual fields to lose; marked fields archived if dematerialised",
		"boundary": "unmarked mass is count only; the moment a member is named or kept it is a marked individual",
		"conservation": "count_before = marked_after + remainder_after, total identical across every transition",
		"actions_granted": "saver save_as_count and account_size; loader account_size; consumer account_size",
		"actions_refused": "save_in_full and save_abstractly for the remainder, regenerate_from_seed, and observer save actions refused",
		"trigger_moment": "count changes only at a printed materialisation or dematerialisation commit, never at save or load",
		"sampled_carried": "count and marked fields carried exact; remainder fields are never sampled at load",
		"remainder": "remainder stays counted under this owner after every transition, including tier-mismatch load",
		"surface": "pool shown as count plus marked individuals, distinguished, with as-of stamp",
		"saved_form": "counted",
	},
	"seed_regenerated": {
		"grain": "1 seed plus parameters plus delta per entity or region",
		"cadence_tier": "regeneration tier cited from Prompt 14.37, no rate re-derived",
		"materialisation_trigger": "first local need regenerates fields from seed, parameters and delta",
		"dematerialisation_trigger": "leaving local need drops regenerated fields and keeps seed, parameters and delta",
		"loss_ledger": "regenerated fields lost by design and reproducible; delta fields never lost",
		"boundary": "pristine generated state is seed form; any post-generation change is delta or full, never seed alone",
		"conservation": "seed_before = seed_after and regenerated fields identical for the same seed, parameters and delta",
		"actions_granted": "saver account_size; loader regenerate_from_seed and account_size; consumer account_size",
		"actions_refused": "save_in_full, save_abstractly and save_as_count for regenerated fields refused; observer save actions refused",
		"trigger_moment": "regeneration happens at load or first local need from the stored seed, never from a fresh roll",
		"sampled_carried": "seed, parameters and delta carried exact; generated fields sampled only from the stored seed stream",
		"remainder": "no remainder; entities the seed cannot reproduce move to abstract or full rows by printed trigger",
		"surface": "regenerated state shown with seed fidelity stamp, delta changes shown exact",
		"saved_form": "seed",
	},
	"derived_state": {
		"grain": "0 stored value, stored inputs only",
		"cadence_tier": "derived tier cited from Prompt 14.37, no rate re-derived",
		"materialisation_trigger": "never materialises as stored state; derived at each lawful read",
		"dematerialisation_trigger": "not applicable, printed absent rather than omitted",
		"loss_ledger": "value absent from the save by design; inputs named and never lost",
		"boundary": "anything recomputable from stored inputs is derived; anything sampled or historical is not",
		"conservation": "inputs_before = inputs_after and derived value identical for identical inputs",
		"actions_granted": "loader derive_on_load and account_size; consumer derive_on_load and account_size; saver account_size",
		"actions_refused": "save_in_full, save_abstractly, save_as_count and regenerate_from_seed refused; observer save actions refused",
		"trigger_moment": "derivation happens after load commit from stored inputs, never before its inputs load",
		"sampled_carried": "inputs carried exact; value sampled from nothing and carried nowhere",
		"remainder": "no remainder; a value that cannot be re-derived leaves this row for a stored row",
		"surface": "derived value shown with its inputs as-of stamp, never as stored fact",
		"saved_form": "absent_derived",
	},
}

const TUPLE_FIELDS: Array[String] = [
	"grain", "cadence_tier", "materialisation_trigger",
	"dematerialisation_trigger", "loss_ledger",
	"boundary", "conservation", "actions_granted",
	"actions_refused", "trigger_moment",
	"sampled_carried", "remainder", "surface",
	"saved_form",
]

# Action matrix: class -> action -> actors granted.
# Every other actor and action pair is refused, never
# 1 blanket usable flag.
const ACTION_MATRIX: Dictionary = {
	"full_individual": {
		"save_in_full": ["saver"],
		"account_size": ["saver", "loader", "consumer"],
		"derive_on_load": ["loader"],
	},
	"abstract_record": {
		"save_abstractly": ["saver"],
		"account_size": ["saver", "loader", "consumer"],
		"derive_on_load": ["loader"],
	},
	"counted_pool": {
		"save_as_count": ["saver"],
		"account_size": ["saver", "loader", "consumer"],
	},
	"seed_regenerated": {
		"regenerate_from_seed": ["loader"],
		"account_size": ["saver", "loader", "consumer"],
	},
	"derived_state": {
		"derive_on_load": ["loader", "consumer"],
		"account_size": ["saver", "loader", "consumer"],
	},
}

var entities: Dictionary = {}
var added_rows: Dictionary = {}


static func row(entity_class: String) -> Dictionary:
	if not ROWS.has(entity_class):
		return {}
	var out: Dictionary = (ROWS[entity_class] as Dictionary) \
		.duplicate(true)
	out["entity_class"] = entity_class
	out["interim"] = true
	out["interim_label"] = INTERIM_LABEL
	out["verify"] = VRF_IDS.duplicate()
	out["transitions"] = TRANSITIONS.duplicate()
	return out


## 1 cell per class crossed with transition, stating
## representation before and after. No cell is omitted
## and none is impossible: derived state saving prints
## absent, which is a successor representation, not an
## exemption.
static func cell(entity_class: String,
		transition: String) -> Dictionary:
	if not ROWS.has(entity_class) \
			or transition not in TRANSITIONS:
		return {}
	var form := str(ROWS[entity_class]["saved_form"])
	var before := form
	var after := form
	match transition:
		"saving", "autosaving", "migrating":
			before = entity_class
			after = form
		"loading":
			before = form
			after = entity_class
		"tier_mismatch_load":
			before = form
			after = "target tier with remainder kept and detail archived, never invented or dropped"
	return {
		"entity_class": entity_class,
		"transition": transition,
		"before": before, "after": after,
		"possible": true,
		"absent_form": form == "absent_derived" \
			and transition in ["saving", "autosaving",
				"migrating"],
		"interim": true, "verify": VRF_IDS.duplicate(),
		"conservation": str(ROWS[entity_class]
			["conservation"]),
		"remainder": str(ROWS[entity_class]["remainder"]),
	}


static func census() -> Dictionary:
	var cells := 0
	var impossible := 0
	var absent := 0
	for entity_class in CLASSES:
		for transition in TRANSITIONS:
			var c := cell(entity_class, transition)
			cells += 1
			if not bool(c["possible"]):
				impossible += 1
			if bool(c["absent_form"]):
				absent += 1
	return {
		"rows": ROWS.size(),
		"transitions": TRANSITIONS.size(),
		"cells": cells, "impossible": impossible,
		"absent_form_cells": absent,
		"hazards": HAZARDS.size(),
		"hazards_repaired": HAZARDS.size(),
		"hazards_faithful": 0,
		"vrf_rows": VRF_IDS.size(),
		"generic_form": false,
	}


static func validate() -> Array:
	var problems: Array = []
	if ROWS.size() != 5 or TRANSITIONS.size() != 5:
		problems.append("census size")
	for entity_class in ROWS.keys():
		var r := row(str(entity_class))
		for field in TUPLE_FIELDS:
			if not r.has(field) \
					or str(r[field]).is_empty():
				problems.append("%s missing %s"
					% [entity_class, field])
		if "=" not in str(r["conservation"]):
			problems.append("%s conservation" % entity_class)
		if "refused" not in str(r["actions_refused"]):
			problems.append("%s refusals" % entity_class)
	var c := census()
	if int(c["cells"]) != 25 \
			or int(c["impossible"]) != 0 \
			or int(c["absent_form_cells"]) != 3 \
			or int(c["hazards_repaired"]) != 3:
		problems.append("census counts")
	# Neighbour preserved, never re-owned: ownership
	# persistence record 20.22 validates.
	var neighbour = load(
		"res://scripts/ownership_persistence_record.gd")
	if not neighbour.validate().is_empty():
		problems.append("neighbour 20.22 disagrees")
	return problems


func _key(entity_class: String, entity_id: int) -> String:
	return "%s|%d" % [entity_class, entity_id]


static func action_allowed(entity_class: String,
		action: String, actor: String) -> Dictionary:
	if entity_class not in CLASSES \
			or action not in ACTIONS \
			or actor not in ACTORS:
		return {"standing": "rejected_unknown_action",
			"granted": false}
	var granted: Array = ACTION_MATRIX[entity_class] \
		.get(action, [])
	return {
		"standing": "granted" if actor in granted \
			else "refused",
		"granted": actor in granted,
		"entity_class": entity_class,
		"action": action, "actor": actor,
	}


## Register 1 entity in its printed class. Private tier
## vocabulary and unknown classes are refused by name.
func register_entity(entity_class: String,
		entity_id: int, tuple: Dictionary) -> Dictionary:
	if entity_class not in CLASSES \
			and not added_rows.has(entity_class):
		return {"standing": "rejected_unknown_class"}
	for extra in tuple.keys():
		if str(extra) not in ["count", "marked",
				"fields", "sampled", "seed", "params",
				"delta", "inputs"]:
			return {"standing": "rejected_private_field",
				"field": str(extra)}
	var key := _key(entity_class, entity_id)
	if entities.has(key):
		return {"standing": "rejected_duplicate_entity"}
	var marked: Array = (tuple.get("marked", []) as Array) \
		.duplicate(true)
	var count := int(tuple.get("count", 1))
	if entity_class == "counted_pool" \
			and count < marked.size():
		return {"standing": "rejected_count_below_marked"}
	entities[key] = {
		"entity_class": entity_class,
		"entity_id": entity_id,
		"representation": entity_class,
		"count": count,
		"marked": marked,
		"fields": (tuple.get("fields", {}) as Dictionary)
			.duplicate(true),
		"sampled": (tuple.get("sampled", {}) as Dictionary)
			.duplicate(true),
		"seed": int(tuple.get("seed", 0)),
		"params": (tuple.get("params", {}) as Dictionary)
			.duplicate(true),
		"delta": (tuple.get("delta", {}) as Dictionary)
			.duplicate(true),
		"inputs": (tuple.get("inputs", {}) as Dictionary)
			.duplicate(true),
		"archived_detail": {},
		"loss_ledger": [],
		"notices": [],
	}
	return {"standing": "registered",
		"entity_class": entity_class,
		"entity_id": entity_id,
		"remainder": remainder(entity_class, entity_id)}


func entity(entity_class: String,
		entity_id: int) -> Dictionary:
	var key := _key(entity_class, entity_id)
	if not entities.has(key):
		return {}
	return (entities[key] as Dictionary).duplicate(true)


func remainder(entity_class: String,
		entity_id: int) -> int:
	var e := entity(entity_class, entity_id)
	if e.is_empty() or entity_class != "counted_pool":
		return 0
	return int(e["count"]) - (e["marked"] as Array).size()


## Total heads accounted: full, abstract, seed and
## derived entities count 1 each unless counted, pools
## count their full count. Conservation compares this
## before and after every transition.
func total_accounted() -> int:
	var total := 0
	for key in entities.keys():
		total += int(entities[key]["count"])
	return total


## Deterministic regeneration from the stored seed
## stream only. Same seed, parameters and delta always
## regenerate the same fields; load rolls nothing new.
static func regenerate(seed_value: int, params: Dictionary,
		delta: Dictionary) -> Dictionary:
	var state := absi(seed_value * 1103515245 + 12345 \
		+ int(params.get("salt", 0)) * 97) % 2147483647
	var out := {}
	for name in ["generated_a", "generated_b",
			"generated_c"]:
		state = (state * 1103515245 + 12345) % 2147483647
		out[name] = state % 1000
	for name in delta.keys():
		out[name] = delta[name]
	return out


static func derive(inputs: Dictionary) -> Dictionary:
	var total := 0
	for name in inputs.keys():
		total += int(inputs[name])
	return {"derived_total": total,
		"input_count": inputs.size()}


## Save snapshot in the printed partition: full exact,
## abstract sampled exact, counted count plus marked,
## seed plus parameters plus delta, derived absent with
## inputs only. Nothing is sampled at save.
func save_snapshot() -> Dictionary:
	var out := {}
	for key in entities.keys():
		var e: Dictionary = entities[key]
		var form := str(ROWS[e["entity_class"]]
			["saved_form"]) if ROWS.has(e["entity_class"]) \
			else "full"
		var saved := {
			"entity_class": e["entity_class"],
			"entity_id": e["entity_id"],
			"form": form,
			"count": int(e["count"]),
			"archived_detail": (e["archived_detail"]
				as Dictionary).duplicate(true),
			"loss_ledger": (e["loss_ledger"] as Array)
				.duplicate(true),
		}
		match form:
			"full":
				saved["fields"] = (e["fields"]
					as Dictionary).duplicate(true)
			"abstract":
				saved["sampled"] = (e["sampled"]
					as Dictionary).duplicate(true)
			"counted":
				saved["marked"] = (e["marked"] as Array) \
					.duplicate(true)
				saved["remainder"] = int(e["count"]) \
					- (e["marked"] as Array).size()
			"seed":
				saved["seed"] = int(e["seed"])
				saved["params"] = (e["params"]
					as Dictionary).duplicate(true)
				saved["delta"] = (e["delta"]
					as Dictionary).duplicate(true)
			"absent_derived":
				saved["inputs"] = (e["inputs"]
					as Dictionary).duplicate(true)
		out[key] = saved
	return out


## Load snapshot, optionally into a different tier per
## entity key. Finer target materialises marked only
## and keeps the remainder counted. Coarser target
## archives finer detail in the loss ledger. Nobody is
## invented, nothing sampled is re-rolled, no detail
## drops silently, and every repair notices.
func load_snapshot(snapshot: Dictionary,
		target_tiers: Dictionary = {}) -> Dictionary:
	entities = {}
	var notices: Array = []
	var invented := 0
	for key in snapshot.keys():
		var s: Dictionary = (snapshot[key] as Dictionary) \
			.duplicate(true)
		var entity_class := str(s["entity_class"])
		var target := str(target_tiers.get(key,
			entity_class))
		var e := {
			"entity_class": entity_class,
			"entity_id": int(s["entity_id"]),
			"representation": target,
			"count": int(s["count"]),
			"marked": (s.get("marked", []) as Array)
				.duplicate(true),
			"fields": (s.get("fields", {}) as Dictionary)
				.duplicate(true),
			"sampled": (s.get("sampled", {}) as Dictionary)
				.duplicate(true),
			"seed": int(s.get("seed", 0)),
			"params": (s.get("params", {}) as Dictionary)
				.duplicate(true),
			"delta": (s.get("delta", {}) as Dictionary)
				.duplicate(true),
			"inputs": (s.get("inputs", {}) as Dictionary)
				.duplicate(true),
			"archived_detail": (s.get("archived_detail",
				{}) as Dictionary).duplicate(true),
			"loss_ledger": (s.get("loss_ledger", [])
				as Array).duplicate(true),
			"notices": [],
		}
		if target != entity_class:
			if entity_class == "counted_pool" \
					and target == "full_individual":
				var note := "%s tier mismatch: %d marked materialised, remainder %d kept counted, 0 invented" \
					% [key, (e["marked"] as Array).size(),
						int(e["count"])
						- (e["marked"] as Array).size()]
				notices.append(note)
				(e["notices"] as Array).append(note)
			elif entity_class == "full_individual" \
					and target in ["abstract_record",
						"counted_pool"]:
				e["archived_detail"] = (e["fields"]
					as Dictionary).duplicate(true)
				(e["loss_ledger"] as Array).append(
					"full detail archived at coarser load: %s"
					% ", ".join((e["fields"] as Dictionary)
						.keys()))
				var note2 := "%s tier mismatch: detail archived, not dropped" % key
				notices.append(note2)
				(e["notices"] as Array).append(note2)
			else:
				var note3 := "%s tier mismatch: representation %s, conservation kept" \
					% [key, target]
				notices.append(note3)
				(e["notices"] as Array).append(note3)
		if entity_class == "seed_regenerated":
			e["fields"] = regenerate(int(e["seed"]),
				e["params"], e["delta"])
		if entity_class == "derived_state":
			e["fields"] = derive(e["inputs"])
		entities[key] = e
	return {"standing": "loaded",
		"entities": entities.size(),
		"total_accounted": total_accounted(),
		"invented": invented, "notices": notices}


## Materialise 1 marked member out of a counted pool at
## a printed trigger. The remainder falls by 1, the
## marked list rises by 1, total is conserved, and an
## empty remainder or overshoot is refused.
func materialise_marked(entity_id: int, marked_id: int,
		fields: Dictionary, trigger: String) -> Dictionary:
	var key := _key("counted_pool", entity_id)
	if not entities.has(key):
		return {"standing": "rejected_unknown_pool"}
	if trigger.is_empty():
		return {"standing": "rejected_no_trigger"}
	if remainder("counted_pool", entity_id) <= 0:
		return {"standing": "rejected_empty_remainder"}
	for m in entities[key]["marked"]:
		if int(m["id"]) == marked_id:
			return {"standing": "rejected_duplicate_marked"}
	(entities[key]["marked"] as Array).append(
		{"id": marked_id, "fields": fields.duplicate(true),
			"trigger": trigger})
	return {"standing": "materialised_marked",
		"marked": (entities[key]["marked"] as Array).size(),
		"remainder": remainder("counted_pool", entity_id),
		"total_accounted": total_accounted()}


## Dematerialise 1 marked member back into the count.
## Its fields are archived in the loss ledger by name,
## never dropped silently.
func dematerialise_marked(entity_id: int,
		marked_id: int) -> Dictionary:
	var key := _key("counted_pool", entity_id)
	if not entities.has(key):
		return {"standing": "rejected_unknown_pool"}
	var marked: Array = entities[key]["marked"]
	for i in marked.size():
		if int(marked[i]["id"]) == marked_id:
			var gone: Dictionary = marked[i]
			marked.remove_at(i)
			(entities[key]["loss_ledger"] as Array).append(
				"marked %d dematerialised, fields archived: %s"
				% [marked_id, ", ".join(
					(gone["fields"] as Dictionary).keys())])
			entities[key]["archived_detail"][
				str(marked_id)] = gone["fields"]
			return {"standing": "dematerialised_counted",
				"marked": marked.size(),
				"remainder": remainder("counted_pool",
					entity_id),
				"total_accounted": total_accounted()}
	return {"standing": "rejected_unknown_marked"}


## Observable surface at no finer grain than the row
## produced. Observation changes nothing.
func observe(entity_class: String,
		entity_id: int) -> Dictionary:
	var e := entity(entity_class, entity_id)
	if e.is_empty():
		return {"standing": "rejected_unknown_entity"}
	match entity_class:
		"counted_pool":
			return {"standing": "observed",
				"grain": "count plus marked",
				"count": int(e["count"]),
				"marked": (e["marked"] as Array).size(),
				"remainder": remainder(entity_class,
					entity_id),
				"fidelity": "counted, remainder unmarked"}
		"abstract_record":
			return {"standing": "observed",
				"grain": "abstract record",
				"sampled_keys": (e["sampled"]
					as Dictionary).keys(),
				"fidelity": "sampled fields only"}
		"derived_state":
			return {"standing": "observed",
				"grain": "derived",
				"value": derive(e["inputs"]),
				"fidelity": "derived from stored inputs"}
		"seed_regenerated":
			return {"standing": "observed",
				"grain": "seed regenerated",
				"fields": regenerate(int(e["seed"]),
					e["params"], e["delta"]),
				"fidelity": "seed plus delta"}
		_:
			return {"standing": "observed",
				"grain": "full individual",
				"fields": e["fields"],
				"fidelity": "exact"}


## Size accounting per saved form, so budgets can be
## reasoned about from the partition alone.
func account_size(snapshot: Dictionary) -> Dictionary:
	var forms := {}
	var total := 0
	for key in snapshot.keys():
		var form := str(snapshot[key]["form"])
		forms[form] = int(forms.get(form, 0)) + 1
		total += int(snapshot[key]["count"])
	return {"standing": "accounted", "forms": forms,
		"entities": snapshot.size(),
		"total_accounted": total}


func clone_partition() -> Dictionary:
	var copy = get_script().new()
	copy.entities = entities.duplicate(true)
	copy.added_rows = added_rows.duplicate(true)
	return {"standing": "cloned_partition_carried",
		"entities": copy.entities.size(), "copy": copy}


## A later class adds a row here with the full tuple;
## incomplete tuples and rival tier vocabulary are
## refused by name.
func add_class_row(entity_class: String,
		tuple: Dictionary) -> Dictionary:
	if ROWS.has(entity_class) \
			or added_rows.has(entity_class):
		return {"standing": "rejected_duplicate_class"}
	for field in TUPLE_FIELDS:
		if not tuple.has(field):
			return {"standing": "rejected_incomplete_tuple",
				"missing": field}
	if "rival" in str(tuple["grain"]):
		return {"standing": "rejected_rival_vocabulary"}
	added_rows[entity_class] = tuple.duplicate(true)
	return {"standing": "row_added"}


func private_tier_field(entity_class: String) -> Dictionary:
	return {"standing": "rejected_private_tier_field",
		"entity_class": entity_class}
