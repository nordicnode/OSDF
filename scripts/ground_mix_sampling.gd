class_name GroundMixSampling
extends RefCounted
## Prompt 6.19 sole owner: ground/species mix
## sampling weights, clustering correlation and
## density extremes. Host 6.7 cited, restated
## none; fixture seed control 6.15 cited.
## Genuine pinned exact (raw/objects census):
## FREQUENCY/CLUSTERSIZE present crops 34/34,
## garden 57/57, standard 21/52; absent all
## 40 grasses and all 41 new trees, so grass
## and tree mix weight/clustering source is
## hardcoded/unknown-VERIFY, never assumed
## raw-driven. Examples [FREQUENCY:50]
## [CLUSTERSIZE:5] plant_crops, [FREQUENCY:100]
## plant_standard. Eligibility inputs BIOME,
## WET/DRY, UNDERGROUND_DEPTH, seasons where
## present. Grass shown as four density grades
## [GRASS_TILES:'.':',':'`':''] with
## [GRASS_COLORS:2:0:1:2:0:0:6:0:1:6:0:0].
## Sampling algorithm, seed derivation, density
## shape, reroll and realised proportions are
## unpinned: interim project-chosen non-classic
## behind VERIFY-38.18-ground-mix-distribution.
## Template 70.30 and notation 1.3 cited, not
## landed/redefined. No live consumer rewired.
## PARTIAL.
const VERIFY_ROW := \
	"VERIFY-38.18-ground-mix-distribution"
const INTERIM := \
	"candidate interim project-chosen non-classic PARTIAL"
## Genuine raw census: [species, with FREQUENCY]
const RAW_CENSUS := {
	"crop": [34, 34],
	"garden": [57, 57],
	"shrub_standard": [52, 21],
	"grass": [40, 0],
	"tree": [41, 0],
}
const CLASSES := ["crop", "garden",
	"shrub_standard", "grass", "tree"]
const ASPECTS := ["species_weight",
	"clustering", "density",
	"seed_derivation", "reroll"]
const GRASS_GRADES := 4
const HAZARDS := [
	["checkerboard_where_clustered_rowed",
		"repaired-interim"],
	["clustered_where_independent_rowed",
		"repaired-interim"],
	["monoculture_outside_support",
		"repaired-interim"],
	["bare_extreme_outside_support",
		"repaired-interim"],
	["proportions_contradict_weight_table",
		"repaired-interim"],
	["held_mix_reshuffles_on_load",
		"repaired-interim"],
]

static func hazards() -> Array:
	return HAZARDS.duplicate(true)

## Weight source rowed per class from genuine
## census; never assumed raw-driven.
static func weight_source(
		surface_class: String) -> Dictionary:
	if surface_class not in CLASSES:
		return {"ok": false,
			"refused": "unknown surface class"}
	var c: Array = RAW_CENSUS[surface_class]
	if c[1] == c[0]:
		return {"ok": true,
			"source": "raw FREQUENCY/CLUSTERSIZE",
			"species": c[0], "with_frequency": c[1]}
	if c[1] == 0:
		return {"ok": true,
			"source": "hardcoded/unknown-VERIFY",
			"species": c[0], "with_frequency": 0}
	return {"ok": true,
		"source": "raw where present, else hardcoded/unknown-VERIFY",
		"species": c[0], "with_frequency": c[1]}

## Full 70.30 tuple rows: every class crossed
## with every sampling aspect.
static func census() -> Array:
	var rows: Array = []
	for c in CLASSES:
		for a in ASPECTS:
			rows.append({
				"outcome": c + " " + a,
				"surface_class": c,
				"aspect": a,
				"host": "6.7 cited, restated none",
				"family": "weighted choice, interim",
				"support": "printed weight table only",
				"endpoints": "roll in [0,total), total refused",
				"weights": weight_source(c)["source"],
				"seed_source": "tile region world surface, interim",
				"stream_identity": "cited 1.1, interim split",
				"roll_moment": "generation only, interim",
				"reroll_moment": "regeneration only, never redraw or load",
				"continuity": "held mix preserved save load embark reclaim revisit",
				"streak_bounds": "unbounded stated, extremes rowed",
				"visible_boundary": "mix shown, weights and seed never disclosed",
				"verify": VERIFY_ROW,
				"label": INTERIM,
			})
	return rows

static func row(surface_class: String,
		aspect: String) -> Dictionary:
	if surface_class not in CLASSES:
		return {"ok": false,
			"refused": "unknown surface class"}
	if aspect not in ASPECTS:
		return {"ok": false,
			"refused": "unknown aspect"}
	for r in census():
		if r["surface_class"] == surface_class \
				and r["aspect"] == aspect:
			var out: Dictionary = r.duplicate(true)
			out["ok"] = true
			return out
	return {"ok": false, "refused": "no row"}

## Deterministic weighted choice, endpoints
## explicit: roll 0 first component, roll
## total-1 last, roll total refused, never
## clamped or wrapped. Zero-weight components
## never chosen.
static func sample(weights: Array,
		roll: int) -> Dictionary:
	if weights.is_empty():
		return {"ok": false,
			"refused": "empty weight table"}
	var total := 0
	for w in weights:
		if int(w) < 0:
			return {"ok": false,
				"refused": "negative weight"}
		total += int(w)
	if total <= 0:
		return {"ok": false,
			"refused": "zero total weight"}
	if roll < 0 or roll >= total:
		return {"ok": false,
			"refused": "roll outside [0,total)"}
	var acc := 0
	for i in weights.size():
		acc += int(weights[i])
		if roll < acc:
			return {"ok": true, "index": i,
				"total": total}
	return {"ok": false, "refused": "unreachable"}

## Realised proportions track the weight table
## within rowed variance; outside is a defect,
## judged as distribution not anecdote.
static func proportions_ok(weights: Array,
		counts: Array,
		tolerance: float) -> Dictionary:
	if weights.size() != counts.size() \
			or weights.is_empty():
		return {"ok": false,
			"refused": "table shape mismatch"}
	if tolerance < 0.0:
		return {"ok": false,
			"refused": "negative tolerance"}
	var wtotal := 0.0
	var ctotal := 0.0
	for i in weights.size():
		if int(weights[i]) < 0 \
				or int(counts[i]) < 0:
			return {"ok": false,
				"refused": "negative entry"}
		wtotal += float(weights[i])
		ctotal += float(counts[i])
	if wtotal <= 0.0 or ctotal <= 0.0:
		return {"ok": false,
			"refused": "zero total"}
	for i in weights.size():
		var want := float(weights[i]) / wtotal
		var got := float(counts[i]) / ctotal
		if absf(got - want) > tolerance:
			return {"ok": true, "within": false,
				"index": i}
	return {"ok": true, "within": true}

## Degenerate extremes ruled in words: bare
## where cover rowed and monoculture where
## mixture rowed are excluded interim; single
## fixed component is deterministic.
static func extreme(surface_class: String,
		kind: String) -> Dictionary:
	if surface_class not in CLASSES:
		return {"ok": false,
			"refused": "unknown surface class"}
	if kind not in ["bare", "monoculture",
			"density_endpoint", "single_fixed"]:
		return {"ok": false,
			"refused": "unknown extreme"}
	if kind == "single_fixed":
		return {"ok": true,
			"ruling": "deterministic, permitted"}
	return {"ok": true,
		"ruling": "excluded interim, outside support is defect"}

## Continuity: held mix never reshuffles on
## redraw or load; only regeneration resamples.
static func continuity(event: String) -> Dictionary:
	if event in ["redraw", "save", "load",
			"embark", "reclaim", "revisit"]:
		return {"ok": true, "mix": "preserved"}
	if event == "regenerate":
		return {"ok": true, "mix": "resampled"}
	return {"ok": false,
		"refused": "unknown continuity event"}
