class_name DfStreamRng
extends "res://scripts/seeded_rng.gd"

## Live-simulation stream backed by the exact classic generator
## (DfRandom, Prompt 1.1), exposing the SeededRng call-site API so
## migration is system-by-system without touching every consumer.
##
## Exactness: draws are DfRandom trandom/mt_trandom, seeded with the
## classic push_double_seed pairing. Bounded draws use trandom's
## scaled division (max <= 1 consumes nothing), NOT modulo.
## Interim, labelled: genuine DF has ONE global stream with push/pop
## buffers; OSDF still separates world/creatures/events/names into
## salted streams (101/202/303/404). Stream separation and salt
## values are invented and stay VERIFY/PARTIAL until staged genuine
## evidence pins call order on a single stream.

const DfRandomScript := preload("res://scripts/df_random.gd")
# Explicit preload: no global class cache in fresh archive.
const SeededRng = preload("res://scripts/seeded_rng.gd")

var df: RefCounted
var stream_seed: int = 0
var stream_salt: int = 0


func _init(seed_val: int = 1337, salt: int = 0) -> void:
	stream_seed = seed_val
	stream_salt = salt
	df = DfRandomScript.new()
	df.push_double_seed(seed_val, salt)
	calls = 0


func next_u32() -> int:
	calls += 1
	return df.mt_trandom()


func next_int(min_val: int, max_val: int) -> int:
	if max_val <= min_val:
		return min_val
	calls += 1
	return min_val + df.trandom((max_val - min_val) + 1)


func next_chance(pct: int) -> bool:
	if pct <= 0:
		return false
	if pct >= 100:
		return true
	calls += 1
	return df.trandom(100) < pct


func next_ratio(num: int, denom: int) -> bool:
	if num <= 0 or denom <= 0:
		return false
	if num >= denom:
		return true
	calls += 1
	return df.trandom(denom) < num


func pick(arr: Array) -> Variant:
	if arr.is_empty():
		return null
	if arr.size() == 1:
		return arr[0]
	calls += 1
	return arr[df.trandom(arr.size())]


func state_hash() -> int:
	var h: int = 2166136261
	h = ((h ^ (stream_seed & MASK32)) * 16777619) & MASK32
	h = ((h ^ (stream_salt & MASK32)) * 16777619) & MASK32
	h = ((h ^ (df.calls & MASK32)) * 16777619) & MASK32
	h = ((h ^ (df.cur_buffer & MASK32)) * 16777619) & MASK32
	var idx: int = df._index[df.cur_buffer]
	h = ((h ^ (idx & MASK32)) * 16777619) & MASK32
	var word: int = df._buffers[df.cur_buffer][mini(idx, 623)]
	h = ((h ^ (word & MASK32)) * 16777619) & MASK32
	return h


func serialize() -> Dictionary:
	return {
		"kind": "df_random_stream",
		"seed": stream_seed,
		"salt": stream_salt,
		"calls": calls,
		"df": df.serialize(),
	}


static func deserialize_stream(data: Dictionary) -> SeededRng:
	if str(data.get("kind", "")) != "df_random_stream":
		# Legacy xorshift save: keep the old generator for that save
		# rather than silently reseeding mid-fortress.
		return SeededRng.deserialize(data)
	var r: Variant = load("res://scripts/df_stream_rng.gd").new(
		int(data.get("seed", 1337)), int(data.get("salt", 0)))
	r.df = DfRandomScript.deserialize(data.get("df", {}))
	r.calls = int(data.get("calls", 0))
	return r
