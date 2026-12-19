extends RefCounted
## Prompt 19.21 sole owner: kitchen transformation inheritance --
## what meals/drinks retain of inputs, seed/container fate,
## stacking equivalence key, permission re-check on output use.
## 19.1 keeps cook/brew permissions, 19.8 food screen, 19.15
## seed counting: cited, never restated. No rival provenance
## register. Every row prints full tuple: input material/state,
## transformation/consumer, exactness/substitution verdict,
## retained facts, byproduct/waste fate, provenance carried.
## Interim candidate/project-chosen/non-classic behind
## VERIFY-30.9-meal-provenance; consumers PARTIAL naming it.
## Hazard ruling (faithful-vs-repaired, VERIFY-flagged): poison/
## contaminant is RETAINED through cooking/brewing, never
## silently laundered and never silently repaired away; a
## contaminated output stays contaminated and named as such.
const REGISTER_IDS := ["VERIFY-30.9-meal-provenance"]
const OPEN_IDS := REGISTER_IDS
const FACTS := ["ingredient_identity", "species", "quality",
	"poison_contaminant", "seed_bearing", "ownership_forbidden"]
# transform: output_kind, retained per FACTS (true=kept in
# output, false=shed explicitly), seed fate, container fate,
# byproduct fate. Quality shed: output quality is the worker's
# (cook/brewer), never inherited from ingredient quality.
const ROWS := {
	"cook": {"output_kind": "prepared_meal",
		"retained": [true, true, false, true, false, false],
		"seed": "destroyed", "container": "none",
		"byproduct": "none; seed destroyed in cooking (19.1)"},
	"brew": {"output_kind": "drink",
		"retained": [true, true, false, true, false, false],
		"seed": "returned", "container": "barrel_retained",
		"byproduct": "seed returned with species identity"},
	"mill": {"output_kind": "powder",
		"retained": [true, true, false, true, false, false],
		"seed": "returned", "container": "bag_retained",
		"byproduct": "seed returned with species identity"},
	"press": {"output_kind": "glob",
		"retained": [true, true, false, true, false, false],
		"seed": "none", "container": "jug_retained",
		"byproduct": "wax cake from honeycomb, else none"},
	"render": {"output_kind": "tallow",
		"retained": [true, true, false, true, false, false],
		"seed": "none", "container": "none",
		"byproduct": "none"},
}
# Stacking key includes every fact that would average provenance
# if merged; ignores only stack_count and position.
const STACK_KEY_FACTS := ["output_kind", "ingredient_identity",
	"species", "quality", "poison_contaminant", "seed_bearing",
	"ownership_forbidden"]
const STACK_IGNORED := ["stack_count", "position", "age"]
# Output-use re-check: forbidden output refused for every use;
# cook/brew again re-checks 19.1 permission on the output
# definition (caller supplies that verdict, cited not restated);
# contaminated output is NOT gated at eat/drink/trade (hazard
# row above), only named. Seed-critical: cooking a seed-bearing
# output re-checks permission, never grandfathered.
const USE_ROWS := {
	"eat": "forbidden_refused; contaminant_named_not_gated",
	"drink": "forbidden_refused; contaminant_named_not_gated",
	"cook_again": "forbidden_refused; permission_rechecked",
	"brew_again": "forbidden_refused; permission_rechecked",
	"trade": "forbidden_refused; contaminant_named_not_gated",
}
static func row(transform: String) -> Dictionary:
	return (ROWS.get(transform, {}) as Dictionary).duplicate(true)
static func tuple_for(transform: String, input_desc: String) -> Array:
	var r := row(transform)
	if r.is_empty():
		return []
	var kept: Array = []
	for i in FACTS.size():
		kept.append(FACTS[i] + ("=kept" if bool(r["retained"][i])
			else "=shed"))
	return [input_desc, transform, "exact: no substitution",
		", ".join(kept), "seed:" + str(r["seed"])
		+ " container:" + str(r["container"]) + " "
		+ str(r["byproduct"]),
		"ingredient identity/species/contaminant carried forward"]
static func transform(inputs: Array, transform: String,
		permission_allowed: bool = true,
		output_quality: int = 0) -> Dictionary:
	# Forbidden input refused (19.1 gate); permission verdict is
	# 19.1's, supplied by caller. Contaminated input proceeds
	# and contaminates output (hazard row), never laundered.
	var r := row(transform)
	if r.is_empty() or inputs.is_empty():
		return {"ok": false, "reason": "unknown_transform"}
	if not permission_allowed:
		return {"ok": false, "reason": "permission_refused"}
	for it in inputs:
		if it is Dictionary and bool(it.get("forbidden", false)):
			return {"ok": false, "reason": "forbidden_input"}
	var identities: Array = []
	var species: Array = []
	var contaminated := false
	var seed_bearing := false
	for it in inputs:
		if not (it is Dictionary):
			continue
		identities.append(str(it.get("definition_id",
			it.get("name", it.get("kind", "")))))
		species.append(str(it.get("species",
			it.get("material", ""))))
		contaminated = contaminated or bool(
			it.get("contaminated", it.get("poisoned", false)))
		seed_bearing = seed_bearing or bool(
			it.get("seed_bearing", false))
	identities.sort()
	species.sort()
	var out := {"kind": str(r["output_kind"]),
		"ingredient_identity": identities, "species": species,
		"quality": output_quality,
		"contaminated": contaminated,
		"seed_bearing": seed_bearing
			and bool(r["retained"][4]),
		"forbidden": false, "owner": "",
		"transform": transform}
	var byproducts: Array = []
	if str(r["seed"]) == "returned" and seed_bearing:
		for sp in species:
			byproducts.append({"kind": "seed", "species": sp})
	if transform == "press":
		for it in inputs:
			if it is Dictionary and "honeycomb" in str(
					it.get("name", "")).to_lower():
				byproducts.append({"kind": "wax_cake"})
	return {"ok": true, "output": out, "byproducts": byproducts,
		"seed_fate": str(r["seed"]),
		"container_fate": str(r["container"]),
		"tuple": tuple_for(transform, ",".join(identities))}
static func stack_key(out: Dictionary) -> String:
	var parts: Array = [str(out.get("kind", ""))]
	var ids: Array = (out.get("ingredient_identity", [])
		as Array).duplicate()
	ids.sort()
	parts.append(",".join(ids))
	var sp: Array = (out.get("species", []) as Array).duplicate()
	sp.sort()
	parts.append(",".join(sp))
	parts.append("q" + str(int(out.get("quality", 0))))
	parts.append("contam" if bool(out.get("contaminated", false))
		else "clean")
	parts.append("seed" if bool(out.get("seed_bearing", false))
		else "noseed")
	parts.append("forbidden" if bool(out.get("forbidden", false))
		else "usable")
	parts.append("owner:" + str(out.get("owner", "")))
	return "|".join(parts)
static func can_stack(a: Dictionary, b: Dictionary) -> bool:
	return stack_key(a) == stack_key(b)
static func use_verdict(out: Dictionary, use: String,
		permission_allowed: bool = true) -> Dictionary:
	if not USE_ROWS.has(use):
		return {"ok": false, "reason": "unknown_use"}
	if bool(out.get("forbidden", false)):
		return {"ok": false, "reason": "forbidden_output",
			"rule": str(USE_ROWS[use])}
	if use in ["cook_again", "brew_again"] \
			and not permission_allowed:
		return {"ok": false, "reason": "permission_rechecked",
			"rule": str(USE_ROWS[use])}
	return {"ok": true, "rule": str(USE_ROWS[use]),
		"contaminant_named": bool(out.get("contaminated", false))}
static func consumer_status() -> Dictionary:
	return {"status": "PARTIAL", "open_ids": OPEN_IDS.duplicate()}
static func validate() -> Array:
	var e := []
	if ROWS.size() != 5:
		e.append("transform rows")
	for t in ROWS:
		if (ROWS[t]["retained"] as Array).size() != FACTS.size():
			e.append("retained cells " + t)
		if tuple_for(t, "x").size() != 6:
			e.append("tuple " + t)
		# Poison/contaminant never shed; quality never inherited.
		if not bool(ROWS[t]["retained"][3]):
			e.append("contaminant shed " + t)
		if bool(ROWS[t]["retained"][2]):
			e.append("quality inherited " + t)
	if USE_ROWS.size() != 5:
		e.append("use rows")
	return e
