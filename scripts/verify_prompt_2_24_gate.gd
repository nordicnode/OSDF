extends SceneTree
## Prompt 2.24 gate: tile authority forms. Self-test
## plus staged in-memory granted/delegated/revoked/
## contested/overridden/refused/expired/no-authority
## legs, PARTIAL naming VERIFY-52.16-2-24-authority
## and Prompt 70.47. No fixture files, no player save.
const Owner := preload("res://scripts/tile_authority_forms.gd")
var fails := 0
func check(cond: bool, label: String) -> void:
	if not cond:
		fails += 1
		print("FAIL ", label)
func _init() -> void:
	var v: Dictionary = Owner.validate_census()
	check(bool(v["ok"]), "census validates " + str(v["errors"]))
	print("census rows=", v["rows"],
		" impossible=", v["impossible"])
	check(int(v["rows"]) == 224, "224 census rows")
	check(int(v["impossible"]) == 15, "15 impossible rows")
	for row in Owner.census()["rows"]:
		for field in Owner.REQUIRED_FIELDS:
			check(row.has(field),
				"tuple %s %s" % [field, row["id"]])
	var world := FileAccess.get_file_as_string(
		"res://scripts/sim_world.gd")
	check(world.contains("FLAG_REVEALED"),
		"host revealed token")
	var s = Owner.new_state()
	# No-authority and unknown/citizen holders refused.
	check(Owner.attempt(s, "nobody", "designate_dig",
		"t1", 0)["outcome"] == "refused",
		"no holder refused")
	check(not Owner.grant(s, "player", "u1", "unknown",
		"player", "tile", ["designate_dig"], -1, 0)["ok"]
		and not Owner.grant(s, "player", "c1", "citizen",
			"player", "tile", ["designate_dig"], -1,
			0)["ok"]
		and not Owner.grant(s, "office1", "o1", "office",
			"delegation", "area", ["designate_dig"],
			-1, 0)["ok"],
		"unknown/citizen/non-player grant refused")
	# Delegated office designates; player contest
	# overrides, loser revoked not expired.
	check(Owner.grant(s, "player", "office1", "office",
		"delegation", "area",
		["designate_dig", "designate_stockpile",
			"forbid_contents"], 1000, 0)["ok"],
		"office delegation granted")
	check(Owner.attempt(s, "office1", "designate_dig",
		"t1", 10)["outcome"] == "granted",
		"delegated designation granted")
	var contest = Owner.attempt(s, "office1",
		"designate_stockpile", "t1", 11)
	check(contest["outcome"] == "contested"
		and contest["standing"] == "designate_dig",
		"equal rank earlier grant stands, contested")
	var over = Owner.attempt(s, "player",
		"designate_build", "t1", 12)
	check(over["outcome"] == "overridden"
		and over["loser"] == "designate_dig"
		and over["loser_state"] == "revoked",
		"player overrides, loser revoked")
	check(s["tiles"]["t1"]["audit"].size() == 4,
		"audit record retained for disputed acts")
	# Citizen refusal reported, designation stands;
	# citizen override attempt refused, never silent.
	var ref = Owner.citizen_refuse(s, "citizen1", "t1", 13)
	check(ref["ok"] and ref["designation_stands"]
		and s["tiles"]["t1"]["designation"]["act"]
			== "designate_build",
		"citizen refusal stands designation")
	check(Owner.attempt(s, "citizen1", "designate_dig",
		"t1", 14)["outcome"] == "refused",
		"citizen override refused")
	# Forbid binds citizens/office, never player;
	# simulation autoforbid lifted by player only.
	check(Owner.grant(s, "player", "sim", "simulation",
		"simulation", "contents", ["forbid_contents"],
		-1, 0)["ok"], "simulation forbid grant")
	check(Owner.attempt(s, "sim", "forbid_contents",
		"t2", 20)["binds"] == ["citizen", "office"],
		"autoforbid binds citizens and office")
	check(not Owner.attempt(s, "office1", "unforbid",
		"t2", 21)["ok"], "forbid binds office")
	check(Owner.attempt(s, "player", "unforbid",
		"t2", 22)["outcome"] == "allowed",
		"player unforbid lifts simulation forbid")
	# Revocation: placed stand, new acts refused,
	# revoked distinct from expired.
	check(Owner.attempt(s, "office1", "designate_dig",
		"t3", 30)["ok"], "office places before revoke")
	check(Owner.revoke(s, "player", "office1", 31)["ok"],
		"player revokes delegation")
	check(s["tiles"]["t3"]["designation"]["act"]
		== "designate_dig", "placed designation stands")
	var after = Owner.attempt(s, "office1",
		"designate_dig", "t4", 32)
	check(after["outcome"] == "refused"
		and after["state"] == "revoked",
		"revoked delegate new act refused")
	check(not Owner.transfer(s, "office1", "office2",
		"appointment")["ok"],
		"revoked delegation transfers nothing")
	# Expiry distinct; transfer preserves scope/expiry.
	check(Owner.grant(s, "player", "office2", "office",
		"delegation", "area", ["designate_dig"], 50,
		100)["ok"], "short delegation")
	var tr = Owner.transfer(s, "office2", "office3",
		"death")
	check(tr["ok"] and tr["scope"] == "area"
		and int(tr["expires_tick"]) == 150,
		"office transfer on death preserves terms")
	check(Owner.attempt(s, "office3", "designate_dig",
		"t5", 149)["ok"], "successor acts within term")
	var exp = Owner.attempt(s, "office3",
		"designate_dig", "t6", 150)
	check(exp["outcome"] == "refused"
		and exp["state"] == "expired",
		"expired at duration, distinct from revoked")
	check(not Owner.transfer(s, "player", "office3",
		"absence")["ok"]
		and not Owner.transfer(s, "office3", "office4",
			"invented")["ok"],
		"player/unrowed-cause transfer refused")
	# Hazard claims refused by name.
	for claim in ["contested_by_accident",
			"forbid_binds_ungranted",
			"citizen_silent_override", "claim_no_holder",
			"unknown_as_authorised", "revoked_as_expired",
			"contested_as_overridden",
			"refused_as_no_authority",
			"granted_as_delegated"]:
		check(not Owner.resolve_claim(claim)["ok"],
			"hazard refused " + claim)
	# Roundtrip verbatim; forged saves refused.
	var saved = Owner.serialize(s)
	var back = Owner.deserialize(saved)
	check(back["ok"] and back["state"]["tiles"]["t1"][
		"designation"]["act"] == "designate_build"
		and back["state"]["grants"]["office3"]["state"]
			== "expired",
		"roundtrip verbatim")
	var forged = Owner.serialize(s)
	forged["grants"]["bad"] = {"holder": "bad",
		"kind": "unknown", "source": "player",
		"scope": "tile", "acts": ["designate_dig"],
		"state": "granted", "expires_tick": -1,
		"grantor": "player"}
	check(not Owner.deserialize(forged)["ok"],
		"unknown authorised forged refused")
	forged = Owner.serialize(s)
	forged["tiles"]["t2"]["forbid"] = {"by": "sim",
		"kind": "simulation", "scope": "contents",
		"binds": ["citizen", "player"]}
	check(not Owner.deserialize(forged)["ok"],
		"forbid binding player forged refused")
	forged = Owner.serialize(s)
	forged["tiles"]["t1"]["designation"]["kind"] = \
		"citizen"
	check(not Owner.deserialize(forged)["ok"],
		"citizen designation forged refused")
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	check(reg.count("VERIFY-52.16-2-24-authority") >= 1,
		"register row present")
	if fails == 0:
		print("PASS PARTIAL verify_prompt_2_24_gate")
	else:
		print("FAIL verify_prompt_2_24_gate fails=", fails)
	quit(1 if fails > 0 else 0)
