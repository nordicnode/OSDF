class_name DistributionNotation
extends RefCounted

## Prompt 1.3 sole owner: distribution NOTATION vocabulary only.
## Prompt 1.1 owns generator/draw mechanics, 1.2 conversion bias,
## 14.21 variable-draw register, 70.30 randomness-record template
## (cited, never redefined; not landed, so rows are labelled interim
## and report PARTIAL naming 70.30). Registers 140.18/444.15 cited
## by label only. VERIFY-38.15-distribution-notation carried
## un-baked: no classic odds/reroll rule is claimed; interim rows are
## candidate, interim, project-chosen, non-classic.
##
## SYNTAX (total, one parse per row; omitted element = forbidden,
## never defaulted):
##   uniform_int[lo,hi]   both endpoints inclusive
##   uniform_int[lo,hi)   hi exclusive; (lo,hi] / (lo,hi) likewise
##   bernoulli(num/den)   exact rational, 0<=num<=den, den>0
##   weighted{name:weight,...}  weights >=0 integers, normalised by
##     their sum (tables need not sum to any printed total);
##     zero-weight entries are unreachable, never dropped silently;
##     single-entry table is degenerate certain; all-zero is a
##     caller defect, never uniform fallback.
##   clamped_uniform[lo,hi] from float draw, endpoints inclusive,
##     clamp AFTER scaling, truncation toward lo at printed grain.
##   waiting_geometric(p=num/den,grain=tick) memoryless: P(wait>k)
##     =(1-p)^k ticks; grain and memory property are in the syntax.
## Absent randomness/reroll/bounds print as words: "none",
## "no-reroll", "unbounded" -- never omitted fields.
## Conversion is deterministic given the raw draw: boundary draws
## land on the printed endpoint outcome; no rejection step, no
## builder rounding/clamping order may shift mass.

const TEMPLATE_OWNER := "Prompt 70.30"
const REGISTER_IDS := ["VERIFY-38.15-distribution-notation"]
const ELEMENTS := ["family", "support", "endpoint_inclusion",
	"weight_normalisation", "clamping", "truncation",
	"continuous_rounding", "waiting_time_form"]
const SOURCES := ["bounded_integer", "float", "repeated_draws"]
const FAMILIES := ["uniform_int", "bernoulli", "weighted",
	"clamped_uniform", "waiting_geometric"]
# Impossible element x source combinations, printed not omitted.
const IMPOSSIBLE := {
	"weight_normalisation|float": "weights normalise over integer table, float source has no table",
	"waiting_time_form|bounded_integer": "waiting time needs repeated draws, one bounded draw has no duration",
	"waiting_time_form|float": "waiting time needs repeated draws, one float draw has no duration",
	"continuous_rounding|bounded_integer": "bounded integer draw is already discrete",
	"clamping|repeated_draws": "clamp applies per continuous draw, repeated form is waiting-time",
}


static func census() -> Array:
	var rows := []
	for el in ELEMENTS:
		for src in SOURCES:
			var key: String = el + "|" + src
			rows.append({
				"outcome": el, "host": "Prompt 1.3 notation",
				"family": "notation_element", "support": src,
				"endpoints": "explicit_in_syntax",
				"weights": "normalised_by_sum" if el == "weight_normalisation" else "none",
				"seed_source": "cited_1.1", "stream_identity": "cited_14.21",
				"roll_moment": "consumer_row", "reroll": "no-reroll unless rowed",
				"continuity": "deterministic_given_draw",
				"streak_bounds": "unbounded unless rowed",
				"visible_boundary": "odds_never_looser_than_notation",
				"verify_row": REGISTER_IDS[0],
				"template_owner": TEMPLATE_OWNER,
				"label": "candidate interim project-chosen non-classic",
				"impossible": IMPOSSIBLE.has(key),
				"note": IMPOSSIBLE.get(key, "lawful combination"),
			})
	return rows


## Parse notation to a Dictionary, or {} with "error" on any defect.
## Unnotated legacy language (random/chance/weighted prose) errors.
static func parse(text: String) -> Dictionary:
	var t := text.strip_edges()
	if t == "" or t.contains("random") or t.contains("chance"):
		return {"error": "unnotated legacy language forbidden"}
	if t.begins_with("uniform_int"):
		return _parse_uniform(t)
	if t.begins_with("bernoulli(") and t.ends_with(")"):
		var frac := _parse_fraction(t.substr(10, t.length() - 11))
		if frac.is_empty():
			return {"error": "bernoulli needs num/den, 0<=num<=den, den>0"}
		return {"family": "bernoulli", "num": frac[0], "den": frac[1],
			"support": "false|true", "endpoints": "both_inclusive"}
	if t.begins_with("weighted{") and t.ends_with("}"):
		return _parse_weighted(t.substr(9, t.length() - 10))
	if t.begins_with("clamped_uniform[") and t.ends_with("]"):
		var parts := t.substr(16, t.length() - 17).split(",")
		if parts.size() != 2 or not parts[0].is_valid_float() \
				or not parts[1].is_valid_float():
			return {"error": "clamped_uniform needs [lo,hi] floats"}
		var lo := parts[0].to_float()
		var hi := parts[1].to_float()
		if hi < lo:
			return {"error": "clamped_uniform hi<lo"}
		return {"family": "clamped_uniform", "lo": lo, "hi": hi,
			"endpoints": "both_inclusive", "truncation": "clamp_after_scale"}
	if t.begins_with("waiting_geometric(") and t.ends_with(")"):
		var inner := t.substr(18, t.length() - 19)
		if not inner.contains(",grain="):
			return {"error": "waiting form must print grain in syntax"}
		var bits := inner.split(",grain=")
		var frac := _parse_fraction(bits[0].trim_prefix("p="))
		if frac.is_empty() or frac[0] == 0:
			return {"error": "waiting p must be in (0,1]"}
		return {"family": "waiting_geometric", "num": frac[0],
			"den": frac[1], "grain": bits[1], "memory": "memoryless"}
	return {"error": "unknown family; notation is total, no dialects"}


static func _parse_fraction(s: String) -> Array:
	var parts := s.split("/")
	if parts.size() != 2 or not parts[0].is_valid_int() \
			or not parts[1].is_valid_int():
		return []
	var num := parts[0].to_int()
	var den := parts[1].to_int()
	if den <= 0 or num < 0 or num > den:
		return []
	return [num, den]


static func _parse_uniform(t: String) -> Dictionary:
	var rest := t.substr(11)
	if rest.length() < 5:
		return {"error": "uniform_int needs bracketed support"}
	var lo_inc := rest.begins_with("[")
	var hi_inc := rest.ends_with("]")
	if not (lo_inc or rest.begins_with("(")) \
			or not (hi_inc or rest.ends_with(")")):
		return {"error": "endpoint brackets required, never defaulted"}
	var parts := rest.substr(1, rest.length() - 2).split(",")
	if parts.size() != 2 or not parts[0].is_valid_int() \
			or not parts[1].is_valid_int():
		return {"error": "uniform_int needs integer lo,hi"}
	var lo := parts[0].to_int() + (0 if lo_inc else 1)
	var hi := parts[1].to_int() - (0 if hi_inc else 1)
	if hi < lo:
		return {"error": "empty support"}
	return {"family": "uniform_int", "lo": lo, "hi": hi,
		"support_size": hi - lo + 1,
		"endpoints": ("lo_inclusive" if lo_inc else "lo_exclusive")
			+ "," + ("hi_inclusive" if hi_inc else "hi_exclusive")}


static func _parse_weighted(inner: String) -> Dictionary:
	if inner.strip_edges() == "":
		return {"error": "empty weight table"}
	var entries := []
	var total := 0
	for piece in inner.split(","):
		var kv := piece.split(":")
		if kv.size() != 2 or kv[0].strip_edges() == "" \
				or not kv[1].strip_edges().is_valid_int():
			return {"error": "weighted entries are name:integer_weight"}
		var w := kv[1].strip_edges().to_int()
		if w < 0:
			return {"error": "negative weight forbidden"}
		entries.append({"name": kv[0].strip_edges(), "weight": w})
		total += w
	if total == 0:
		return {"error": "all-zero table is a defect, never uniform"}
	return {"family": "weighted", "entries": entries, "total": total,
		"normalisation": "weight/total", "endpoints": "zero_weight_unreachable"}


## Deterministic evaluation from a raw bounded draw in [0,den).
## Returns outcome, or null on defect/out-of-range draw.
static func eval_bounded(spec: Dictionary, draw: int) -> Variant:
	if spec.has("error") or draw < 0:
		return null
	match spec.get("family", ""):
		"uniform_int":
			if draw >= spec["support_size"]:
				return null
			return spec["lo"] + draw
		"bernoulli":
			if draw >= spec["den"]:
				return null
			return draw < spec["num"]
		"weighted":
			if draw >= spec["total"]:
				return null
			var acc := 0
			for e in spec["entries"]:
				acc += e["weight"]
				if draw < acc:
					return e["name"]
			return null
	return null


## Deterministic evaluation from a float draw in [0,1].
## Exact endpoint 1.0 lands on hi (printed), never past it.
static func eval_float(spec: Dictionary, draw: float) -> Variant:
	if spec.has("error") or draw < 0.0 or draw > 1.0:
		return null
	if spec.get("family", "") == "clamped_uniform":
		return clampf(spec["lo"] + draw * (spec["hi"] - spec["lo"]),
			spec["lo"], spec["hi"])
	if spec.get("family", "") == "bernoulli":
		return draw * float(spec["den"]) < float(spec["num"])
	return null


## Exact probability as [num, den] reduced by caller comparison via
## cross-multiplication; zero-weight entries are exactly 0.
static func probability(spec: Dictionary, outcome: Variant) -> Array:
	match spec.get("family", ""):
		"uniform_int":
			if outcome is int and outcome >= spec["lo"] \
					and outcome <= spec["hi"]:
				return [1, spec["support_size"]]
			return [0, 1]
		"bernoulli":
			return [spec["num"], spec["den"]] if outcome == true \
				else [spec["den"] - spec["num"], spec["den"]]
		"weighted":
			for e in spec["entries"]:
				if e["name"] == outcome:
					return [e["weight"], spec["total"]]
			return [0, 1]
	return [0, 1]


## Legacy audit: a phrase is lawful only if it parses in notation.
static func audit_phrase(text: String) -> Dictionary:
	var spec := parse(text)
	if spec.has("error"):
		return {"lawful": false, "ruling": "unnotated; owning VERIFY row required",
			"verify_row": REGISTER_IDS[0], "error": spec["error"]}
	return {"lawful": true, "ruling": "parses to exactly one distribution",
		"family": spec["family"]}
