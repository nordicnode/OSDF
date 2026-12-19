class_name EmbarkScaleRatio
extends RefCounted
## Prompt 3.5 sole owner: scale-ratio consumer contract from
## embark (Local) tile to Region tile to World tile, and what
## straddles those boundaries. Host geometry cited Prompt 3.2,
## geometry ratios cited Prompt 42.13, scale-tier template cited
## Prompt 70.26, mesh cited Prompt 42.4; none restated or
## re-derived here, and no private ratio is minted.
## Genuine evidence (audit-a-3-4): embark screen shows three
## distinct panes Local / Region / World (capture 75), so region
## and local are not synonyms; world_gen presets pin DIM values
## 257/129/65/33/17 only, unit and ratio to Local tiles unstated.
## No genuine text states any ratio, rounding direction,
## straddling-feature ownership or materialisation rule.
## Every row below is candidate, interim, project-chosen,
## non-classic behind VERIFY-34.15-scale. Classic silence prints
## as absence: no ratio number is baked in. No live consumer is
## rewired by this prompt; consumers cite this owner going
## forward. PARTIAL while the VERIFY row is open.
const VERIFY_ROW := "VERIFY-34.15-scale"
const INTERIM := "candidate interim project-chosen non-classic PARTIAL"
const RATIO_CITATION := "geometry ratio cited Prompt 42.13, not printed or minted here"
const TEMPLATE_CITATION := "scale-tier tuple cited Prompt 70.26 template"
# One rounding direction for every consumer, interim: floor
# toward the origin tile, half-open ownership as cited from 3.2.
const ROUNDING := "floor toward origin, half-open [0,ratio) ownership (interim)"
const CLASSES := ["embark_tile", "region_tile", "world_tile",
	"river", "road", "site_footprint", "biome_edge",
	"population_pool"]
const STRADDLING := ["river", "road", "site_footprint",
	"biome_edge", "population_pool"]
const TRANSITIONS := ["embark_to_region", "region_to_world",
	"world_to_embark", "straddle_embark_region_boundary",
	"straddle_region_world_boundary"]
const ACTIONS := ["transform", "round", "own_straddling_part",
	"simulate_straddling_part", "hand_across_boundary"]
const CONSUMERS := ["embark_screen", "minimap", "travel",
	"worldgen", "simulation"]

# Representation per class at each tier, interim: tiles are
# abstract records above their own grain; straddling features
# are pools/counts above embark grain, individuals at it.
static func representation(cls: String, tier: String) -> String:
	if cls == "embark_tile":
		return "full individual" if tier == "embark" else "abstract record"
	if cls == "region_tile":
		return "full individual" if tier == "region" else "abstract record"
	if cls == "world_tile":
		return "full individual" if tier == "world" else "abstract record"
	if cls == "population_pool":
		return "pool" if tier != "embark" else "count"
	return "abstract record" if tier != "embark" else "full individual"

static func tiers_for(transition: String) -> Array:
	match transition:
		"embark_to_region": return ["embark", "region"]
		"region_to_world": return ["region", "world"]
		"world_to_embark": return ["world", "embark"]
		"straddle_embark_region_boundary": return ["embark", "region"]
		_: return ["region", "world"]

# Full census: every class crossed with every transition, no
# class inherits another class's grain, no row omitted, every
# row carries the complete 70.26 tuple by citation.
static func census() -> Array:
	var rows: Array = []
	for cls in CLASSES:
		for tr in TRANSITIONS:
			var tiers := tiers_for(tr)
			var straddle: bool = tr.begins_with("straddle")
			var actions := {}
			for consumer in CONSUMERS:
				var ruled := {}
				for a in ACTIONS:
					# Interim: only simulation owns/simulates a
					# straddling part; screens transform and
					# round for display, never own or simulate.
					if a in ["own_straddling_part", "simulate_straddling_part"]:
						ruled[a] = "granted" if consumer == "simulation" and cls in STRADDLING else "refused"
					elif a == "hand_across_boundary":
						ruled[a] = "granted" if consumer in ["simulation", "worldgen"] else "refused"
					else:
						ruled[a] = "granted"
				actions[consumer] = ruled
			rows.append({
				"class": cls, "transition": tr,
				"representation_before": representation(cls, tiers[0]),
				"representation_after": representation(cls, tiers[1]),
				"grain": tiers[0] + " tile grain to " + tiers[1] + " tile grain; " + RATIO_CITATION,
				"cadence_tier": "on transition commit only, never per observation (interim)",
				"materialisation_trigger": "embark commit / boundary crossing commit (interim)",
				"dematerialisation_trigger": "leaving embark grain at transition commit (interim)",
				"loss_ledger": "identity and count carried; sub-grain detail below " + tiers[1] + " grain recorded as remainder, never silently dropped (interim)",
				"count_vs_individual": "individuals at embark grain, count/pool above it; boundary at transition commit (interim)",
				"conservation": "before count = after count + remainder count; remainder owned by origin tile (interim)",
				"trigger_moment": "transition commit; observation alone changes nothing and mints no fact",
				"sampled_fields": "identity, class, count sampled at commit from prior representation",
				"carried_fields": "identity and remainder carried; no field re-rolled",
				"remainder_fate": "un-materialised remainder stays with origin tile, counted, single owner",
				"rounding": ROUNDING,
				"straddling": straddle and cls in STRADDLING,
				"actions": actions,
				"observable": observable(cls),
				"template": TEMPLATE_CITATION,
				"label": INTERIM, "verify": VERIFY_ROW})
	return rows

static func observable(cls: String) -> String:
	if cls in STRADDLING:
		return "embark placement and boundary feature continuity at the grain shown; no detail finer than that grain, fidelity stamp shown (interim)"
	return "embark placement at the grain shown; coordinate readout no finer than that grain (interim)"

static func row_for(cls: String, transition: String) -> Dictionary:
	for row in census():
		if row["class"] == cls and row["transition"] == transition:
			return row
	return {}

# Every consumer uses the identical cited ratio and rounding;
# a consumer asking for its own ratio is refused, never served
# a private one.
static func consumer_contract(consumer: String) -> Dictionary:
	if not (consumer in CONSUMERS):
		return {"allowed": false, "reason": "unknown consumer refused", "label": INTERIM}
	return {"allowed": true, "ratio": RATIO_CITATION,
		"rounding": ROUNDING, "label": INTERIM, "verify": VERIFY_ROW}

# Transform arithmetic takes the cited ratio as a parameter so
# no ratio is minted here. Floor division, half-open ownership:
# a coordinate on the seam belongs to the higher tile, exactly
# one owner, round trip lands back inside the origin tile.
static func to_coarse(coord: int, ratio: int) -> Dictionary:
	if ratio <= 0:
		return {"allowed": false, "reason": "non-positive ratio refused", "label": INTERIM}
	if coord < 0:
		return {"allowed": false, "reason": "negative coordinate refused, never wrapped", "label": INTERIM}
	return {"allowed": true, "coarse": coord / ratio,
		"remainder": coord % ratio, "rounding": ROUNDING,
		"label": INTERIM, "verify": VERIFY_ROW}

static func to_fine_range(coarse: int, ratio: int) -> Dictionary:
	if ratio <= 0 or coarse < 0:
		return {"allowed": false, "reason": "invalid coarse coordinate or ratio refused", "label": INTERIM}
	return {"allowed": true, "fine_min": coarse * ratio,
		"fine_max_exclusive": (coarse + 1) * ratio,
		"label": INTERIM, "verify": VERIFY_ROW}

# Straddling feature: single owner is the tile holding its
# anchor; the part across the boundary is counted remainder,
# never double-simulated and never orphaned.
static func straddle_owner(anchor_coord: int, ratio: int, span: int) -> Dictionary:
	var base := to_coarse(anchor_coord, ratio)
	if not base["allowed"] or span <= 0:
		return {"allowed": false, "reason": "invalid anchor, ratio or span refused", "label": INTERIM}
	var end := to_coarse(anchor_coord + span - 1, ratio)
	return {"allowed": true, "owner_tile": base["coarse"],
		"crosses_boundary": end["coarse"] != base["coarse"],
		"remainder_tiles": end["coarse"] - base["coarse"],
		"simulated_by": "owner tile only, remainder counted not simulated",
		"label": INTERIM, "verify": VERIFY_ROW}

# Hazard rows: neither silently preserved nor silently fixed.
static func hazards() -> Array:
	return [
		{"hazard": "two systems using different ratios or rounding",
			"ruling": "repaired-interim: one cited ratio (42.13) and one rounding direction for every consumer; private ratios refused",
			"label": INTERIM},
		{"hazard": "straddling features double-simulated",
			"ruling": "repaired-interim: anchor tile owns and simulates, cross-boundary part counted remainder only",
			"label": INTERIM},
		{"hazard": "straddling features orphaned by both sides",
			"ruling": "repaired-interim: remainder always owned by origin tile, conservation equation gated",
			"label": INTERIM}]
