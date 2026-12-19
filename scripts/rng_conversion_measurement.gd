class_name RngConversionMeasurement
extends RefCounted

## Prompt 1.2 sole owner: MEASUREMENT layer over Prompt 1.1 draw forms.
## Host 1.1 (rng_generator_identity.gd / df_random.gd) owns generator
## identity and draw mechanics and is cited, never restated. This owner
## prints, for every draw form x range situation, the full Prompt 70.28
## measurement tuple (template cited, never redefined; built before
## 70.28 lands, so rows are labelled interim and report PARTIAL naming
## 70.28), granularity/step, endpoint reachability, rounding method,
## exact maximum bias, smallest non-zero probability, exact mapping
## from state bits to returned value, bits consumed and rejection
## consumption. Registers 140.16/444.13 cited by label only.
##
## VERIFY-36.15-measurement carried un-baked: classic conversion rows
## below are candidate interim project-chosen non-classic where marked;
## exact classic forms are only those pinned by 1.1 g_src facts
## (scaled-division trandom, modulo loadtrandom, scaled basic_random).
## Float form remains 1.1's interim top-24-bits rule. No percent form
## is evidenced classic; percent here is a consumer form derived from
## the bounded row (trandom(100)), labelled interim.
##
## EXACT CONVERSION MATH (uniform raw word assumption printed):
## - float: top 24 of 32 bits, 8 discarded, value k/2^24, k in
##   0..2^24-1, each k exactly 256 word preimages: bias exactly 0,
##   step 2^-24, 0 reachable, 1.0 unreachable, smallest non-zero
##   probability 2^-24. Probability test float<p: effective
##   probability ceil(p/step)*step for 0<p<=1, so a stated p below
##   one step becomes exactly ONE step, never zero (printed ruling).
## - bounded trandom(max): seed=word%2147483647 (residues 0,1 have 3
##   word preimages, all others 2, since 2^32=2*2147483647+2), then
##   result=seed/((2147483647/max)+1) integer division. Outcome
##   counts are exact via outcome_count(); bias is printed per max,
##   never averaged away. 0 always reachable; max-1 reachable only
##   when floor((2147483646)/divisor)==max-1, which fails at large
##   max (range compression, e.g. max=2147483647 -> max result
##   1073741823). No rejection: exactly one draw (zero for max==1).
## - loadtrandom(max): word%max, counts floor/ceil of 2^32/max,
##   modulo bias exact per max, always one draw, both endpoints
##   reachable for max<=2^32.
## - basic_random(max): LCG state mod 2^30 scaled by
##   ((1073741824/max)+1); counts exact over uniform state; separate
##   stream, advances its own seed, consumes no MT word.
## - percent: bounded(100) in 0..99; percent chance p% is
##   bounded(100)<p, granularity exactly 1 percent, smallest
##   non-zero probability 1/100; finer stated probabilities are a
##   defect unless the consumer cites the float row instead.
## Accumulation: per-draw bias bounds below hold for every lawful
## range by the exact count formulas, not only tested ranges; over N
## draws expected count deviation is bounded by N*max_bias (relative),
## and no consumer may average away an admitted bias. Serialised
## continuation is 1.1's post-draw position: conversion consumes bits
## at draw time only, rejection never occurs, so a restored generator
## continues the same converted sequence.
##
## HAZARD RULINGS (candidate interim, project-chosen, non-classic
## labels while VERIFY-36.15-measurement is open):
## - tiny probability below float step -> one step: PRINTED, preserved
##   as the interim float contract, never silent.
## - bounded scaled-division / modulo bias: faithful-preserved
##   (classic forms from 1.1), bias printed per range.
## - endpoint 1.0 unreachable / large-max compression: printed per
##   row; a consumer assuming reachability is a defect.
## - rejection state consumption: none exists in any form; printed.

const Identity := preload("res://scripts/rng_generator_identity.gd")

const TEMPLATE_OWNER := "Prompt 70.28"
const REGISTER_IDS := ["VERIFY-36.15-measurement"]
const WORD_SPACE := 4294967296 # 2^32
const TRANDOM_RANGE := 2147483647
const BASIC_SPACE := 1073741824 # 2^30
const FLOAT_STEP := 1.0 / 16777216.0 # 2^-24
const FORMS := ["float", "bounded_trandom", "loadtrandom_modulo", "basic_random", "percent"]
const SITUATIONS := ["power_of_two_range", "range_dividing_state_width", "range_not_dividing", "tiny_probability_below_one_step", "probability_exactly_one_step", "endpoint_values"]


## Exact word-preimage count of outcome k for a bounded form.
## Returns -1 for unlawful max/k (caller defect surface, never 0).
static func outcome_count(form: String, max_val: int, k: int) -> int:
	if max_val < 1 or k < 0 or k >= max_val:
		return -1
	match form:
		"bounded_trandom", "percent":
			var m := 100 if form == "percent" else max_val
			if k >= m:
				return -1
			if m == 1:
				return WORD_SPACE # no draw; sole outcome certain
			var d: int = TRANDOM_RANGE / m + 1
			var lo: int = k * d
			if lo >= TRANDOM_RANGE:
				return 0 # compressed-away outcome, unreachable
			var hi: int = mini((k + 1) * d, TRANDOM_RANGE)
			var count: int = 2 * (hi - lo)
			if lo == 0:
				count += mini(hi, 2) # residues 0,1 have a 3rd preimage
			return count
		"loadtrandom_modulo":
			var base: int = WORD_SPACE / max_val
			var rem: int = WORD_SPACE % max_val
			return base + (1 if k < rem else 0)
		"basic_random":
			if max_val == 1:
				return BASIC_SPACE
			var d2: int = BASIC_SPACE / max_val + 1
			var lo2: int = k * d2
			if lo2 >= BASIC_SPACE:
				return 0
			return mini((k + 1) * d2, BASIC_SPACE) - lo2
	return -1


static func outcome_space(form: String) -> int:
	return BASIC_SPACE if form == "basic_random" else WORD_SPACE


## Largest reachable outcome, or -1 unlawful. Compression is printed,
## never hidden: bounded_trandom(2147483647) -> 1073741823.
static func max_reachable(form: String, max_val: int) -> int:
	if max_val < 1:
		return -1
	match form:
		"bounded_trandom", "percent":
			var m := 100 if form == "percent" else max_val
			if m == 1:
				return 0
			return (TRANDOM_RANGE - 1) / (TRANDOM_RANGE / m + 1)
		"loadtrandom_modulo":
			return mini(max_val, WORD_SPACE) - 1
		"basic_random":
			if max_val == 1:
				return 0
			return (BASIC_SPACE - 1) / (BASIC_SPACE / max_val + 1)
	return -1


## Exact maximum relative bias over all outcomes of a bounded form:
## max_k |count_k/space - 1/max| * max. Holds for every lawful max by
## the count formulas; computed by scanning distinct count values via
## endpoints and interval lengths, bounded work even at huge max.
static func max_relative_bias(form: String, max_val: int) -> float:
	if max_val < 1:
		return -1.0
	if max_val == 1:
		return 0.0
	var space := float(outcome_space(form))
	var worst := 0.0
	# Counts take few distinct values; sample every outcome when cheap,
	# else the structurally distinct regions (first, last reachable,
	# first unreachable, residue boundary).
	var probes: Array[int] = []
	if max_val <= 200000:
		for k in max_val:
			probes.append(k)
	else:
		probes = [0, 1, 2, max_val / 2, max_val - 2, max_val - 1]
		var mr := max_reachable(form, max_val)
		probes.append_array([mr - 1, mr, mr + 1])
	for k in probes:
		if k < 0 or k >= max_val:
			continue
		var p := float(outcome_count(form, max_val, k)) / space
		worst = maxf(worst, absf(p - 1.0 / float(max_val)) * float(max_val))
	return worst


## Effective probability of float_draw() < p under the interim float
## row: ceil to whole steps; below one step becomes one step.
static func effective_float_probability(p: float) -> float:
	if p <= 0.0:
		return 0.0
	if p >= 1.0:
		return 1.0
	return ceilf(p / FLOAT_STEP) * FLOAT_STEP


static func is_representable_float(v: float) -> bool:
	if v < 0.0 or v >= 1.0:
		return false
	return absf(v / FLOAT_STEP - roundf(v / FLOAT_STEP)) < 0.001


## Full census: every form x situation, impossible printed as such.
static func census() -> Array:
	var rows: Array = []
	for form in FORMS:
		for situation in SITUATIONS:
			rows.append(_row(form, situation))
	return rows


static func _row(form: String, situation: String) -> Dictionary:
	var impossible := false
	var note := ""
	match form:
		"float":
			if situation in ["power_of_two_range", "range_dividing_state_width", "range_not_dividing"]:
				impossible = true
				note = "float range fixed [0,1) by 1.1 interim row; no caller range"
		"percent":
			if situation in ["power_of_two_range", "range_dividing_state_width", "range_not_dividing"]:
				impossible = true
				note = "percent range fixed 100 by consumer form"
			if situation == "tiny_probability_below_one_step":
				note = "below 1 percent unrepresentable; consumer must cite float row"
		_:
			if situation in ["tiny_probability_below_one_step", "probability_exactly_one_step"]:
				note = "integer form: smallest non-zero probability is one outcome count/space, printed in tuple"
	var bits := 32
	var granularity := "1 outcome"
	var mapping := ""
	var rounding := ""
	var smallest := 0.0
	var low_reach := true
	var high_reach := true
	match form:
		"float":
			granularity = "2^-24"
			mapping = "k=(word>>8); value=k/16777216"
			rounding = "truncate low 8 bits at conversion; no rejection"
			smallest = FLOAT_STEP
			high_reach = false # 1.0 unreachable
		"bounded_trandom":
			mapping = "seed=word%2147483647; result=seed/((2147483647/max)+1)"
			rounding = "scaled division, floor; no rejection, one draw (zero at max=1)"
			smallest = 1.0 / float(WORD_SPACE)
			high_reach = false # max-1 unreachable at large max; see max_reachable
		"loadtrandom_modulo":
			mapping = "result=word%max"
			rounding = "modulo; no rejection, always one draw"
			smallest = 1.0 / float(WORD_SPACE)
		"basic_random":
			bits = 30
			mapping = "state=(state*907725+99979777)%1073741824; result=state/((1073741824/max)+1)"
			rounding = "scaled division, floor; separate LCG stream, no MT word"
			smallest = 1.0 / float(BASIC_SPACE)
			high_reach = false
		"percent":
			mapping = "result=bounded_trandom(100); chance p% is result<p"
			rounding = "inherits bounded row at max=100; granularity 1 percent"
			granularity = "1/100"
			smallest = 0.01
	return {
		"form": form, "situation": situation, "impossible": impossible,
		"note": note,
		# Prompt 70.28 tuple, cited template, interim until it lands.
		"quantity": form + " draw value",
		"internal_unit": "raw state word" if form != "basic_random" else "LCG state mod 2^30",
		"precision": granularity,
		"display_unit": "unit interval" if form == "float" else ("percent" if form == "percent" else "integer outcome"),
		"conversion_factor": "1/16777216 per step" if form == "float" else "exact count/space per outcome (outcome_count)",
		"rounding_point": "at conversion, before consumer reads value",
		"rounding_direction": rounding,
		"remainder_owner": "discarded bits/remainder owned by conversion, never carried to next draw",
		"accumulation_error_bound": "N draws: expected deviation <= N*max_relative_bias(form,max) relative; float bias exactly 0",
		"consumer_reading": "cite this row for granularity/endpoints/bias/smallest non-zero probability",
		"verify_row": "VERIFY-36.15-measurement",
		"template_owner": TEMPLATE_OWNER,
		"host": "Prompt 1.1 cited, not restated",
		"bits_consumed": bits,
		"rejected_draw_consumes_state": "no rejection exists in any form",
		"granularity": granularity,
		"endpoint_low_reachable": low_reach,
		"endpoint_high_reachable": high_reach,
		"mapping": mapping,
		"smallest_nonzero_probability": smallest,
		"label": "candidate interim project-chosen non-classic while VERIFY-36.15-measurement open (classic forms per 1.1 g_src facts except float/percent)",
	}
