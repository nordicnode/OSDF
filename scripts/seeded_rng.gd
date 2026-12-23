class_name SeededRng
extends RefCounted

## Pure deterministic 32-bit xorshift128 PRNG (Marsaglia 2003).
## Uses explicit 32-bit bitmasking so results are bit-identical across
## native desktop and WebAssembly builds. Never touches Godot global RNG.

const MASK32 := 0xFFFFFFFF

var s0: int = 1
var s1: int = 2
var s2: int = 3
var s3: int = 4
var calls: int = 0


func _init(seed_val: int = 1337, stream_salt: int = 0) -> void:
	reseed(seed_val, stream_salt)


func reseed(seed_val: int, stream_salt: int = 0) -> void:
	var z: int = ((seed_val & MASK32) ^ (((stream_salt * 0x9E3779B9) & MASK32))) & MASK32
	s0 = _splitmix32(z)
	z = (z + 0x9E3779B9) & MASK32
	s1 = _splitmix32(z)
	z = (z + 0x9E3779B9) & MASK32
	s2 = _splitmix32(z)
	z = (z + 0x9E3779B9) & MASK32
	s3 = _splitmix32(z)
	if (s0 | s1 | s2 | s3) == 0:
		s0 = 0x12345678
	calls = 0


static func _splitmix32(x: int) -> int:
	var z: int = (x + 0x9E3779B9) & MASK32
	z = ((z ^ (z >> 16)) * 0x85EBCA6B) & MASK32
	z = ((z ^ (z >> 13)) * 0xC2B2AE35) & MASK32
	z = (z ^ (z >> 16)) & MASK32
	return z


func next_u32() -> int:
	var t: int = s3
	var s: int = s0
	s3 = s2
	s2 = s1
	s1 = s
	t = (t ^ ((t << 11) & MASK32)) & MASK32
	t = (t ^ (t >> 8)) & MASK32
	s0 = (t ^ s ^ (s >> 19)) & MASK32
	calls += 1
	return s0


## Inclusive integer range [min_val, max_val].
func next_int(min_val: int, max_val: int) -> int:
	if max_val <= min_val:
		return min_val
	var span: int = (max_val - min_val) + 1
	return min_val + (next_u32() % span)


## Returns true with probability pct / 100.
func next_chance(pct: int) -> bool:
	if pct <= 0:
		return false
	if pct >= 100:
		return true
	return (next_u32() % 100) < pct


## Returns true with probability num / denom.
func next_ratio(num: int, denom: int) -> bool:
	if num <= 0 or denom <= 0:
		return false
	if num >= denom:
		return true
	return (next_u32() % denom) < num


func pick(arr: Array) -> Variant:
	if arr.is_empty():
		return null
	return arr[next_u32() % arr.size()]


func state_hash() -> int:
	var h: int = 2166136261
	for v in [s0, s1, s2, s3, calls]:
		h = ((h ^ (v & MASK32)) * 16777619) & MASK32
	return h


func serialize() -> Dictionary:
	return {
		"s0": s0,
		"s1": s1,
		"s2": s2,
		"s3": s3,
		"calls": calls,
	}


# No return type / self load: own class_name does not
# resolve in fresh archive staging (no global class cache).
static func deserialize(data: Dictionary):
	var rng = load("res://scripts/seeded_rng.gd").new(1, 0)
	rng.s0 = int(data.get("s0", 1)) & MASK32
	rng.s1 = int(data.get("s1", 2)) & MASK32
	rng.s2 = int(data.get("s2", 3)) & MASK32
	rng.s3 = int(data.get("s3", 4)) & MASK32
	rng.calls = int(data.get("calls", 0))
	if (rng.s0 | rng.s1 | rng.s2 | rng.s3) == 0:
		rng.s0 = 0x12345678
	return rng
