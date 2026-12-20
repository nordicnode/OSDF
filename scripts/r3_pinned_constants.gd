class_name R3PinnedConstants
extends RefCounted
## Discharge batch 11 sole owner for
## R3 pinned corrections (research
## 2026-12-20 r3): container capacity
## arithmetic, quality value multipliers,
## farming yield formula. No live
## consumers rewired yet; owners/spec
## records corrected to these pins,
## PARTIAL until wired and staged.
## Bins: capacity 60000 cm3, bar/block
## volume 6000 cm3, so 10 per bin in
## 0.47.05. 12 is v50+, 5 is v0.34;
## both wrong here. Barrel=pot=60000.
const BIN_CAPACITY_CM3 := 60000
const BARREL_CAPACITY_CM3 := 60000
const POT_CAPACITY_CM3 := 60000
const BAG_CAPACITY_CM3 := 60000
const BAR_VOLUME_CM3 := 6000
const BLOCK_VOLUME_CM3 := 6000
const BARS_PER_BIN := 10
const BLOCKS_PER_BIN := 10
static func max_in_container(capacity_cm3: int, item_volume_cm3: int) -> int:
	if capacity_cm3 < 0 or item_volume_cm3 < 1:
		return -1
	return capacity_cm3 / item_volume_cm3
static func fits_in_bin(count: int, item_volume_cm3: int) -> bool:
	if count < 0 or item_volume_cm3 < 1:
		return false
	return count * item_volume_cm3 <= BIN_CAPACITY_CM3
## Quality value multipliers 0.47.05:
## none/well/finely/superior/exceptional/
## masterful = 1/2/3/4/5/12, artifact
## 120, no flat bonus. v50 1.1-2 plus
## flat is a version trap, never import.
const QUALITY_MULTIPLIERS := [1, 2, 3, 4, 5, 12]
const ARTIFACT_MULTIPLIER := 120
static func quality_multiplier(quality: int, artifact: bool = false) -> int:
	if artifact:
		return ARTIFACT_MULTIPLIER
	if quality < 0 or quality >= QUALITY_MULTIPLIERS.size():
		return -1
	return QUALITY_MULTIPLIERS[quality]
static func item_value(base_value: int, material_value: int, quality: int, artifact: bool = false) -> int:
	var m := quality_multiplier(quality, artifact)
	if base_value < 0 or material_value < 0 or m < 0:
		return -1
	return base_value * material_value * m
## Farming yield, planter Grower at
## planting capped 20: base 1, five
## checks rand(5)<s, rand(10)<s,
## rand(15)<s, rand(20)<s,
## rand(25)<s AND rand(3)==0, each
## passed adds rand(2) (0 or 1).
## Fertilisation adds one rand(2) per
## 25% step (0-4 steps). Range
## 1..6+steps, never 0. Potash cost
## floor(tiles/4)+1, one season.
const YIELD_SKILL_CAP := 20
const YIELD_CHECK_SIZES := [5, 10, 15, 20, 25]
static func yield_pass_probabilities(skill: int) -> Array:
	if skill < 0:
		return []
	var s := mini(skill, YIELD_SKILL_CAP)
	var out: Array = []
	for i in 4:
		out.append(float(mini(s, YIELD_CHECK_SIZES[i])) / float(YIELD_CHECK_SIZES[i]))
	out.append(float(mini(s, 25)) / 25.0 / 3.0)
	return out
static func expected_yield(skill: int, fertiliser_steps: int = 0) -> float:
	if skill < 0 or fertiliser_steps < 0 or fertiliser_steps > 4:
		return -1.0
	var total := 1.0 + 0.5 * float(fertiliser_steps)
	for p in yield_pass_probabilities(skill):
		total += 0.5 * float(p)
	return total
static func yield_range(fertiliser_steps: int = 0) -> Array:
	if fertiliser_steps < 0 or fertiliser_steps > 4:
		return []
	return [1, 6 + fertiliser_steps]
static func potash_needed(plot_tiles: int) -> int:
	if plot_tiles < 1:
		return -1
	return plot_tiles / 4 + 1
static func census() -> Dictionary:
	return {"bars_per_bin": BARS_PER_BIN, "quality_grades": QUALITY_MULTIPLIERS.size(), "artifact_multiplier": ARTIFACT_MULTIPLIER, "yield_checks": YIELD_CHECK_SIZES.size(), "label": "pinned R3, PARTIAL until wired/staged"}
