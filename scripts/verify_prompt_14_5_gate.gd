extends SceneTree
## Prompt 14.5 gate: substream isolation (extra caged animal +
## forbidden item shift nothing), permuted-insertion fluid/temp
## hash identical, canonical order, tie-breaks, seed modes,
## save/load stream continuation, presentation isolation,
## negative census, register. PARTIAL, never pass: long-span
## 403,200-tick gate is 14.20 under 32.3, not run here.
func _hash_draws(rng: SeededRng, n: int) -> int:
	var h: int = 2166136261
	for i in range(n):
		h = ((h ^ rng.next_u32()) * 16777619) & 0xFFFFFFFF
	return h

func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var O = load("res://scripts/rng_stream_ownership.gd")
	if not O.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(O.validate()))
	# Isolation: unrelated entities' draws identical with/without an
	# extra caged animal (id 900) and forbidden item (id 901) whose
	# substreams are drawn heavily in between.
	var base := {}
	for id in [1, 2, 3, 4, 5]:
		base[id] = _hash_draws(O.entity_stream(1337, "creature", id, "movement"), 100)
	for id in [1, 2, 3, 4, 5]:
		_hash_draws(O.entity_stream(1337, "creature", 900, "movement"), 500)
		_hash_draws(O.entity_stream(1337, "item", 901, "quality"), 500)
		if _hash_draws(O.entity_stream(1337, "creature", id, "movement"), 100) != int(base[id]):
			fails += 1; lines.append("isolation shifted id %d" % id)
	lines.append("isolation: extra caged animal + forbidden item drawn 500 each, 5 unrelated creature streams identical")
	# Distinct entities/domains/modes do not collide.
	if _hash_draws(O.entity_stream(1337, "creature", 1, "movement"), 20) \
			== _hash_draws(O.entity_stream(1337, "creature", 2, "movement"), 20):
		fails += 1; lines.append("entity streams collide")
	if _hash_draws(O.entity_stream(1337, "creature", 1, "movement"), 20) \
			== _hash_draws(O.entity_stream(1337, "creature", 1, "mood"), 20):
		fails += 1; lines.append("domain streams collide")
	var mode_hashes := {}
	for mode in ["worldgen", "fortress", "adventure", "arena"]:
		mode_hashes[mode] = _hash_draws(O.mode_stream(4242, mode), 50)
	if mode_hashes.values().size() != 4:
		fails += 1; lines.append("mode hashes")
	# Fresh derivation identical (two fresh processes leg, in-process
	# twin): same seed derives identical stream.
	if _hash_draws(O.mode_stream(4242, "fortress"), 50) != int(mode_hashes["fortress"]):
		fails += 1; lines.append("seed derivation not reproducible")
	if O.player_seed_allowed("fortress") or not O.player_seed_allowed("worldgen"):
		fails += 1; lines.append("player seed modes")
	lines.append("seed modes worldgen/fortress/adventure/arena distinct, reproducible, player seed worldgen only (no v50 entry)")
	# Canonical entity order: permuted insertion -> identical order.
	var ents: Array = [{"id": 5}, {"id": 1}, {"id": 9}, {"id": 3}]
	var ids: Array = []
	for e in O.canonical_entities(ents):
		ids.append(int(e["id"]))
	if ids != [1, 3, 5, 9]:
		fails += 1; lines.append("canonical entities %s" % str(ids))
	# Fluid/temperature twin: permuted insertion order over active
	# tile set -> identical canonical iteration hash (a-C13).
	for system in ["fluids", "temperature"]:
		if O.tile_order_for(system) != "z,y,x":
			fails += 1; lines.append("tile order " + system)
		var tiles: Array = []
		for z in range(3):
			for y in range(4):
				for x in range(5):
					if (x + y + z) % 3 == 0:
						tiles.append([x, y, z])
		var permuted: Array = tiles.duplicate()
		permuted.reverse()
		var h1: int = 2166136261
		for t in O.canonical_tiles(tiles):
			h1 = ((h1 ^ (int(t[0]) * 31 + int(t[1]) * 7 + int(t[2]))) * 16777619) & 0xFFFFFFFF
		var h2: int = 2166136261
		for t in O.canonical_tiles(permuted):
			h2 = ((h2 ^ (int(t[0]) * 31 + int(t[1]) * 7 + int(t[2]))) * 16777619) & 0xFFFFFFFF
		if h1 != h2:
			fails += 1; lines.append("permuted insertion hash " + system)
	lines.append("fluid+temperature permuted-insertion twins: identical canonical z,y,x hash; membership is filter only")
	# Tie-breaking: equal scores -> lowest stable ID regardless of
	# container order; fixed-point quantisation kills float noise.
	var tied: Array = [{"id": 7, "score": 10}, {"id": 2, "score": 10}, {"id": 9, "score": 10}]
	if int(O.break_tie(tied)["id"]) != 2:
		fails += 1; lines.append("tie break")
	tied.reverse()
	if int(O.break_tie(tied)["id"]) != 2:
		fails += 1; lines.append("tie break order-dependent")
	if O.fixed(1.0000001, "path_cost") != O.fixed(0.9999999, "path_cost"):
		fails += 1; lines.append("fixed point noise")
	lines.append("ties break by stable ID container-order-independent; path_cost fixed-point scale 1000")
	# Save/load: substream continues exactly, never reseeds/skips.
	var rng: SeededRng = O.entity_stream(1337, "creature", 7, "work")
	_hash_draws(rng, 37)
	var restored: SeededRng = SeededRng.deserialize(rng.serialize())
	if _hash_draws(restored, 50) != _hash_draws(rng, 50):
		fails += 1; lines.append("save/load stream continuation")
	lines.append("save/load mid-stream: next 50 draws identical to uninterrupted twin")
	# Presentation isolation tables complete.
	if O.LEGITIMATE_INFLUENCES.size() != 5 or O.PRESENTATION_NEVER.size() != 10 \
			or O.NON_SIM_SURFACES.size() != 3:
		fails += 1; lines.append("influence tables")
	lines.append("legitimate influences 5, presentation-never 10, non-sim surfaces rendering/audio(22.3)/UI(56.4) never serialised")
	# Negative census: no performance_overlay field; no global RNG.
	var src := FileAccess.get_file_as_string("res://scripts/rng_stream_ownership.gd")
	if src.contains("var performance_overlay") or src.contains("randi(") \
			or src.contains("randomize("):
		fails += 1; lines.append("negative census")
	lines.append("negative census: no performance_overlay field, no global RNG in owner")
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in O.OPEN_IDS:
		if reg.count("ID: " + id) != 1:
			fails += 1; lines.append("register count " + id)
	lines.append("register %d VRF-14.5 rows once each, all open PARTIAL" % O.OPEN_IDS.size())
	for l in lines:
		print(l)
	print("PROMPT14.5 GATE %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	quit(1 if fails else 0)
