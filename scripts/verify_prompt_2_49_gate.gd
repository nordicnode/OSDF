extends SceneTree
## Prompt 2.49 gate: tile signalling forms.
## Self-test plus staged in-memory unsignalled/
## sent/received/misread/lost/delayed/
## acknowledged/ambiguous/no-signal legs,
## PARTIAL naming
## VERIFY-77-01-F16-2-49-signalling and Prompt
## 70.72. No fixture files, no save.
const Owner := preload(
	"res://scripts/tile_signalling_forms.gd")
var fails := 0


func check(cond: bool, label: String) -> void:
	if not cond:
		fails += 1
		print("FAIL ", label)


func def(s: Dictionary, pid: String,
		surface: String, subject_kind: String,
		sender: String, channel: String,
		encoding: String, receiver: String,
		handling: String, ack_handling: String,
		contents: String) -> Dictionary:
	return Owner.define(s, pid, surface,
		pid + " subject", subject_kind, contents,
		sender, channel, encoding, receiver,
		"exact_reception", handling, "ack_rule",
		ack_handling, "signal_only", 10)


func _init() -> void:
	var v: Dictionary = Owner.validate_census()
	check(bool(v["ok"]), "census validates "
		+ str(v["errors"]))
	print("census rows=", v["rows"],
		" impossible=", v["impossible"])
	check(int(v["rows"]) == 180, "180 rows")
	check(int(v["impossible"]) == 35,
		"35 impossible rows")
	for row in Owner.census()["rows"]:
		for field in Owner.REQUIRED_FIELDS:
			check(row.has(field),
				"tuple %s %s" % [field, row["id"]])
	var s = Owner.new_state()
	# Every surface: unsignalled, sent,
	# received, acknowledged.
	var kinds := ["tile_state_change",
		"designation", "flow_level",
		"designation", "reveal_event"]
	var senders := ["tile_update",
		"look_cursor", "flow_simulation",
		"designation_tool", "tile_update"]
	var channels := ["map_display",
		"look_readout", "flow_state",
		"designation_state", "reveal_state"]
	var receivers := ["player_display",
		"look_cursor", "flow_reader",
		"designation_reader", "reveal_reader"]
	for i in Owner.SURFACES.size():
		var surface: String = Owner.SURFACES[i]
		var pid: String = "surf_" + surface
		check(def(s, pid, surface, kinds[i],
			senders[i], channels[i],
			"glyph_encoding", receivers[i],
			"misread_recorded", "sent",
			"contents " + surface)["ok"],
			"define " + surface)
		check(s["signals"][pid]["variant"]
			== "unsignalled",
			"unsignalled " + surface)
		var r = Owner.send(s, pid,
			"signal " + surface, senders[i],
			channels[i], "glyph_encoding", 100)
		check(r["ok"] and r["outcome"] == "sent",
			"sent " + surface)
		r = Owner.receive(s, pid, receivers[i],
			"exact_reception")
		check(r["ok"]
			and r["outcome"] == "received",
			"received " + surface)
		r = Owner.acknowledge(s, pid, "ack_rule",
			receivers[i])
		check(r["ok"]
			and r["outcome"] == "acknowledged",
			"acknowledged " + surface)
	# Unrowed sender/channel/encoding/receiver.
	check(def(s, "u1", Owner.SURFACES[0],
		"tile_state_change", "tile_update",
		"map_display", "glyph_encoding",
		"player_display", "misread_recorded",
		"sent", "u1 contents")["ok"], "define u1")
	check(not Owner.send(s, "u1", "sig",
		"look_cursor", "map_display",
		"glyph_encoding", 100)["ok"],
		"unrowed sender refused")
	check(not Owner.send(s, "u1", "sig",
		"tile_update", "flow_state",
		"glyph_encoding", 100)["ok"],
		"unrowed channel refused")
	check(not Owner.send(s, "u1", "sig",
		"tile_update", "map_display",
		"numeric_encoding", 100)["ok"],
		"unrowed encoding refused")
	check(Owner.send(s, "u1", "sig u1",
		"tile_update", "map_display",
		"glyph_encoding", 100)["ok"], "send u1")
	check(not Owner.receive(s, "u1",
		"look_cursor", "exact_reception")["ok"],
		"unrowed receiver refused")
	check(not Owner.receive(s, "u1",
		"player_display",
		"tolerant_reception")["ok"],
		"unrowed reception rule refused")
	check(not Owner.acknowledge(s, "u1",
		"ack_rule", "player_display")["ok"],
		"acknowledge before received refused")
	# Delay only past rowed threshold; delayed
	# distinct unsignalled; stale hazard 2.
	check(not Owner.delay(s, "u1", 105)["ok"],
		"early delay refused")
	check(Owner.delay(s, "u1", 111)["outcome"]
		== "delayed", "delayed exact")
	check(not Owner.present_as(s, "u1",
		"unsignalled")["ok"],
		"delayed as unsignalled refused")
	Owner.advance_subject(s, "u1")
	check(not Owner.receive(s, "u1",
		"player_display", "exact_reception")["ok"],
		"stale delayed received as current "
		+ "refused")
	# Misread hazard 1: displayed misread,
	# never acknowledged.
	check(def(s, "m1",
		"tile_inspection_look_cursor",
		"designation", "look_cursor",
		"look_readout", "glyph_encoding",
		"look_cursor", "misread_recorded",
		"sent", "m1 contents")["ok"], "define m1")
	Owner.send(s, "m1", "sig m1", "look_cursor",
		"look_readout", "glyph_encoding", 100)
	check(not Owner.distort(s, "m1",
		"held_ambiguous")["ok"],
		"unrowed distortion handling refused")
	check(Owner.distort(s, "m1",
		"misread_recorded")["outcome"]
		== "misread", "misread exact")
	var d = Owner.display(s, "m1")
	check(d["outcome"] == "misread"
		and str(d["text"]).begins_with("misread"),
		"misread displayed misread")
	check(not Owner.acknowledge(s, "m1",
		"ack_rule", "look_cursor")["ok"],
		"misread acknowledged refused")
	check(not Owner.present_as(s, "m1",
		"acknowledged")["ok"],
		"misread as acknowledged refused")
	check(not Owner.receive(s, "m1",
		"look_cursor", "exact_reception")["ok"],
		"misread as received refused")
	# Lost never received.
	check(def(s, "l1",
		"flow_temperature_tile_states",
		"temperature_warning", "flow_simulation",
		"flow_state", "numeric_encoding",
		"flow_reader", "discarded_recorded",
		"sent", "l1 contents")["ok"], "define l1")
	Owner.send(s, "l1", "sig l1",
		"flow_simulation", "flow_state",
		"numeric_encoding", 100)
	check(Owner.lose(s, "l1",
		"discarded_recorded")["outcome"]
		== "lost", "lost exact")
	check(not Owner.receive(s, "l1",
		"flow_reader", "exact_reception")["ok"],
		"lost as received refused")
	check(not Owner.present_as(s, "l1",
		"received")["ok"],
		"lost presented received refused")
	# Ambiguous: neighbouring tile sharing a
	# label with differing contents is
	# distinguished, never silently shared.
	check(def(s, "a1", Owner.SURFACES[0],
		"tile_state_change", "tile_update",
		"map_display", "glyph_encoding",
		"player_display", "held_ambiguous",
		"sent", "a1 contents")["ok"], "define a1")
	check(def(s, "a2", Owner.SURFACES[0],
		"tile_state_change", "tile_update",
		"map_display", "glyph_encoding",
		"player_display", "held_ambiguous",
		"sent", "a2 contents")["ok"], "define a2")
	Owner.send(s, "a1", "shared sig",
		"tile_update", "map_display",
		"glyph_encoding", 100)
	var ra = Owner.send(s, "a2", "shared sig",
		"tile_update", "map_display",
		"glyph_encoding", 100)
	check(ra["outcome"] == "ambiguous",
		"shared label ambiguous exact")
	d = Owner.display(s, "a2")
	check(str(d["text"]).contains("a2 subject"),
		"ambiguous distinguished by subject")
	check(not Owner.present_as(s, "a2",
		"misread")["ok"],
		"ambiguous as misread refused")
	# Acknowledgement handlings exact.
	for handling in ["returned", "prioritised",
			"merged", "released",
			"left_unacknowledged"]:
		var pid: String = "ack_" + handling
		check(def(s, pid, Owner.SURFACES[0],
			"tile_state_change", "tile_update",
			"map_display", "glyph_encoding",
			"player_display", "misread_recorded",
			handling, pid + " contents")["ok"],
			"define " + pid)
		Owner.send(s, pid, "sig " + pid,
			"tile_update", "map_display",
			"glyph_encoding", 100)
		Owner.receive(s, pid, "player_display",
			"exact_reception")
		var rk = Owner.acknowledge(s, pid,
			"ack_rule", "player_display")
		if handling in ["released",
				"left_unacknowledged"]:
			check(rk["outcome"] == handling
				and s["signals"][pid]["variant"]
					== "received",
				handling + " stays received")
		else:
			check(rk["outcome"]
				== "acknowledged",
				handling + " acknowledged")
	# Acknowledgement invented contrary to
	# rows refused.
	check(def(s, "k1", Owner.SURFACES[0],
		"tile_state_change", "tile_update",
		"map_display", "glyph_encoding",
		"player_display", "misread_recorded",
		"sent", "k1 contents")["ok"], "define k1")
	Owner.send(s, "k1", "sig k1", "tile_update",
		"map_display", "glyph_encoding", 100)
	Owner.receive(s, "k1", "player_display",
		"exact_reception")
	check(not Owner.acknowledge(s, "k1",
		"invented_rule", "player_display")["ok"],
		"invented acknowledgement refused")
	# No-signal explicit, distinct unsignalled.
	check(Owner.define_no_signal(s, "none1",
		Owner.SURFACES[4])["outcome"]
		== "no_signal", "no-signal exact")
	check(not Owner.send(s, "none1", "sig",
		"tile_update", "reveal_state",
		"glyph_encoding", 100)["ok"],
		"no-signal send refused")
	check(not Owner.present_as(s, "none1",
		"unsignalled")["ok"],
		"no-signal as unsignalled refused")
	# Definition refusals.
	check(not def(s, "x1", "unrowed_surface",
		"tile_state_change", "tile_update",
		"map_display", "glyph_encoding",
		"player_display", "misread_recorded",
		"sent", "x")["ok"],
		"unrowed surface refused")
	check(not def(s, "x2", Owner.SURFACES[0],
		"tile_state_change", "tile_update",
		"unrowed_channel", "glyph_encoding",
		"player_display", "misread_recorded",
		"sent", "x")["ok"],
		"unrowed channel define refused")
	check(not def(s, "x3", Owner.SURFACES[0],
		"tile_state_change", "tile_update",
		"map_display", "glyph_encoding",
		"player_display", "misread_recorded",
		"invented", "x")["ok"],
		"unrowed ack handling refused")
	# Roundtrip verbatim.
	var loaded = Owner.load_state(
		Owner.save_state(s))
	check(loaded["ok"], "roundtrip loads")
	check(loaded["state"]["signals"]["m1"][
		"variant"] == "misread"
		and loaded["state"]["signals"]["l1"][
			"variant"] == "lost"
		and loaded["state"]["signals"]["u1"][
			"variant"] == "delayed",
		"roundtrip preserving variants")
	# Forged saves refused.
	var forged = Owner.save_state(s)
	forged["signals"]["none1"]["signal_label"] \
		= "sig"
	check(not Owner.load_state(forged)["ok"],
		"forged no-signal carrying refused")
	forged = Owner.save_state(s)
	forged["signals"]["m1"]["display_variant"] \
		= "acknowledged"
	check(not Owner.load_state(forged)["ok"],
		"forged misread displayed ack refused")
	forged = Owner.save_state(s)
	forged["signals"]["l1"]["variant"] \
		= "received"
	forged["signals"]["l1"]["received_by"] \
		= "flow_reader"
	check(not Owner.load_state(forged)["ok"],
		"forged lost as received refused")
	forged = Owner.save_state(s)
	forged["signals"]["k1"]["variant"] \
		= "acknowledged"
	check(not Owner.load_state(forged)["ok"],
		"forged ack invented refused")
	forged = Owner.save_state(s)
	forged["signals"]["u1"]["variant"] \
		= "received"
	forged["signals"]["u1"]["received_by"] \
		= "player_display"
	check(not Owner.load_state(forged)["ok"],
		"forged stale received refused")
	forged = Owner.save_state(s)
	forged["signals"]["a2"]["shared_with"] = ""
	check(not Owner.load_state(forged)["ok"],
		"forged ambiguous dropped refused")
	# Register row exactly once.
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	check(reg.count(
		"ID: VERIFY-77-01-F16-2-49-signalling")
		== 1, "register row exactly once")
	if fails == 0:
		print("verify_prompt_2_49_gate PASS PARTIAL")
	else:
		print("verify_prompt_2_49_gate FAIL ",
			fails)
	quit(1 if fails > 0 else 0)
