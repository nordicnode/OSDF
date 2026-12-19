extends RefCounted
## Prompt 19.3 animals screen sole owner. Exact ref46:
## Creatures / Overall Training, Status: Domesticated,
## Creature ... D ... Owner, Unavailable red, cats
## Uninterested grey, owner blue, footer Enter/b/x/t/w/h.
## Kennels verdict: exists, build menu Kennels (k),
## interface HOTKEY_BUILDING_KENNEL + kennel catch/tame
## vermin bindings in genuine 0.47.05 interface.txt.
## Gates interim VRF-19.3-screen-gates; tameness cited
## VRF-180-tameness-decay owner Prompt 180.
const TitleCustody = preload("res://scripts/animal_title_custody.gd") # Prompt 19.29
const BulkIdentity = preload("res://scripts/bulk_livestock_identity.gd") # Prompt 19.39
const BirthDistribution = preload("res://scripts/livestock_birth_distribution.gd") # Prompt 19.42
const KnowledgeCeiling = preload("res://scripts/animal_knowledge_ceiling.gd") # Prompt 19.49
const LivestockLifecycle = preload("res://scripts/livestock_lifecycle_state_machine.gd") # Prompt 19.50
const CausalAttribution = preload("res://scripts/livestock_causal_attribution.gd") # Prompt 19.53
const LivestockAbsence = preload("res://scripts/livestock_absence_forms.gd") # Prompt 19.56
const LivestockSymmetry = preload("res://scripts/livestock_symmetry_forms.gd") # Prompt 19.59
const LivestockBoundary = preload("res://scripts/livestock_boundary_forms.gd") # Prompt 19.62
const VIEWS := ["Creatures", "Overall Training"]
const FOOTER := "829346: Scroll  Enter: Toggle pet availability.  b: Slaughter.  x: Geld. / t: Select trainer.  w: War training.  h: Hunting training."
const KENNELS := {"building": "Kennels", "exists": true,
	"menu_path": "b-k", "source": "interface.txt HOTKEY_BUILDING_KENNEL; build menu Kennels k"}
const WAR_TRAINABLE := ["dog", "wolf", "bear", "lion", "tiger",
	"leopard", "jaguar", "cheetah", "gorilla", "elephant"]
const HUNT_TRAINABLE := ["dog", "wolf", "cheetah", "leopard"]
static func is_cat(a: Dictionary) -> bool:
	var s := str(a.get("species", "")).to_lower()
	return s in ["cat", "kitten"] or s.ends_with("_cat")
static func is_male(a: Dictionary) -> bool:
	var s := str(a.get("sex", ""))
	if s != "":
		return s in ["M", "male"]
	return (int(a.get("id", 0)) & 1) == 0
static func is_pet(a: Dictionary) -> bool:
	return int(a.get("owner_id", 0)) > 0
static func listed(a: Dictionary) -> bool:
	if str(a.get("species", "")) == "dwarf":
		return false
	if not bool(a.get("tame", false)):
		return false
	if str(a.get("faction", "fortress")) != "fortress":
		return false
	if int(a.get("hp", 100)) <= 0 or bool(a.get("dead", false)):
		return false
	if int(a.get("tameness", 100)) <= 0:
		return false
	return true
static func training_stage(a: Dictionary) -> String:
	var t := str(a.get("training", ""))
	var tame := int(a.get("tameness", 100))
	if tame <= 0:
		return "wild"
	if bool(a.get("wild_caught", false)) and tame <= 49:
		return "reverting"
	if t in ["war", "hunting"]:
		return t
	if bool(a.get("training_pending", false)):
		return "training"
	return "domesticated"
static func owner_label(a: Dictionary, creatures: Array) -> String:
	if is_cat(a) and not is_pet(a):
		return "Uninterested"
	if is_pet(a):
		for c in creatures:
			if int(c.get("id", 0)) == int(a.get("owner_id", 0)):
				return "%s, %s" % [str(c.get("name", "")),
					str(c.get("profession", "Peasant"))]
		return "Unavailable"
	return "Available" if bool(a.get("pet_available", false)) else "Unavailable"
static func rows(creatures: Array, view: int = 0) -> Array:
	var out: Array = []
	for a in creatures:
		if not listed(a):
			continue
		out.append({"id": int(a["id"]), "species": str(a.get("species", "")),
			"name": str(a.get("name", "")), "male": is_male(a),
			"tame": true, "stray": not is_pet(a),
			"stage": training_stage(a),
			"trainer_id": int(a.get("trainer_id", 0)),
			"owner": owner_label(a, creatures),
			"pet_available": bool(a.get("pet_available", false)),
			"slaughter": bool(a.get("mark_slaughter", false)),
			"geld": bool(a.get("mark_geld", false)),
			"war": bool(a.get("mark_war", false)),
			"hunting": bool(a.get("mark_hunting", false))})
	if view == 1:
		out.sort_custom(_stage_cmp)
	return out
static func _stage_cmp(x: Dictionary, y: Dictionary) -> bool:
	if str(x["stage"]) != str(y["stage"]):
		return str(x["stage"]) < str(y["stage"])
	return int(x["id"]) < int(y["id"])
static func eligible(a: Dictionary, action: String) -> bool:
	if not listed(a):
		return false
	# Prompt 19.29: title bundle gates fortress orders;
	# pet/foreign/caged never under livestock rules.
	var right: String = {"slaughter": "slaughter",
		"geld": "gelding", "war": "war_hunting_assignment",
		"hunting": "war_hunting_assignment",
		"adoption": "sale_trade"}.get(action, "")
	if right != "" and action != "adoption" \
			and not TitleCustody.attempt(a, right)["ok"]:
		return false
	match action:
		"adoption":
			return not is_pet(a) and not is_cat(a)
		"slaughter":
			return not is_pet(a)
		"geld":
			return is_male(a) and not is_pet(a) \
				and not bool(a.get("gelded", false))
		"war":
			return str(a.get("species", "")).to_lower() in WAR_TRAINABLE
		"hunting":
			return str(a.get("species", "")).to_lower() in HUNT_TRAINABLE
		"trainer":
			return true
	return false
static func flag_field(action: String) -> String:
	return {"adoption": "pet_available", "slaughter": "mark_slaughter",
		"geld": "mark_geld", "war": "mark_war",
		"hunting": "mark_hunting"}.get(action, "")
static func job_type(action: String) -> String:
	return {"slaughter": "slaughter_animal", "geld": "geld_animal",
		"war": "train_war", "hunting": "train_hunting"}.get(action, "")
# Bulk tuple citing 20.14: exact ID set, fate per transition.
static func bulk_apply(ids: Array, action: String) -> Dictionary:
	var exact: Array = []
	for i in ids:
		if int(i) not in exact:
			exact.append(int(i))
	return {"action": action, "ids": exact}
static func fate(record: Dictionary, transition: String,
		surviving_ids: Array) -> Dictionary:
	# death/promotion/offload remove; regeneration/reclaim keep
	# only recorded surviving IDs, never newborn/namesake widen.
	var keep: Array = []
	if transition in ["regeneration", "reclaim", "save_load",
			"retire", "unretire"]:
		for i in record.get("ids", []):
			if int(i) in surviving_ids:
				keep.append(int(i))
	return {"action": str(record.get("action", "")), "ids": keep,
		"transition": transition}
static func transition_delta(transition: String) -> Dictionary:
	# Cite 441.2 unretire / 443.2 reclaim; interim preserved.
	return {"transition": transition, "delta": "preserved",
		"tameness": "decay only by cited 180 absence rule"}

# Prompt 19.39: bulk order identity binding delegates to
# bulk_livestock_identity (snapshot ID set at issuance,
# newcomers never captured, merged rows never merge
# orders). Action names map to its order vocabulary.
static func bulk_order(animals: Array, action: String,
		order_id: int, tick: int) -> Dictionary:
	var order: String = {"slaughter": "slaughter",
		"geld": "geld", "war": "train_war",
		"hunting": "train_hunting",
		"pasture": "pasture_assign",
		"trainer": "assign_trainer",
		"adoption": "adoption_availability"}.get(action, "")
	if order == "":
		return {"ok": false, "reason": "unknown_action"}
	return BulkIdentity.issue(order, order_id, animals, tick)


# Prompt 19.42: birth distribution delegates to
# livestock_birth_distribution (litter/sex/trait/
# maturation rows, unbounded streaks, no odds surface).
static func birth_distribution(outcome: String,
		species: String, caste: String,
		parents: String) -> Dictionary:
	return BirthDistribution.tuple_for(outcome, species,
		caste, parents)

# Prompt 19.49: animal knowledge ceiling delegates to
# animal_knowledge_ceiling (undiscovered/rumoured
# animals change no row, count or order; missing
# belief resolves only via sighting/corpse/report;
# unobserved state refreshes at observation only).
static func animal_knowledge_census() -> Dictionary:
	return {"rows": KnowledgeCeiling.census().size(),
		"verify_row": KnowledgeCeiling.VERIFY_ID,
		"hazards": KnowledgeCeiling.HAZARDS.size()}

static func animal_knowledge_surface(
		state: Dictionary) -> Dictionary:
	return KnowledgeCeiling.surface(state)

# Prompt 19.50: livestock lifecycle state machine
# delegates to livestock_lifecycle_state_machine
# (terminal branches absorbing, reversible states
# reverse only by rowed guards, part-done states
# never restore whole, residue per ledger).
static func lifecycle_census() -> Dictionary:
	return {"rows": LivestockLifecycle.census().size(),
		"verify_row": LivestockLifecycle.VERIFY_ID,
		"hazards": LivestockLifecycle.HAZARDS.size()}

static func lifecycle_apply(animal: Dictionary,
		transition: String,
		ctx: Dictionary = {}) -> Dictionary:
	return LivestockLifecycle.apply(animal,
		transition, ctx)


# Prompt 19.53: livestock causal attribution
# delegates to livestock_causal_attribution
# (kill credit actor, pet grief blame shared
# orderer/actor, environmental exits blame no
# owner, trainer credit split over rowed trainers,
# butchery last-toucher link carries neither).
static func causal_census() -> Dictionary:
	return {"rows": CausalAttribution.census().size(),
		"verify_row": CausalAttribution.VERIFY_ID,
		"hazards": CausalAttribution.HAZARDS.size()}

static func causal_attribute(event: Dictionary) -> Dictionary:
	return CausalAttribution.attribute(event)

# Prompt 19.56: livestock absence forms delegate to
# livestock_absence_forms (empty pen/pasture persists
# and never auto-fills, zero-match bulk order waits
# and substitutes nobody, ownerless and trainerless
# are distinct negations, missing member struck with
# assignment retained).
static func absence_census() -> Dictionary:
	return {"rows": LivestockAbsence.census().size(),
		"verify_row": LivestockAbsence.VERIFY_ID,
		"hazards": LivestockAbsence.HAZARDS.size()}

static func absence_evaluate(state: Dictionary) -> Dictionary:
	return LivestockAbsence.evaluate(state)


# Prompt 19.59: livestock symmetry forms delegate to
# livestock_symmetry_forms (reciprocal owner/pet
# links create and sever both back-references, one-way
# links render forward side only with no reciprocal
# obligation, pen entry and exit priced separately,
# mirrored pen assignments unchanged, husbandry acts
# forward-only with no reverse).
static func symmetry_census() -> Dictionary:
	return {"rows": LivestockSymmetry.census().size(),
		"verify_row": LivestockSymmetry.VERIFY_ID,
		"hazards": LivestockSymmetry.HAZARDS.size()}

static func symmetry_link(surface: String,
		form: String, forward_id: int,
		reverse_id: int) -> Dictionary:
	return LivestockSymmetry.make_link(
		surface, form, forward_id, reverse_id)


# Prompt 19.62: livestock boundary forms delegate to
# livestock_boundary_forms (pasture/pen capacity
# inclusive at the edge, one past refused unassigned
# with reason, grazer saturation gradient with
# starving cliff and hysteresis dead band, trainer
# cap queue waits, readiness latches at threshold).
static func boundary_census() -> Dictionary:
	return {"rows": LivestockBoundary.census().size(),
		"verify_row": LivestockBoundary.VERIFY_ID,
		"hazards": LivestockBoundary.HAZARDS.size()}

static func boundary_admit(cap: int, assigned: Array,
		animal_id: int) -> Dictionary:
	return LivestockBoundary.admit(
		cap, assigned, animal_id)

static func boundary_grazing(tiles: int, grazers: int,
		was_saturated: bool) -> Dictionary:
	return LivestockBoundary.grazing(
		tiles, grazers, was_saturated)
