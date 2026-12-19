extends SceneTree
## Tier-1 tools gate: exact DF RNG (g_src algorithm facts) + raw parser.
## Vectors computed independently in Python from the g_src algorithm
## (no tempering, double twist after push-seed, scaled trandom).

func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var R = load("res://scripts/df_random.gd")
	var P = load("res://scripts/raw_parser.gd")

	# push_uniform first words, seeds 0/1/12345/1337.
	var vectors := {
		0: [1499117434, 2949980591, 2242547484, 1470907986],
		1: [2236366539, 1897260300, 2759692669, 3978420720],
		12345: [1334281375, 2504753072, 1293037192, 3006273951],
		1337: [4170753546, 1436007004, 2366387148, 1275306137],
	}
	for seed in vectors:
		var r = R.new()
		r.push_uniform_seed(seed)
		for expected in vectors[seed]:
			var got: int = r.mt_trandom()
			if got != expected:
				fails += 1
				lines.append("mt seed %d got %d want %d" % [seed, got, expected])

	# trandom(100) scaled division, seed 12345.
	var r2 = R.new()
	r2.push_uniform_seed(12345)
	var want100 := [62, 16, 60, 39, 32, 99, 11, 48, 24, 97]
	for expected in want100:
		if r2.trandom(100) != expected:
			fails += 1
			lines.append("trandom100 mismatch")
	# max <= 1 consumes nothing.
	var before: int = r2.calls
	if r2.trandom(1) != 0 or r2.trandom(0) != 0 or r2.calls != before:
		fails += 1
		lines.append("trandom max<=1 consumed or nonzero")

	# Double/triple seed pairing.
	var r3 = R.new()
	r3.push_double_seed(100, 200)
	if r3.mt_trandom() != 2802581141:
		fails += 1
		lines.append("double seed vector")
	var r4 = R.new()
	r4.push_triple_seed(1, 2, 3)
	if r4.mt_trandom() != 2016507712:
		fails += 1
		lines.append("triple seed vector")

	# Buffer stack: push/pop restores prior stream exactly.
	var r5 = R.new()
	r5.mt_init(999)
	var a1: int = r5.mt_trandom()
	r5.push_uniform_seed(42)
	var b1: int = r5.mt_trandom()
	r5.pop_seed()
	var r6 = R.new()
	r6.mt_init(999)
	if r6.mt_trandom() != a1 or r5.mt_trandom() != r6.mt_trandom():
		fails += 1
		lines.append("pop did not restore stream")
	var r7 = R.new()
	r7.push_uniform_seed(42)
	if r7.mt_trandom() != b1:
		fails += 1
		lines.append("pushed stream not reproducible")

	# Overflow clamps to buffer 9, virtual depth unwinds on pop.
	var r8 = R.new()
	for i in 12:
		r8.push_uniform_seed(i)
	if r8.cur_buffer != 9 or r8.virtual_buffer != 12 or r8.overloads != 3:
		fails += 1
		lines.append("overflow clamp wrong")
	for i in 3:
		r8.pop_seed()
	if r8.cur_buffer != 9:
		fails += 1
		lines.append("pop through overload moved buffer early")

	# basic_random LCG, seed 1, max 100.
	var r9 = R.new()
	r9.basic_seed = 1
	var want_basic := [9, 85, 25, 51, 3, 98, 85, 14, 25, 57]
	for expected in want_basic:
		if r9.basic_random(100) != expected:
			fails += 1
			lines.append("basic_random mismatch")

	# Serialize round-trip mid-stream.
	var r10 = R.new()
	r10.push_uniform_seed(777)
	for i in 700:
		r10.mt_trandom()
	var restored = R.deserialize(r10.serialize())
	for i in 50:
		if restored.mt_trandom() != r10.mt_trandom():
			fails += 1
			lines.append("serialize round-trip diverged")
			break

	# Raw parser fixture (invented content, real format).
	var fixture := "creature_test\n\n[OBJECT:CREATURE]\n\n" \
		+ "[CREATURE:TEST_BEAST]\n\t[NAME:test beast:test beasts:test beast]\n" \
		+ "\t[CREATURE_TILE:'B'][COLOR:7:0:1]\n\t[BIOME:ANY_LAND]\n" \
		+ "a comment line with no tokens\n\t[POPULATION_NUMBER:5:10]\n\n" \
		+ "[CREATURE:TEST_BIRD]\n\t[NAME:test bird:test birds:test bird]\n" \
		+ "\t[FLIER][NATURAL]\n"
	var parsed: Dictionary = P.parse_text(fixture)
	if parsed["object_type"] != "CREATURE" or parsed["objects"].size() != 2:
		fails += 1
		lines.append("raw objects wrong")
	if not parsed["errors"].is_empty():
		fails += 1
		lines.append("raw fixture errors: " + str(parsed["errors"]))
	var beast: Dictionary = parsed["objects"][0]
	if beast["id"] != "TEST_BEAST" or beast["tokens"].size() != 5:
		fails += 1
		lines.append("raw beast tokens wrong")
	var name_tok: Dictionary = P.first_token(beast, "NAME")
	if name_tok.is_empty() or name_tok["args"][1] != "test beasts":
		fails += 1
		lines.append("raw NAME args wrong")
	if not P.first_token(beast, "FLIER").is_empty():
		fails += 1
		lines.append("raw absent token not empty")
	# Errors: unclosed + token before object.
	var bad: Dictionary = P.parse_text("[OBJECT:CREATURE]\n[NAME:x]\n[BROKEN\n")
	if bad["errors"].size() != 2:
		fails += 1
		lines.append("raw error count %d want 2" % bad["errors"].size())
	# Coverage audit shape.
	var cov: Dictionary = P.coverage([parsed])
	if cov["total_objects"] != 2 or cov["by_type"]["CREATURE"]["files"] != 1:
		fails += 1
		lines.append("raw coverage wrong")
	lines.append("raw tokens=%d distinct=%d" % [parsed["token_count"],
		parsed["distinct_tokens"]])

	print("DF_RANDOM_RAW_GATE %s fails=%d %s" % [
		"PASS" if fails == 0 else "FAIL", fails, "; ".join(lines)])
	quit(1 if fails > 0 else 0)
