class_name DfRandom
extends RefCounted

## Exact classic DF 0.47.05 random number generation, reimplemented from
## the algorithm facts in the shipped g_src/random.{h,cpp} (public-domain
## Mersenne Twister core by Michael Brundage, with Tarn's buffer stack).
## Behaviour learned, code written fresh for OSDF; no g_src code copied.
##
## Critical exactness notes, all measured from g_src:
## - The MT core has NO tempering step: mt_trandom returns raw state
##   words after each twist. This is not stock MT19937 output.
## - Seeding fills state with the standard 1812433253 recurrence, sets
##   the index to the end, and twists once; the first draw then twists
##   AGAIN before returning state[0]. Two twists separate seed and
##   first output on the push_* path.
## - mt_init seeds buffer 0 from the tick count, twists 20 times, and
##   the first draw twists a 21st time.
## - There are 10 stacked buffers. push_* moves to the next buffer and
##   reseeds it; pop returns to the previous buffer with its state and
##   index intact. Overflowing past buffer 9 clamps to buffer 9 (real
##   DF logs "Random Buffer Overload"); the virtual depth keeps
##   counting, so pops must unwind it before the buffer changes.
## - trandom(max) is NOT modulo: (word % 2147483647) divided by
##   ((2147483647 / max) + 1), integer division throughout, and
##   max <= 1 returns 0 WITHOUT consuming a draw.
## - loadtrandom(max) is plain word % max and always consumes.
## - basic_random is a separate LCG modulo 2^30:
##   seed = (seed * 907725 + 99979777) % 1073741824, output
##   seed / ((1073741824 / max) + 1).
##
## This owner is additive: Simulation still uses SeededRng (xorshift128,
## invented). Migrating call sites changes every seeded outcome and
## must be done system by system against staged real-DF evidence, never
## as a silent swap.

const BUFFER_NUM := 10
const MT_LEN := 624
const MT_IA := 397
const MT_IB := MT_LEN - MT_IA
const UPPER_MASK := 0x80000000
const LOWER_MASK := 0x7FFFFFFF
const MATRIX_A := 0x9908B0DF
const MASK32 := 0xFFFFFFFF
const TRANDOM_RANGE := 2147483647
const BASIC_MOD := 1073741824

var _buffers: Array = [] # 10 x PackedInt64Array(MT_LEN), values masked u32
var _index: Array[int] = [] # next word to return, per buffer; MT_LEN = twist first
var cur_buffer: int = 0
var virtual_buffer: int = 0
var basic_seed: int = 0
var calls: int = 0
var overloads: int = 0


func _init() -> void:
	for i in BUFFER_NUM:
		var b := PackedInt64Array()
		b.resize(MT_LEN)
		_buffers.append(b)
		_index.append(MT_LEN)


## Buffer 0 seeded from a tick count, 20 twists, first draw twists again.
func mt_init(tick_count: int) -> void:
	cur_buffer = 0
	virtual_buffer = 0
	_fill_state(0, tick_count & MASK32)
	_index[0] = MT_LEN
	for j in 20:
		_twist(0)


func _fill_state(buf: int, seed: int) -> void:
	var b: PackedInt64Array = _buffers[buf]
	b[0] = seed & MASK32
	for i in range(1, MT_LEN):
		var prev: int = b[i - 1]
		b[i] = (1812433253 * (prev ^ (prev >> 30)) + i) & MASK32


func _twist(buf: int) -> void:
	var b: PackedInt64Array = _buffers[buf]
	for i in MT_IB:
		var s: int = (b[i] & UPPER_MASK) | (b[i + 1] & LOWER_MASK)
		b[i] = (b[i + MT_IA] ^ (s >> 1) ^ ((s & 1) * MATRIX_A)) & MASK32
	for i in range(MT_IB, MT_LEN - 1):
		var s: int = (b[i] & UPPER_MASK) | (b[i + 1] & LOWER_MASK)
		b[i] = (b[i - MT_IB] ^ (s >> 1) ^ ((s & 1) * MATRIX_A)) & MASK32
	var s: int = (b[MT_LEN - 1] & UPPER_MASK) | (b[0] & LOWER_MASK)
	b[MT_LEN - 1] = (b[MT_IA - 1] ^ (s >> 1) ^ ((s & 1) * MATRIX_A)) & MASK32


## Raw state word, no tempering. Twists first when the buffer is spent.
func mt_trandom() -> int:
	if _index[cur_buffer] >= MT_LEN:
		_twist(cur_buffer)
		_index[cur_buffer] = 0
	var word: int = _buffers[cur_buffer][_index[cur_buffer]]
	_index[cur_buffer] += 1
	calls += 1
	return word


## 0..max-1 by scaled division. max <= 1 returns 0, consuming nothing.
func trandom(max_val: int = TRANDOM_RANGE) -> int:
	if max_val <= 1:
		return 0
	var seed: int = mt_trandom() % TRANDOM_RANGE
	return seed / ((TRANDOM_RANGE / max_val) + 1)


## 0..max-1 by modulo. Always consumes a draw.
func loadtrandom(max_val: int = TRANDOM_RANGE) -> int:
	return mt_trandom() % max_val


func _push() -> void:
	virtual_buffer += 1
	cur_buffer = virtual_buffer
	if cur_buffer >= BUFFER_NUM:
		cur_buffer = BUFFER_NUM - 1
		overloads += 1


func _seed_current(seed: int) -> void:
	_fill_state(cur_buffer, seed & MASK32)
	_index[cur_buffer] = MT_LEN
	_twist(cur_buffer)


func push_uniform_seed(new_seed: int) -> void:
	_push()
	_seed_current(new_seed & MASK32)


## Pairing function from g_src: p = (s1+s2)(s1+s2+1) + 2*s2, low 32 bits.
static func pair_seed(s1: int, s2: int) -> int:
	var a: int = s1 & MASK32
	var b: int = s2 & MASK32
	return ((a + b) * (a + b + 1) + b * 2) & MASK32


func push_double_seed(seed1: int, seed2: int) -> void:
	_push()
	_seed_current(pair_seed(seed1, seed2))


func push_triple_seed(seed1: int, seed2: int, seed3: int) -> void:
	_push()
	_seed_current(pair_seed(pair_seed(seed1, seed2), seed3))


func pop_seed() -> void:
	if virtual_buffer > 0:
		virtual_buffer -= 1
	cur_buffer = mini(virtual_buffer, BUFFER_NUM - 1)


## Separate LCG stream. Advances first, then scales.
func basic_random(max_val: int = TRANDOM_RANGE) -> int:
	basic_seed = int((int(basic_seed & MASK32) * 907725 + 99979777) % BASIC_MOD)
	return basic_seed / ((BASIC_MOD / max_val) + 1)


func serialize() -> Dictionary:
	var bufs: Array = []
	for b in _buffers:
		bufs.append(Array(b))
	return {
		"buffers": bufs,
		"index": Array(_index),
		"cur_buffer": cur_buffer,
		"virtual_buffer": virtual_buffer,
		"basic_seed": basic_seed,
		"calls": calls,
	}


static func deserialize(data: Dictionary) -> RefCounted:
	# No class_name self-reference: direct launch must not depend on
	# the editor global-class cache having scanned this file.
	var r: Variant = load("res://scripts/df_random.gd").new()
	var bufs: Array = data.get("buffers", [])
	for i in mini(bufs.size(), BUFFER_NUM):
		var src: Array = bufs[i]
		for j in mini(src.size(), MT_LEN):
			r._buffers[i][j] = int(src[j]) & MASK32
	var idx: Array = data.get("index", [])
	for i in mini(idx.size(), BUFFER_NUM):
		r._index[i] = clampi(int(idx[i]), 0, MT_LEN)
	r.cur_buffer = clampi(int(data.get("cur_buffer", 0)), 0, BUFFER_NUM - 1)
	r.virtual_buffer = maxi(0, int(data.get("virtual_buffer", 0)))
	r.basic_seed = int(data.get("basic_seed", 0))
	r.calls = int(data.get("calls", 0))
	return r
