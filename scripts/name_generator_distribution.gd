extends RefCounted
## Prompt 8.15 sole owner: name-generator distribution, duplicate
## probability and reroll semantics. Host 8.2, forms 8.9, populations 55,
## template 70.30 and notation 1.3 cited, never restated (70.30/1.3 not
## landed). No live consumers rewired.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY_ROWS := ["VERIFY-38.19-name-reroll-distribution"]
const GENUINE := {
	"world_name_random_bind": "WORLD_PARAM_NAME_RANDOM KEY:N REPEAT_NOT",
	"choose_name_random_bind": "CHOOSE_NAME_RANDOM KEY:r REPEAT_NOT",
	"setup_name_fort_bind": "SETUP_NAME_FORT KEY:F",
	"language_words": 2196,
	"weighting_evidenced": false,
	"reroll_semantics_evidenced": false,
}
const SURFACES := ["world_name", "fortress_name", "group_name",
	"choose_name", "generated_unit", "generated_site"]
const PARTS := ["prefix", "root", "suffix", "translation"]

static func census() -> Array:
	var rows := []
	for s in SURFACES:
		for p in PARTS:
			rows.append(table_row(s, p))
	return rows

static func table_row(surface: String, part: String) -> Dictionary:
	if surface not in SURFACES or part not in PARTS:
		return {"ok": false, "reason": "unknown surface or part"}
	return {
		"ok": true, "surface": surface, "part": part,
		"tuple": "70.30 outcome/host/family/support/endpoints/weights/" +
			"seed-source/stream/roll+reroll-moments/continuity/streak/" +
			"visible-internal/VERIFY/label cited not landed",
		"weighting": "uniform over printed table entries, interim",
		"support": "whole names composed of table parts, interim",
		"reroll": "independent draw; duplicates and immediate repeats " +
			"allowed, unbounded, interim",
		"stream": "presentation_only; never advances simulation stream",
		"continuity": "reroll draws; reopen/cancel hold; save/load " +
			"holds stream position; language/civ change reweights " +
			"only at next draw",
		"feedback": "name shown plain; duplicates not flagged; seed, " +
			"weighting and cycle position never player-visible",
		"hazards": "repaired-interim: entropy reseed excluded, " +
			"reproducible under pinned seed; repeat streaks permitted " +
			"as distribution, never presented as freshly unique",
		"label": LABEL, "verify": VERIFY_ROWS,
	}

## Deterministic presentation-stream draw over a support list.
## state is a one-element Array so callers hold stream position.
static func draw(support: Array, state: Array) -> Dictionary:
	if support.is_empty() or state.is_empty():
		return {"ok": false, "reason": "empty support or state"}
	state[0] = int((int(state[0]) * 1103515245 + 12345) % 2147483648)
	return {"ok": true, "value": support[(int(state[0]) >> 16) % support.size()]}
