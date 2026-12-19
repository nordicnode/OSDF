extends RefCounted
## Prompt 2.49: tile signalling forms. Sole
## owner of signalled subject and sender,
## channel, encoding, receiver, reception,
## distortion/loss, acknowledgement and display
## for tiles. Host Prompt 2.48 cited, restated
## none. Template Prompt 70.72 cited, never
## redefined; registers 140.57/444.54 by label
## only; scope 76, representation 59,
## information 40, correspondence 62, feedback
## 65, synchronisation 68, failure 47, absence
## 43, classification 75 cited. All rows
## interim, project-chosen, non-classic,
## PARTIAL naming
## VERIFY-77-01-F16-2-49-signalling. Genuine
## 0.47.05 init/interface checked 2026-12-19
## names only a DESIGNATE_CHANNEL digging bind
## in interface text, and no signal,
## acknowledgement, receiver, encoding,
## distortion or sender token at all in
## announcements/d_init/init/interface/world_gen
## text, and no signalled subject, sender,
## channel/medium, encoding, intended receiver,
## reception rule, distortion/loss handling,
## acknowledgement rule, display rule or
## recording rule, so no classic tile
## signalling rule is claimed and that bind is
## not generalised.

const VERIFY_ID := \
	"VERIFY-77-01-F16-2-49-signalling"
const SURFACES := [
	"map_tile_display_designation",
	"tile_inspection_look_cursor",
	"flow_temperature_tile_states",
	"construction_digging_designations",
	"hidden_revealed_tiles"]
const TRANSITIONS := ["send", "receive",
	"lose", "acknowledge"]
const VARIANTS := ["unsignalled", "sent",
	"received", "misread", "lost", "delayed",
	"acknowledged", "ambiguous", "no_signal"]
const SUBJECT_KINDS := ["tile_state_change",
	"designation", "flow_level",
	"temperature_warning", "reveal_event"]
const SENDERS := ["tile_update",
	"designation_tool", "flow_simulation",
	"look_cursor"]
const CHANNELS := ["map_display",
	"look_readout", "flow_state",
	"designation_state", "reveal_state"]
const ENCODINGS := ["glyph_encoding",
	"colour_encoding", "numeric_encoding",
	"state_encoding"]
const RECEIVERS := ["player_display",
	"look_cursor", "designation_reader",
	"flow_reader", "reveal_reader"]
const RECEPTION_RULES := ["exact_reception",
	"tolerant_reception", "queued_reception"]
const DISTORTION_HANDLINGS := [
	"misread_recorded", "held_ambiguous",
	"discarded_recorded", "returned_sender"]
const ACK_HANDLINGS := ["sent", "returned",
	"prioritised", "merged", "released",
	"left_unacknowledged"]
const DISPLAY_RULES := ["signal_only",
	"signal_with_subject",
	"signal_with_channel"]
const REQUIRED_FIELDS := ["id", "surface",
	"transition", "variant", "impossible",
	"reason", "rule", "outcome",
	"signalled_subject", "sender",
	"channel_medium", "signal_encoding",
	"intended_receiver", "reception_rule",
	"distortion_loss_handling",
	"acknowledgement_rule",
	"signal_display_rule", "signal_recording",
	"verify_id", "interim_label"]


static func _impossible(transition: String,
		variant: String) -> String:
	if variant == "no_signal":
		return "no signal rowed, so no " \
			+ transition + " is invented; " \
			+ "no-signal distinct from " \
			+ "unsignalled, and the surface " \
			+ "prints its no-signal row " \
			+ "explicitly"
	if variant == "unsignalled" \
			and transition != "send":
		return "nothing sent yet, so nothing " \
			+ "can " + transition \
			+ "; unsignalled distinct from " \
			+ "sent, lost, delayed and " \
			+ "no-signal"
	return ""


static func census() -> Dictionary:
	var rows: Array = []
	var impossible := 0
	for surface in SURFACES:
		for transition in TRANSITIONS:
			for variant in VARIANTS:
				var reason := _impossible(
					transition, variant)
				if reason != "":
					impossible += 1
				rows.append({
					"id": surface + "/"
						+ transition + "/"
						+ variant,
					"surface": surface,
					"transition": transition,
					"variant": variant,
					"impossible": reason != "",
					"reason": reason,
					"rule": "interim rule for "
						+ variant + " on "
						+ surface + " via "
						+ transition
						+ "; unsignalled "
						+ "distinct sent, sent "
						+ "distinct received, "
						+ "received distinct "
						+ "misread, misread "
						+ "distinct lost, lost "
						+ "distinct delayed, "
						+ "delayed distinct "
						+ "acknowledged, "
						+ "acknowledged distinct "
						+ "ambiguous, ambiguous "
						+ "distinct no-signal, "
						+ "delayed distinct "
						+ "unsignalled",
					"outcome": variant,
					"signalled_subject":
						"tile state change, "
						+ "designation, flow "
						+ "level, temperature "
						+ "warning or reveal "
						+ "event as rowed for "
						+ surface + "; absence "
						+ "stated in words, "
						+ "never assumed",
					"sender": "tile update, "
						+ "designation tool, "
						+ "flow simulation or "
						+ "look cursor exactly "
						+ "as rowed, never "
						+ "assumed",
					"channel_medium":
						"rowed channel/medium "
						+ "stated exactly, "
						+ "never a blended or "
						+ "unnamed channel; a "
						+ "signal sent over an "
						+ "unrowed channel "
						+ "refused",
					"signal_encoding":
						"rowed encoding stated "
						+ "exactly; a misread "
						+ "encoding never "
						+ "displayed acknowledged, "
						+ "representation 59 "
						+ "cited",
					"intended_receiver":
						"rowed intended "
						+ "receiver; reception "
						+ "by an unrowed "
						+ "receiver refused, "
						+ "information 40 cited",
					"reception_rule":
						"rowed reception rule "
						+ "deciding each signal "
						+ "before it counts as "
						+ "sent, received, "
						+ "misread, lost, delayed "
						+ "or acknowledged, at "
						+ "its rowed timing",
					"distortion_loss_handling":
						"rowed distortion/loss "
						+ "handling stating what "
						+ "is kept, what is "
						+ "discarded and the "
						+ "point past which a "
						+ "further signal counts "
						+ "as delayed rather "
						+ "than merely "
						+ "unsignalled; lost "
						+ "never received, "
						+ "failure 47 and "
						+ "absence 43 cited",
					"acknowledgement_rule":
						"rowed acknowledgement "
						+ "rule; acknowledgements "
						+ "sent, returned, "
						+ "prioritised, merged, "
						+ "released or left "
						+ "unacknowledged as "
						+ "rowed, acknowledged "
						+ "strictly apart from "
						+ "received, feedback 65 "
						+ "and synchronisation "
						+ "68 cited",
					"signal_display_rule":
						"rowed display rule; "
						+ "misread never "
						+ "displayed acknowledged "
						+ "and a neighbouring "
						+ "tile sharing a state "
						+ "distinguished, never "
						+ "silently shared, "
						+ "correspondence 62 "
						+ "cited",
					"signal_recording":
						"send, receive, lose "
						+ "and acknowledge "
						+ "events recorded where "
						+ "rowed, surviving "
						+ "save/load/transform/"
						+ "transfer and "
						+ "destruction as rowed",
					"verify_id": VERIFY_ID,
					"interim_label":
						"interim project-chosen "
						+ "non-classic",
				})
	return {"rows": rows, "impossible": impossible}


static func validate_census() -> Dictionary:
	var c := census()
	var errors: Array = []
	var seen := {}
	for row in c["rows"]:
		if seen.has(row["id"]):
			errors.append("duplicate " + row["id"])
		seen[row["id"]] = true
		for field in REQUIRED_FIELDS:
			if not row.has(field) or \
					str(row[field]) == "":
				if field == "reason" and \
						not row["impossible"]:
					continue
				errors.append("missing " + field
					+ " " + row["id"])
	return {"ok": errors.is_empty(),
		"errors": errors, "rows": c["rows"].size(),
		"impossible": c["impossible"]}


static func new_state() -> Dictionary:
	return {"signals": {}}


static func _refuse(why: String) -> Dictionary:
	return {"ok": false, "outcome": "refused",
		"reason": why}


static func define(state: Dictionary, pid: String,
		surface: String, subject: String,
		subject_kind: String, contents: String,
		sender: String, channel: String,
		encoding: String, receiver: String,
		reception_rule: String,
		distortion_handling: String,
		ack_rule: String, ack_handling: String,
		display_rule: String,
		delay_threshold: int) -> Dictionary:
	if state["signals"].has(pid):
		return _refuse("duplicate signal id")
	if surface not in SURFACES:
		return _refuse("unrowed surface")
	if subject == "":
		return _refuse("signalled subject must "
			+ "be rowed; absence stated, "
			+ "never blank")
	if subject_kind not in SUBJECT_KINDS:
		return _refuse("unrowed signalled "
			+ "subject kind; subjects are "
			+ "rowed, never assumed")
	if sender not in SENDERS:
		return _refuse("unrowed sender refused; "
			+ "senders are rowed, never assumed")
	if channel not in CHANNELS:
		return _refuse("signal over an unrowed "
			+ "channel refused; never a "
			+ "blended or unnamed channel")
	if encoding not in ENCODINGS:
		return _refuse("unrowed signal encoding "
			+ "refused")
	if receiver not in RECEIVERS:
		return _refuse("unrowed intended "
			+ "receiver refused")
	if reception_rule not in RECEPTION_RULES:
		return _refuse("unrowed reception rule "
			+ "refused")
	if distortion_handling \
			not in DISTORTION_HANDLINGS:
		return _refuse("unrowed distortion/loss "
			+ "handling refused")
	if ack_rule == "":
		return _refuse("acknowledgement rule "
			+ "must be rowed; absence stated, "
			+ "never blank")
	if ack_handling not in ACK_HANDLINGS:
		return _refuse("unrowed acknowledgement "
			+ "handling refused")
	if display_rule not in DISPLAY_RULES:
		return _refuse("unrowed signal display "
			+ "rule refused")
	if delay_threshold < 0:
		return _refuse("delay threshold must be "
			+ "rowed; no invented classic "
			+ "trigger")
	state["signals"][pid] = {
		"id": pid, "surface": surface,
		"subject": subject,
		"subject_kind": subject_kind,
		"contents": contents,
		"sender": sender, "channel": channel,
		"encoding": encoding,
		"receiver": receiver,
		"reception_rule": reception_rule,
		"distortion_handling":
			distortion_handling,
		"ack_rule": ack_rule,
		"ack_handling": ack_handling,
		"display_rule": display_rule,
		"delay_threshold": delay_threshold,
		"signal_label": "", "shared_with": "",
		"received_by": "",
		"subject_version": 1,
		"sent_version": 0, "sent_tick": 0,
		"distorted": false, "lost_flag": false,
		"ack_flag": false,
		"variant": "unsignalled",
		"display_variant": "unsignalled",
		"events": ["defined"],
		"verify_id": VERIFY_ID,
		"interim_label":
			"interim project-chosen non-classic",
	}
	return {"ok": true, "outcome": "unsignalled"}


static func define_no_signal(state: Dictionary,
		pid: String, surface: String) \
		-> Dictionary:
	if state["signals"].has(pid):
		return _refuse("duplicate signal id")
	if surface not in SURFACES:
		return _refuse("unrowed surface")
	state["signals"][pid] = {
		"id": pid, "surface": surface,
		"subject":
			"absent: no signalled subject rowed",
		"subject_kind": "tile_state_change",
		"contents": "",
		"sender": "tile_update",
		"channel": "map_display",
		"encoding": "glyph_encoding",
		"receiver": "player_display",
		"reception_rule": "exact_reception",
		"distortion_handling":
			"discarded_recorded",
		"ack_rule": "absent: no rule rowed",
		"ack_handling": "left_unacknowledged",
		"display_rule": "signal_only",
		"delay_threshold": 0,
		"signal_label": "", "shared_with": "",
		"received_by": "",
		"subject_version": 0,
		"sent_version": 0, "sent_tick": 0,
		"distorted": false, "lost_flag": false,
		"ack_flag": false,
		"variant": "no_signal",
		"display_variant": "no_signal",
		"events": ["no_signal"],
		"verify_id": VERIFY_ID,
		"interim_label":
			"interim project-chosen non-classic",
	}
	return {"ok": true, "outcome": "no_signal"}


static func _entry(state: Dictionary,
		pid: String) -> Dictionary:
	return state["signals"].get(pid, {})


static func _sharer(state: Dictionary,
		pid: String, label: String) -> String:
	var e := _entry(state, pid)
	for other_id in state["signals"]:
		if other_id == pid:
			continue
		var o: Dictionary = \
			state["signals"][other_id]
		if o["contents"] == e["contents"]:
			continue
		if o["signal_label"] == label \
				and label != "":
			return other_id
	return ""


static func send(state: Dictionary, pid: String,
		label: String, sender: String,
		channel: String, encoding: String,
		tick: int) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown signal")
	if e["variant"] == "no_signal":
		return _refuse("no signal rowed; no "
			+ "signal invented, no-signal "
			+ "distinct from unsignalled")
	if e["variant"] not in ["unsignalled",
			"lost", "misread", "ambiguous"]:
		return _refuse("signal already in "
			+ "flight or settled; " \
			+ str(e["variant"])
			+ " distinct from unsignalled")
	if sender != e["sender"]:
		return _refuse("signal from an unrowed "
			+ "sender refused; never by "
			+ "display accident")
	if channel != e["channel"]:
		return _refuse("signal sent over an "
			+ "unrowed channel refused")
	if encoding != e["encoding"]:
		return _refuse("signal encoding "
			+ "contrary to rows refused")
	if label == "":
		return _refuse("signal label must be "
			+ "rowed; absence stated, "
			+ "never blank")
	var other := _sharer(state, pid, label)
	e["signal_label"] = label
	e["sent_version"] = e["subject_version"]
	e["sent_tick"] = tick
	e["distorted"] = false
	e["lost_flag"] = false
	e["ack_flag"] = false
	e["received_by"] = ""
	if other != "":
		if e["ack_handling"] == "merged":
			e["shared_with"] = other
			e["variant"] = "ambiguous"
			e["display_variant"] = "ambiguous"
			e["events"].append("send:merged")
			return {"ok": true,
				"outcome": "ambiguous",
				"shared_with": other}
		e["shared_with"] = other
		e["variant"] = "ambiguous"
		e["display_variant"] = "ambiguous"
		e["events"].append("send:ambiguous")
		return {"ok": true,
			"outcome": "ambiguous",
			"shared_with": other}
	e["shared_with"] = ""
	e["variant"] = "sent"
	e["display_variant"] = "sent"
	e["events"].append("send:" + label)
	return {"ok": true, "outcome": "sent"}


static func advance_subject(state: Dictionary,
		pid: String) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown signal")
	e["subject_version"] = \
		int(e["subject_version"]) + 1
	e["events"].append("subject_advanced")
	return {"ok": true,
		"outcome": e["variant"],
		"subject_version": e["subject_version"]}


static func distort(state: Dictionary,
		pid: String, handling: String) \
		-> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown signal")
	if e["variant"] not in ["sent", "delayed"]:
		return _refuse("only a sent signal can "
			+ "be distorted; "
			+ str(e["variant"])
			+ " distinct from misread")
	if handling != e["distortion_handling"]:
		return _refuse("distortion handling "
			+ "contrary to rows refused")
	e["distorted"] = true
	match handling:
		"held_ambiguous":
			e["variant"] = "ambiguous"
			e["display_variant"] = "ambiguous"
			e["events"].append(
				"distort:held_ambiguous")
			return {"ok": true,
				"outcome": "ambiguous"}
		"discarded_recorded":
			e["variant"] = "lost"
			e["lost_flag"] = true
			e["display_variant"] = "lost"
			e["events"].append(
				"distort:discarded_recorded")
			return {"ok": true,
				"outcome": "lost"}
		"returned_sender":
			e["variant"] = "misread"
			e["display_variant"] = "misread"
			e["events"].append(
				"distort:returned_sender")
			return {"ok": true,
				"outcome": "misread"}
		_:  # misread_recorded
			e["variant"] = "misread"
			e["display_variant"] = "misread"
			e["events"].append(
				"distort:misread_recorded")
			return {"ok": true,
				"outcome": "misread"}


static func lose(state: Dictionary, pid: String,
		handling: String) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown signal")
	if e["variant"] not in ["sent", "delayed"]:
		return _refuse("only a sent signal can "
			+ "be lost; " + str(e["variant"])
			+ " distinct from lost")
	if handling != e["distortion_handling"]:
		return _refuse("loss handling contrary "
			+ "to rows refused")
	e["variant"] = "lost"
	e["lost_flag"] = true
	e["display_variant"] = "lost"
	e["events"].append("lose:" + handling)
	return {"ok": true, "outcome": "lost"}


static func delay(state: Dictionary, pid: String,
		tick: int) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown signal")
	if e["variant"] != "sent":
		return _refuse("only a sent signal can "
			+ "be delayed; "
			+ str(e["variant"])
			+ " distinct from delayed, "
			+ "delayed never unsignalled")
	if tick - int(e["sent_tick"]) \
			<= int(e["delay_threshold"]):
		return _refuse("delay invented before "
			+ "its rowed threshold refused; "
			+ "no invented classic trigger")
	e["variant"] = "delayed"
	e["display_variant"] = "delayed"
	e["events"].append("delayed")
	return {"ok": true, "outcome": "delayed"}


static func receive(state: Dictionary,
		pid: String, receiver: String,
		reception_rule: String) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown signal")
	if e["variant"] == "lost":
		return _refuse("lost presented as "
			+ "received refused; lost "
			+ "distinct from received")
	if e["variant"] == "misread":
		return _refuse("misread presented as "
			+ "received refused; misread "
			+ "distinct from received and "
			+ "from acknowledged")
	if e["variant"] not in ["sent", "delayed"]:
		return _refuse("nothing in flight to "
			+ "receive; " + str(e["variant"])
			+ " distinct from received")
	if receiver != e["receiver"]:
		return _refuse("reception by an "
			+ "unrowed receiver refused")
	if reception_rule != e["reception_rule"]:
		return _refuse("reception contrary to "
			+ "its rowed reception rule "
			+ "refused")
	# Hazard 2 repaired: a delayed signal
	# repainting a tile after its rowed state
	# changed again is never received as
	# current; it must be re-sent.
	if int(e["sent_version"]) \
			!= int(e["subject_version"]):
		return _refuse("stale signal received "
			+ "as current refused; rowed "
			+ "state changed again after "
			+ "sending, re-send required")
	if bool(e["distorted"]):
		e["variant"] = "misread"
		e["display_variant"] = "misread"
		e["events"].append("receive:misread")
		return {"ok": true, "outcome": "misread"}
	e["variant"] = "received"
	e["display_variant"] = "received"
	e["received_by"] = receiver
	e["events"].append("receive:" + receiver)
	return {"ok": true, "outcome": "received"}


static func acknowledge(state: Dictionary,
		pid: String, ack_rule: String,
		receiver: String) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown signal")
	if e["variant"] == "misread":
		return _refuse("misread presented as "
			+ "acknowledged refused; "
			+ "acknowledgement invented "
			+ "contrary to rows")
	if e["variant"] != "received":
		return _refuse("only a received signal "
			+ "is acknowledged; "
			+ str(e["variant"])
			+ " distinct from acknowledged, "
			+ "acknowledged strictly apart "
			+ "from received")
	if ack_rule != e["ack_rule"]:
		return _refuse("acknowledgement "
			+ "invented contrary to rows "
			+ "refused; only on its rowed "
			+ "acknowledgement rule")
	if receiver != e["receiver"]:
		return _refuse("acknowledgement from "
			+ "an unrowed receiver refused")
	match e["ack_handling"]:
		"released", "left_unacknowledged":
			e["events"].append("ack:"
				+ str(e["ack_handling"]))
			return {"ok": true,
				"outcome":
					e["ack_handling"]}
		_:
			e["variant"] = "acknowledged"
			e["display_variant"] = \
				"acknowledged"
			e["ack_flag"] = true
			e["events"].append("ack:"
				+ str(e["ack_handling"]))
			return {"ok": true,
				"outcome": "acknowledged"}


static func display(state: Dictionary,
		pid: String) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown signal")
	if e["variant"] in ["unsignalled",
			"no_signal"]:
		return {"ok": true,
			"outcome": e["variant"], "text": ""}
	# Hazard 1 repaired: a misread encoding
	# is displayed misread, never as an
	# acknowledgement, and a neighbouring
	# tile sharing the state is distinguished
	# by subject, never silently shared.
	var text: String = str(e["variant"]) + ": " \
		+ str(e["signal_label"])
	if e["variant"] == "ambiguous" \
			or str(e["shared_with"]) != "":
		text += " (" + str(e["subject"]) + ")"
		return {"ok": true,
			"outcome": e["variant"],
			"text": text}
	match e["display_rule"]:
		"signal_with_subject":
			text += " (" + str(e["subject"]) \
				+ ")"
		"signal_with_channel":
			text += " [" + str(e["channel"]) \
				+ "]"
	return {"ok": true, "outcome": e["variant"],
		"text": text}


static func present_as(state: Dictionary,
		pid: String, variant: String) \
		-> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown signal")
	if variant != e["variant"]:
		return _refuse("presenting "
			+ str(e["variant"]) + " as "
			+ variant + " refused; variants "
			+ "are distinct, lost never "
			+ "received, misread never "
			+ "acknowledged, no-signal never "
			+ "unsignalled, delayed never "
			+ "unsignalled")
	return {"ok": true, "outcome": variant}


static func save_state(state: Dictionary) \
		-> Dictionary:
	return state.duplicate(true)


static func load_state(saved: Dictionary) \
		-> Dictionary:
	if not saved.has("signals"):
		return _refuse("saved state without "
			+ "signals refused")
	for pid in saved["signals"]:
		var e: Dictionary = saved["signals"][pid]
		if e["surface"] not in SURFACES:
			return _refuse("forged unrowed "
				+ "surface refused")
		if e["variant"] not in VARIANTS:
			return _refuse("forged unrowed "
				+ "variant refused")
		if e["sender"] not in SENDERS \
				or e["channel"] not in CHANNELS \
				or e["encoding"] \
					not in ENCODINGS \
				or e["receiver"] \
					not in RECEIVERS:
			return _refuse("forged unrowed "
				+ "sender, channel, encoding "
				+ "or receiver refused")
		if e["variant"] == "no_signal" \
				and (e["signal_label"] != "" \
				or int(e["sent_tick"]) != 0):
			return _refuse("forged no-signal "
				+ "carrying a signal refused; "
				+ "no-signal never "
				+ "unsignalled")
		if e["variant"] == "unsignalled" \
				and int(e["sent_tick"]) != 0:
			return _refuse("forged delayed or "
				+ "sent presented unsignalled "
				+ "refused; delayed never "
				+ "unsignalled")
		if e["variant"] in ["sent", "delayed",
				"received", "acknowledged"] \
				and e["signal_label"] == "":
			return _refuse("forged in-flight "
				+ "signal without a label "
				+ "refused")
		# Hazard 1 repaired on reload: a
		# misread encoding displayed as an
		# acknowledgement.
		if e["variant"] == "misread" \
				and e["display_variant"] \
					== "acknowledged":
			return _refuse("forged misread "
				+ "displayed acknowledged "
				+ "refused")
		if e["variant"] == "acknowledged" \
				and (not bool(e["ack_flag"]) \
				or bool(e["distorted"])):
			return _refuse("forged acknowledged "
				+ "without a rowed "
				+ "acknowledgement refused; "
				+ "acknowledgement invented "
				+ "contrary to rows")
		if e["variant"] in ["received",
				"acknowledged"] \
				and bool(e["lost_flag"]):
			return _refuse("forged lost "
				+ "presented received refused")
		if e["variant"] in ["received",
				"acknowledged"] \
				and e["received_by"] \
					!= e["receiver"]:
			return _refuse("forged reception "
				+ "by an unrowed receiver "
				+ "refused")
		# Hazard 2 repaired on reload: a
		# delayed signal received as current
		# after its rowed state changed
		# again.
		if e["variant"] in ["received",
				"acknowledged"] \
				and int(e["sent_version"]) \
					!= int(e[
						"subject_version"]):
			return _refuse("forged stale signal "
				+ "received as current "
				+ "refused")
		if e["variant"] == "ambiguous" \
				and e["shared_with"] == "" \
				and not bool(e["distorted"]):
			return _refuse("forged ambiguous "
				+ "without a shared or "
				+ "distorted signal refused; "
				+ "ambiguous distinct from "
				+ "misread")
		if e["variant"] == "lost" \
				and not bool(e["lost_flag"]):
			return _refuse("forged lost without "
				+ "a loss record refused")
		if e["verify_id"] != VERIFY_ID:
			return _refuse("forged verify id "
				+ "refused")
	return {"ok": true, "state": saved}
