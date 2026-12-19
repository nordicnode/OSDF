extends RefCounted
## Prompt 19.24 sole owner: seed provenance chain -- return,
## identity, viability degradation per transformation/storage.
## 19.15 counting/permissions/no-warning, 19.21 inheritance
## fields, 14.27 degradation periods: cited, never restated.
## Genuine 0.47.05 pins: reaction_other BREW_DRINK_FROM_PLANT,
## BREW_DRINK_FROM_PLANT_GROWTH, PROCESS_PLANT_TO_BAG,
## MAKE_SHEET_FROM_PLANT, MAKE_SLURRY_FROM_PLANT each print
## [PRODUCT:100:1:SEEDS:NONE:GET_MATERIAL_FROM_REAGENT:plant:
## SEED_MAT]; plant_standard [SEED:name:plural:...:LOCAL_PLANT
## _MAT:SEED] species-specific seed identity; MILL_SEEDS_NUTS
## _TO_PASTE consumes [REAGENT:seeds:1:SEEDS...][UNROTTEN];
## d_init SPECIFIC_SEED_CAP:200 FORTRESS_SEED_CAP:3000, over
## cap periodically removed oldest/most worthless first.
## Cook destroys seed (19.15/19.21). Eat-raw/mill-plant/
## process-thread/barrel return: research-industries seed
## return eating/brewing/milling/processing, interim rows.
## Remaining cells candidate interim project-chosen non-classic
## behind VERIFY-30.12-seed-return; consumers PARTIAL.
const REGISTER_IDS := ["VERIFY-30.12-seed-return"]
const OPEN_IDS := REGISTER_IDS
const SPECIFIC_CAP := 200
const FORTRESS_CAP := 3000
# verdict: returned|destroyed|consumed|none|retained_in_output
const ROWS := {
	"eat_raw": {"verdict": "returned", "pin": "interim_research"},
	"cook": {"verdict": "destroyed", "pin": "19.15_19.21"},
	"brew_plant": {"verdict": "returned", "pin": "raw_reaction"},
	"brew_fruit": {"verdict": "returned", "pin": "raw_reaction"},
	"mill_plant": {"verdict": "returned", "pin": "19.21_interim"},
	"mill_seeds_to_paste": {"verdict": "consumed", "pin": "raw_reaction"},
	"press_oil_from_seed": {"verdict": "consumed", "pin": "interim"},
	"press_honeycomb": {"verdict": "none", "pin": "19.21"},
	"process_to_bag": {"verdict": "returned", "pin": "raw_reaction"},
	"process_to_barrel": {"verdict": "returned", "pin": "interim_research"},
	"process_to_thread": {"verdict": "returned", "pin": "interim_research"},
	"extract_from_plant": {"verdict": "none", "pin": "interim"},
	"make_sheet_from_plant": {"verdict": "returned", "pin": "raw_reaction"},
	"make_slurry_from_plant": {"verdict": "returned", "pin": "raw_reaction"},
	"plant_seed": {"verdict": "consumed", "pin": "interim"},
}
# Identity on return, every transformation alike (raw SEED_MAT
# is LOCAL_PLANT_MAT:SEED of the input species): species
# preserved, never generalised; quality reset (seed items
# carry no quality); origin plant/biome provenance dropped,
# consequence: returned seed plants its own species only.
const IDENTITY := {"species": "preserved", "quality": "reset",
	"origin_provenance": "dropped",
	"planting_consequence": "own_species_only"}
# Storage viability: no viability clock in stockpile/bag/
# forbidden/carried interim; refuse rots per 14.27 cited;
# rotten seed is not viable and not plantable (UNROTTEN
# reagent pin); caps remove oldest/worthless, not degrade.
const STORAGE := {
	"stockpiled": "viable_no_clock_interim",
	"contained_in_bag": "viable_no_clock_interim",
	"forbidden": "viable_unusable_until_unforbidden",
	"carried": "viable_no_clock_interim",
	"refuse": "rots_14.27_cited_then_not_viable",
	"over_cap": "removed_oldest_worthless_first",
}
# Display ruling (19.15 cited): count only, no viability
# band; viable-looking count permitted only because no
# stored-viability degradation exists interim and rotten
# seed leaves the viable pool; faithful-vs-repaired row
# VERIFY-flagged, never silent.
const DISPLAY := {"form": "count_only_no_viability_band",
	"rotten_in_viable_count": false,
	"hazard_ruling": "faithful_candidate_verify_flagged"}
static func row(t: String) -> Dictionary:
	return (ROWS.get(t, {}) as Dictionary).duplicate(true)
static func tuple_for(t: String, input_desc: String) -> Array:
	var r := row(t)
	if r.is_empty():
		return []
	return [input_desc, t, "exact: no substitution",
		"species=preserved quality=reset origin=dropped",
		"seed:" + str(r["verdict"]) + " pin:" + str(r["pin"]),
		"species lineage carried forward; count per 19.15"]
static func apply(t: String, input_item: Dictionary) -> Dictionary:
	# No return counts asserted (spec): verdict + identity
	# only; seed_bearing false returns nothing on any row.
	var r := row(t)
	if r.is_empty():
		return {"ok": false, "reason": "unknown_transformation"}
	var bearing := bool(input_item.get("seed_bearing", false))
	var verdict := str(r["verdict"]) if bearing else "none"
	var out := {"ok": true, "verdict": verdict,
		"tuple": tuple_for(t, str(input_item.get("species",
			input_item.get("name", ""))))}
	if verdict == "returned":
		out["returned_seed"] = {"kind": "seed",
			"species": str(input_item.get("species", "")),
			"quality": 0, "viable": true}
	return out
static func storage_verdict(state: String, rotten: bool) -> Dictionary:
	if rotten:
		return {"viable": false, "plantable": false,
			"rule": "rotten_not_viable"}
	if not STORAGE.has(state):
		return {"viable": false, "plantable": false,
			"rule": "unknown_state"}
	return {"viable": true,
		"plantable": state != "forbidden",
		"rule": str(STORAGE[state])}
static func cap_excess(specific_count: int,
		fortress_count: int) -> Dictionary:
	return {"specific_excess": maxi(0,
			specific_count - SPECIFIC_CAP),
		"fortress_excess": maxi(0,
			fortress_count - FORTRESS_CAP),
		"removal": "oldest_most_worthless_first"}
static func display_count(seeds: Array) -> Dictionary:
	# Count only; rotten excluded from viable count.
	var viable := 0
	for s in seeds:
		if s is Dictionary and not bool(s.get("rotten", false)):
			viable += maxi(1, int(s.get("stack_count", 1)))
	return {"displayed": viable, "form": DISPLAY["form"],
		"viability_band": false}
static func consumer_status() -> Dictionary:
	return {"status": "PARTIAL", "open_ids": OPEN_IDS.duplicate()}
static func validate() -> Array:
	var e := []
	if ROWS.size() != 15:
		e.append("rows")
	for t in ROWS:
		if tuple_for(t, "x").size() != 6:
			e.append("tuple " + t)
	if str(IDENTITY["species"]) != "preserved":
		e.append("identity")
	if SPECIFIC_CAP != 200 or FORTRESS_CAP != 3000:
		e.append("caps")
	return e
