extends RefCounted
## Prompt 19.1: kitchen screen cook/brew permissions, sole owner.
## Exact evidence ref47-status-kitchen (genuine 0.47.05): category
## labels "Vegetables/fruit/leaves Seeds Drinks Meat/fish/other",
## Ingredient Type / Number / Permissions, green names, magenta ?
## counts, blue Cook/Brew, grey ----, footer c/b/Tab. Spec comma
## category names and Tab-cycles-status-tabs struck vs ref47:
## Tab changes kitchen category. interface.txt KITCHEN_COOK c,
## KITCHEN_BREW b, D_STATUS z; entry z then B per spec.
## Defaults interim candidate/project-chosen non-classic behind
## VRF-19.1-seed-cooking-default, VRF-19.1-kitchen-drink,
## VRF-19.1-kitchen-tallow, VRF-19.1-kitchen-plant,
## VRF-19.1-permission-keying, VRF-19.1-owner-after-deadline-1.
## Bookkeeper counts cite Prompt 19.7 interim table by value:
## levels 1-5, sigfigs 1/2/3/4/unlimited, ? thresholds
## 10/100/1000/10000/never, truncate toward zero, 0 unqualified.
const CATEGORIES := ["Vegetables/fruit/leaves", "Seeds", "Drinks",
	"Meat/fish/other"]
const SPEC_CATEGORIES := ["Vegetables, fruit, and leaves", "Seeds",
	"Drinks", "Meat, fish, and others"]
const Inheritance19 = preload("res://scripts/kitchen_transformation_inheritance.gd")
const Yield19 = preload("res://scripts/kitchen_yield_measurement.gd")
const Identity19 = preload("res://scripts/kitchen_transformation_identity.gd")
const Distribution19 = preload("res://scripts/kitchen_yield_distribution.gd")
const Atomicity19 = preload("res://scripts/kitchen_consumption_atomicity.gd")
const FoodRights19 = preload("res://scripts/food_entitlement_rights.gd")
const Decay19 = preload("res://scripts/food_seed_decay_lifecycle.gd") # Prompt 19.52
const Causal19 = preload("res://scripts/food_seed_causal_attribution.gd") # Prompt 19.55
const Absence19 = preload("res://scripts/food_seed_absence_forms.gd") # Prompt 19.58
const Symmetry19 = preload("res://scripts/food_seed_symmetry_forms.gd") # Prompt 19.61
const Boundary19 = preload("res://scripts/food_seed_boundary_forms.gd") # Prompt 19.64
const FOOTER := "c: Toggle cook.  b: Toggle brew.    Tab: Change category."

static func _kind(it: Dictionary) -> String:
	return str(it.get("kind", it.get("type", ""))).to_lower()
static func _name(it: Dictionary) -> String:
	return str(it.get("name", it.get("label", "")))
static func definition_id(it: Dictionary) -> String:
	# Stable definition identity from raw snapshot, never row index;
	# name only as last-resort when no definition identity exists.
	for k in ["definition_id", "def_id", "raw_id", "material_id"]:
		if str(it.get(k, "")) != "":
			return str(it[k])
	return _kind(it) + ":" + str(it.get("material", "")).to_lower()
static func classify(it: Dictionary) -> int:
	if it.has("kitchen_category"):
		return clampi(int(it["kitchen_category"]), 0, 3)
	var k := _kind(it)
	var nm := _name(it).to_lower()
	if k in ["seed", "seeds", "spawn"] or " spawn" in nm \
			or nm.ends_with(" seeds"):
		return 1
	if k in ["drink", "ale", "beer", "wine", "mead", "rum", "booze"]:
		return 2
	if k in ["meat", "fish", "egg", "cheese", "tallow", "fat",
			"prepared_meal", "meal", "glob", "paste", "powder"] \
			or "tallow" in nm or "cheese" in nm:
		return 3
	if k in ["plant", "plant_food", "fruit", "vegetable", "leaves",
			"leaf", "food"] or bool(it.get("edible", false)):
		return 0
	return -1
static func capability(it: Dictionary, cat: int) -> Dictionary:
	if it.has("can_cook") or it.has("can_brew"):
		return {"cook": bool(it.get("can_cook", false)),
			"brew": bool(it.get("can_brew", false))}
	match cat:
		0: return {"cook": true, "brew": true}
		1: return {"cook": true, "brew": false}
		2: return {"cook": true, "brew": false}
		_: return {"cook": true, "brew": false}
static func defaults(it: Dictionary, cat: int) -> Dictionary:
	var nm := _name(it).to_lower()
	var k := _kind(it)
	if cat == 2:
		return {"cook": false, "brew": true} # a-C7 drink 0/1
	if "tallow" in nm or k == "tallow":
		return {"cook": false, "brew": false} # a-C7 tallow 0/0
	if cat == 0:
		return {"cook": true, "brew": true} # a-C7 plant 1/1
	if cat == 1:
		# a-C5: seed/spawn cooking permitted by default interim.
		return {"cook": true, "brew": false}
	return {"cook": true, "brew": false}
static func ensure_permission(perms: Dictionary, it: Dictionary) -> Dictionary:
	var did := definition_id(it)
	if perms.has(did) and not bool((perms[did] as Dictionary).get("tombstoned", false)):
		return perms[did]
	var cat := classify(it)
	var d := defaults(it, cat)
	var cap := capability(it, cat)
	var entry := {"definition_id": did, "category": cat,
		"name": _name(it), "cook": bool(d["cook"]),
		"brew": bool(d["brew"]), "can_cook": bool(cap["cook"]),
		"can_brew": bool(cap["brew"]), "tombstoned": false}
	perms[did] = entry
	return entry
static func count_display(n: int, level: int = 1) -> String:
	# Prompt 19.7 interim table cited by value, sole owner there.
	if n <= 0:
		return "0"
	var lv := clampi(level, 1, 5)
	if lv >= 5:
		return str(n)
	var thresholds := [10, 100, 1000, 10000]
	if n < int(thresholds[lv - 1]):
		return str(n)
	var sig := lv # 1..4 significant figures
	var mag := 1
	while mag * 10 <= n:
		mag *= 10
	var unit := mag
	for i in range(sig - 1):
		unit = maxi(1, unit / 10)
	return "%d?" % ((n / unit) * unit)
static func _usable(it: Dictionary) -> bool:
	return not bool(it.get("forbidden", false)) \
		and not bool(it.get("rotten", false)) \
		and not bool(it.get("unavailable", false))
static func rows(items: Array, perms: Dictionary, cat: int,
		level: int = 1) -> Array:
	var by := {}
	for it in items:
		if not (it is Dictionary) or not _usable(it):
			continue
		if classify(it) != cat:
			continue
		var entry := ensure_permission(perms, it)
		var did := str(entry["definition_id"])
		if not by.has(did):
			by[did] = {"definition_id": did, "name": _name(it),
				"category": cat, "count": 0,
				"cook": bool(entry["cook"]), "brew": bool(entry["brew"]),
				"can_cook": bool(entry["can_cook"]),
				"can_brew": bool(entry["can_brew"])}
		by[did]["count"] = int(by[did]["count"]) \
			+ maxi(1, int(it.get("stack_count", it.get("count", 1))))
	var out: Array = by.values()
	for r in out:
		r["display"] = count_display(int(r["count"]), level)
		r["approx"] = str(r["display"]).ends_with("?")
	out.sort_custom(func(a, b): return str(a["name"]) < str(b["name"]))
	return out
static func toggle(perms: Dictionary, did: String, which: String) -> Dictionary:
	if which not in ["cook", "brew"] or not perms.has(did):
		return {"ok": false, "reason": "no_entry"}
	var e: Dictionary = perms[did]
	if bool(e.get("tombstoned", false)):
		return {"ok": false, "reason": "tombstoned"}
	if not bool(e.get("can_" + which, false)):
		return {"ok": false, "reason": "not_applicable"}
	e[which] = not bool(e[which])
	return {"ok": true, "definition_id": did, "which": which,
		"value": bool(e[which])}
static func permitted(perms: Dictionary, it: Dictionary, which: String) -> bool:
	var e := ensure_permission(perms, it)
	return bool(e.get("can_" + which, false)) and bool(e.get(which, false))
static func job_allowed(perms: Dictionary, jtype: String,
		extra: Dictionary) -> bool:
	# Manager orders and workshop jobs share this gate, no back door.
	var which := ""
	if jtype in ["cook_meal", "prepare_meal", "cook"]:
		which = "cook"
	elif jtype in ["brew_drink", "brew"]:
		which = "brew"
	else:
		return true
	var did := str(extra.get("ingredient_definition_id", ""))
	if did == "" and extra.get("ingredient") is Dictionary:
		return permitted(perms, extra["ingredient"], which)
	if did == "" or not perms.has(did):
		return true # unidentified ingredient: producer must identify
	var e: Dictionary = perms[did]
	return not bool(e.get("tombstoned", false)) \
		and bool(e.get("can_" + which, false)) and bool(e.get(which, false))
static func migrate(perms: Dictionary, definitions: Array) -> Dictionary:
	# Reordered definitions keep permissions by identity; vanished
	# tombstoned never shifted; new take printed defaults.
	var present := {}
	var added: Array = []
	for d in definitions:
		if not (d is Dictionary):
			continue
		var did := definition_id(d)
		present[did] = true
		if not perms.has(did) or bool((perms[did] as Dictionary).get("tombstoned", false)):
			ensure_permission(perms, d)
			added.append(did)
	var tombstoned: Array = []
	for did in perms.keys():
		if not present.has(did) \
				and not bool((perms[did] as Dictionary).get("tombstoned", false)):
			(perms[did] as Dictionary)["tombstoned"] = true
			tombstoned.append(did)
	return {"added": added, "tombstoned": tombstoned}
static func seed_outcome(action: String) -> Dictionary:
	# Asymmetry: cooking destroys seed, brewing/eating/processing
	# return it. Acceptance tests this, not only toggles.
	match action:
		"cook": return {"seed_destroyed": true, "seed_returned": false}
		"brew", "eat", "process":
			return {"seed_destroyed": false, "seed_returned": true}
	return {"seed_destroyed": false, "seed_returned": false}

static func transform_output(inputs: Array, transform: String,
		permission_allowed: bool = true,
		output_quality: int = 0) -> Dictionary:
	# Prompt 19.21 owner: retained facts/seed/container/stacking.
	return Inheritance19.transform(inputs, transform,
		permission_allowed, output_quality)

# Prompt 19.30 wiring: kitchen cook/brew consults food
# entitlement (seed reserve, personal, foreign refused).
static func entitlement_allowed(it: Dictionary,
		actor: Dictionary, which: String) -> bool:
	return bool(FoodRights19.attempt(it, actor, which)["ok"])

static func transform_yield(family: String, form: String,
		stacks: Array, draw: int = -1) -> Dictionary:
	# Prompt 19.36 owner: yield measurement, per-job pooled
	# rounding, remainder returned to source stacks.
	return Yield19.convert(family, form, stacks, draw)

# Prompt 19.38 wiring: identity/continuity of predecessor
# references across transformation and serving split.
static func transform_identity(inputs: Array, transform: String,
		job_id: String, next_id: int) -> Dictionary:
	return Identity19.transform_identity(inputs, transform,
		job_id, next_id)

static func transform_distribution(outcome: String,
		transform: String, skill: String, ingredient: String,
		batch: String) -> Dictionary:
	# Prompt 19.41 owner: yield/quality/spoilage distribution,
	# support and reroll boundary; no odds surface invented.
	return Distribution19.tuple_for(outcome, transform, skill,
		ingredient, batch)

static func consumption_atomicity_census() -> Dictionary:
	# Prompt 19.45 owner: whole-recipe claim, rollback
	# and competing-job winner; no marker invented.
	return {"rows": Atomicity19.census().size(),
		"verify_row": Atomicity19.REGISTER_IDS[0],
		"status": Atomicity19.consumer_status()["status"]}
static func consumption_atomicity_submit(state: Dictionary,
		jobs: Array) -> Dictionary:
	return Atomicity19.submit_jobs(state, jobs)

static func decay_lifecycle_census() -> Dictionary:
	# Prompt 19.52 owner: food/seed decay lifecycle;
	# no freshness/rot/miasma marker invented.
	return {"rows": Decay19.census().size(),
		"verify_row": Decay19.VERIFY_ID,
		"status": "PARTIAL"}
static func decay_apply(stack: Dictionary,
		transition: String,
		opts: Dictionary = {}) -> Dictionary:
	return Decay19.apply(stack, transition, opts)

static func causal_attribution_census() -> Dictionary:
	# Prompt 19.55 owner: food/seed causal attribution;
	# no credit/blame marker invented.
	return {"rows": Causal19.census().size(),
		"verify_row": Causal19.VERIFY_ID,
		"status": "PARTIAL"}
static func causal_attribute(event: Dictionary) -> Dictionary:
	return Causal19.attribute(event)

static func food_seed_absence_census() -> Dictionary:
	# Prompt 19.58 owner: food/seed absence forms;
	# no empty/zero/unassigned marker invented.
	return {"rows": Absence19.census().size(),
		"verify_row": Absence19.VERIFY_ID,
		"template_owner": Absence19.TEMPLATE_OWNER,
		"status": "PARTIAL"}
static func food_seed_absence_evaluate(
		state: Dictionary) -> Dictionary:
	return Absence19.evaluate(state)

static func food_seed_symmetry_census() -> Dictionary:
	# Prompt 19.61 owner: food/seed symmetry forms;
	# no reverse/reciprocal marker invented.
	return {"rows": Symmetry19.census().size(),
		"verify_row": Symmetry19.VERIFY_ID,
		"template_owner": Symmetry19.TEMPLATE_OWNER,
		"status": "PARTIAL"}

static func food_seed_boundary_census() -> Dictionary:
	# Prompt 19.64 owner: food/seed boundary forms;
	# no capacity/saturation/spoilage marker invented.
	return {"rows": Boundary19.census().size(),
		"verify_row": Boundary19.VERIFY_ID,
		"template_owner": Boundary19.TEMPLATE_OWNER,
		"status": "PARTIAL"}
