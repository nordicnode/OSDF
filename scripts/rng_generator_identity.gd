class_name RngGeneratorIdentity
extends RefCounted

## Prompt 1.1 sole owner: generator algorithm, state width, serialised
## form, bounded/float draw mechanics. Stream assignment stays with
## 14.5/14.16/42.6; they cite this owner, mint no generator of their own.
##
## PRINTED ALGORITHM (exact classic, from shipped g_src algorithm facts,
## reimplemented in df_random.gd; no g_src code copied):
## - Mersenne Twister core, 624 x 32-bit state words, recurrence
##   MATRIX_A 0x9908B0DF, IA 397, upper/lower masks 0x80000000/0x7FFFFFFF,
##   NO tempering: output is the raw state word after each twist.
## - State width 624*32 = 19968 stored bits, effective 19937; period
##   2^19937-1 (underlying MT period; untempered output inherits it).
## - Seeding: state[0]=seed, state[i]=1812433253*(state[i-1]^(state[i-1]>>30))+i
##   (mod 2^32); index=end; twist; first draw twists again (push path).
##   mt_init: buffer 0 from tick count, 20 twists, first draw 21st.
## - 10 stacked buffers; push reseeds next, pop restores previous intact;
##   overflow clamps to buffer 9, virtual depth keeps counting (cap printed:
##   STREAM_BUFFER_CAP=10, derivation counter 32-bit seed words; exhaustion
##   = clamp + overload count, never wrap to buffer 1 / stream collision).
## - Stream identity derivation: uniform seed word, double/triple via
##   pairing p=(s1+s2)(s1+s2+1)+2*s2 mod 2^32. Distinct identities derive
##   distinct seed words by construction; no correlation claimed beyond that.
##
## BOUNDED RULE (exact classic trandom, scaled division, NOT modulo,
## NOT rejection): result = (word % 2147483647) / ((2147483647/max)+1),
## integer division, exactly ONE draw consumed for max>=2, zero draws for
## max==1 (returns 0). Supported domain printed: 1 <= max <= 2147483647
## (function of 31-bit scaled range). Bias stated: outcomes get either
## floor or ceil preimages; relative bias < max/2147483647, negligible at
## game bounds, grows near the domain top where result range compresses
## (at max=2147483647 result is 0..1073741823) -- classic form, kept exact.
## max<=0 is a Reject-class caller defect: this owner returns -1 and
## records the defect, never a silent 0. No rejection sampling exists,
## so worst-case draws per bounded draw = 1, printed; unbounded rejection
## inside a tick phase is impossible by construction.
## loadtrandom (modulo, always consumes) and basic_random (LCG mod 2^30,
## seed=(seed*907725+99979777)%1073741824, scaled) are classic secondary
## forms owned here; modulo bias for loadtrandom stated same bound.
##
## FLOAT RULE (interim, project-chosen, non-classic; no classic float
## draw evidenced): top 24 bits of one raw word scaled by 2^-24,
## result in [0,1), granularity exactly 2^-24, 1.0 unattainable,
## host-independent integer arithmetic. VRF-1.1-generator covers it.
##
## SERIALISED FORM: Dictionary {version:1, generator:"df-mt-notemper-v1",
## buffers:10x624 u32 words, index:10 ints 0..624, cur_buffer,
## virtual_buffer, basic_seed, calls} plus caller metadata
## {tick, phase_index, draw_cursor} per stream. Serialisation point is
## POST-draw: saved state is the position after the last completed draw,
## so reload continues the sequence and cannot re-roll a completed draw
## (no-re-roll checkable). Restore resumes inside the phase at the
## stored cursor, never implementer-chosen boundary. Paused UI draws
## run on the non-simulation stream and never advance a captured
## simulation position. Load/clone/migration never re-seed.
## Degenerate/truncated/wrong-version/out-of-range state FAILS CLOSED:
## validate_serialised refuses by name, never silent freeze, never
## silent reseed. All-zero buffer = degenerate fixed point, refused.
## Save-scumming quirk row: reload continues post-draw position;
## farming a completed draw by reload is impossible by construction;
## whether classic matches is VRF-1.1-rng-state-failure, un-baked.

const DfRandomScript := preload("res://scripts/df_random.gd")

const VERSION := 1
const GENERATOR_ID := "df-mt-notemper-v1"
const STATE_WORDS := 624
const STATE_BITS_STORED := 19968
const STATE_BITS_EFFECTIVE := 19937
const STREAM_BUFFER_CAP := 10
const DERIVATION_COUNTER_BITS := 32
const BOUND_MIN := 1
const BOUND_MAX := 2147483647
const FLOAT_BITS := 24
const FLOAT_SCALE := 16777216.0 # 2^24

var rng: RefCounted
var caller_defects: Array[String] = []
var tick: int = 0
var phase_index: int = 0
var draw_cursor: int = 0


func _init(seed_word: int = 0) -> void:
	rng = DfRandomScript.new()
	# Classic startup mt_init seeds buffer 0 before any push; without it
	# buffer 0 is the all-zero degenerate state a pop would land on.
	rng.mt_init(seed_word)
	rng.push_uniform_seed(seed_word)


static func algorithm_table() -> Dictionary:
	return {
		"algorithm": "Mersenne Twister core, no tempering, raw state words",
		"state_words": STATE_WORDS, "word_bits": 32,
		"state_bits_stored": STATE_BITS_STORED,
		"state_bits_effective": STATE_BITS_EFFECTIVE,
		"period": "2^19937-1",
		"matrix_a": "0x9908B0DF", "ia": 397,
		"seed_recurrence_multiplier": 1812433253,
		"buffer_cap": STREAM_BUFFER_CAP,
		"derivation_counter_bits": DERIVATION_COUNTER_BITS,
		"bound_domain": [BOUND_MIN, BOUND_MAX],
		"bounded_method": "scaled division (classic trandom), one draw, no rejection",
		"float_bits": FLOAT_BITS, "float_range": "[0,1)",
		"float_granularity": "2^-24",
		"serialisation_point": "post-draw",
	}


## Bounded draw. max==1 -> 0, zero draws (exact classic).
## max<=0 or max>BOUND_MAX -> caller defect, -1, recorded, no draw.
func bounded(max_val: int) -> int:
	if max_val < BOUND_MIN or max_val > BOUND_MAX:
		caller_defects.append("bound_out_of_domain:%d" % max_val)
		return -1
	var before: int = rng.calls
	var r: int = rng.trandom(max_val)
	draw_cursor += rng.calls - before
	return r


## Interim float draw: top 24 bits / 2^24, [0,1), one draw.
func float_draw() -> float:
	var word: int = rng.mt_trandom()
	draw_cursor += 1
	return float(word >> (32 - FLOAT_BITS)) / FLOAT_SCALE


func serialise() -> Dictionary:
	var d: Dictionary = rng.serialize()
	d["version"] = VERSION
	d["generator"] = GENERATOR_ID
	d["tick"] = tick
	d["phase_index"] = phase_index
	d["draw_cursor"] = draw_cursor
	return d


## Fail-closed validation. Returns "" if valid, else refusal reason.
static func validate_serialised(d: Dictionary) -> String:
	if int(d.get("version", -1)) != VERSION:
		return "wrong_version"
	if str(d.get("generator", "")) != GENERATOR_ID:
		return "wrong_generator"
	var bufs: Array = d.get("buffers", [])
	if bufs.size() != STREAM_BUFFER_CAP:
		return "truncated_buffers"
	# Degenerate check covers live buffers 0..cur_buffer only: buffers
	# above cur were never seeded (all-zero legitimately) and push
	# reseeds before use. A live all-zero buffer is the fixed point.
	var cur := clampi(int(d.get("cur_buffer", 0)), 0, STREAM_BUFFER_CAP - 1)
	for bi in bufs.size():
		var b: Array = bufs[bi]
		if not (b is Array) or b.size() != STATE_WORDS:
			return "truncated_state"
		var all_zero := true
		for w in b:
			var v := int(w)
			if v < 0 or v > 0xFFFFFFFF:
				return "word_out_of_range"
			if v != 0:
				all_zero = false
		if all_zero and bi <= cur:
			return "degenerate_all_zero_state"
	var idx: Array = d.get("index", [])
	if idx.size() != STREAM_BUFFER_CAP:
		return "truncated_index"
	for i in idx:
		if int(i) < 0 or int(i) > STATE_WORDS:
			return "index_out_of_range"
	return ""


## Restore checked: null on refusal (fail closed, no reseed, no freeze).
static func restore_checked(d: Dictionary) -> RefCounted:
	if validate_serialised(d) != "":
		return null
	var o: RefCounted = load("res://scripts/rng_generator_identity.gd").new(0)
	o.rng = DfRandomScript.deserialize(d)
	o.tick = int(d.get("tick", 0))
	o.phase_index = int(d.get("phase_index", 0))
	o.draw_cursor = int(d.get("draw_cursor", 0))
	return o
