class_name AnnouncementChannels
extends RefCounted
## Prompt 12.33 — Announcement channels: sight, sound,
## survivor report and perceiver state. SOLE OWNER of the
## channel, range, occlusion and perceiver-state layer beneath
## entitlement. Genuine evidence first: announcements.txt:152
## [CREATURE_SOUND:A_D], :153 [MECHANISM_SOUND:A_D] and :171
## [REGULAR_CONVERSATION:A_D] are adventure-only labels and
## evidence NO fortress-mode sound or conversation channel;
## :119 [CITIZEN_DEATH:A_D:D_D:UCR_A], :95 [BIRTH_CITIZEN:
## A_D:D_D:P:R], :98 [STRANGE_MOOD:A_D:D_D:P:R] pin labels and
## flags only. No range, occlusion, perceiver-state or delay
## value is evidenced in 0.47.05 files; every number below is
## interim. 12.31 entitlement, 12.24 discovery predicate cited
## never restated; 12.34/12.38/12.40 cite this owner for
## channels. PARTIAL under VERIFY-29.1-audibility.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-29.1-audibility"
const GENUINE := {
	"creature_sound_adventure_only": true,
	"mechanism_sound_adventure_only": true,
	"regular_conversation_adventure_only": true,
	"fortress_sound_channel_evidenced": false,
	"fortress_conversation_channel_evidenced": false,
	"survivor_report_channel_evidenced": false,
	"range_or_occlusion_evidenced": false,
	"perceiver_state_evidenced": false,
}
# Interim channel table. Every row prints the full tuple:
# source, channel, range/occlusion, eligible perceiver,
# delay, comprehension/failure form. Witness-gated classes
# need an eligible perceiver in channel range; omniscient
# classes are a labelled ruling (12.31 cited), never classic
# fact, with faithful-versus-repaired row printed.
const CLASSES := {
	"citizen_death": {"gate": "witness", "channels": ["sight", "survivor_report"]},
	"theft": {"gate": "witness", "channels": ["sight"]},
	"ambush": {"gate": "witness", "channels": ["sight", "sound"]},
	"feature_discovery": {"gate": "witness", "channels": ["sight"]},
	"birth_citizen": {"gate": "omniscient_ruling", "channels": ["none_omniscient"]},
	"strange_mood": {"gate": "omniscient_ruling", "channels": ["none_omniscient"]},
	"made_artifact": {"gate": "omniscient_ruling", "channels": ["none_omniscient"]},
}
# Interim ranges in tiles, tied to VERIFY row, never classic
# constants. Sight blocked by wall/closed door/fluid/z-gap;
# sound attenuated: walls cap range, closed door caps harder,
# fluid blocks, each z level counts double distance interim.
const CHANNELS := {
	"sight": {"range": 20, "wall": "blocks", "door": "blocks",
		"fluid": "blocks", "z": "blocks", "delay": "immediate"},
	"sound": {"range": 12, "wall": "caps_range_6", "door": "caps_range_3",
		"fluid": "blocks", "z": "double_distance", "delay": "immediate"},
	"survivor_report": {"range": -1, "wall": "n/a", "door": "n/a",
		"fluid": "n/a", "z": "n/a", "delay": "on_return_to_eligible_perceiver"},
	"pet_behaviour": {"range": 20, "wall": "blocks", "door": "blocks",
		"fluid": "blocks", "z": "blocks", "delay": "relay_observed_by_citizen"},
	"none_omniscient": {"range": -1, "wall": "n/a", "door": "n/a",
		"fluid": "n/a", "z": "n/a", "delay": "immediate_ruling"},
}
const PERCEIVERS := ["citizen", "visitor", "merchant", "pet", "trap"]
const STATES := ["awake", "asleep", "unconscious", "deaf", "blind", "off_map"]

static func channel_row(event_class: String) -> Dictionary:
	if event_class not in CLASSES:
		return {"ok": false, "reason": "unknown event class"}
	var c: Dictionary = CLASSES[event_class]
	var rows := []
	for ch in c["channels"]:
		var spec: Dictionary = CHANNELS[ch]
		rows.append({"source": event_class, "channel": ch,
			"range": spec["range"], "occlusion": "wall:%s door:%s fluid:%s z:%s" % [spec["wall"], spec["door"], spec["fluid"], spec["z"]],
			"eligible": "citizen/visitor/merchant" if ch != "pet_behaviour" else "pet perceives, citizen must observe relay",
			"delay": spec["delay"],
			"failure": "no eligible perceiver in range: silence, no telepathy interim",
			"label": LABEL, "verify": VERIFY})
	return {"ok": true, "class": event_class, "gate": c["gate"],
		"omniscient_ruling": "labelled ruling, faithful-versus-repaired row open, never classic fact" if c["gate"] == "omniscient_ruling" else "witness-gated interim",
		"rows": rows, "label": LABEL, "verify": VERIFY}

# One perceiver, one channel. distance tiles, barrier one of
# none/wall/closed_door/fluid, z_gap levels. Returns verdict:
# perceives / delayed / never, with delay form.
static func perceive(channel: String, perceiver: String, state: String,
		distance: int, barrier: String, z_gap: int) -> Dictionary:
	if channel not in CHANNELS:
		return {"ok": false, "reason": "unknown channel"}
	if perceiver not in PERCEIVERS:
		return {"ok": false, "reason": "unknown perceiver class"}
	if state not in STATES:
		return {"ok": false, "reason": "unknown perceiver state"}
	if distance < 0 or z_gap < 0:
		return {"ok": false, "reason": "negative distance refused"}
	if barrier not in ["none", "wall", "closed_door", "fluid"]:
		return {"ok": false, "reason": "unknown barrier"}
	# A trap or mechanism is a source, never a witness interim.
	if perceiver == "trap":
		return {"ok": true, "verdict": "never", "delay": "never",
			"note": "trap firing is a source, not a witness interim",
			"label": LABEL, "verify": VERIFY}
	if state == "off_map" or state == "unconscious":
		return {"ok": true, "verdict": "never", "delay": "never",
			"note": "incapacitated or absent perceiver receives nothing interim",
			"label": LABEL, "verify": VERIFY}
	if channel == "sight" or channel == "pet_behaviour":
		if state == "blind" or state == "asleep":
			return {"ok": true, "verdict": "never", "delay": "never",
				"note": "sight needs awake sighted perceiver interim",
				"label": LABEL, "verify": VERIFY}
		if barrier != "none" or z_gap > 0:
			return {"ok": true, "verdict": "never", "delay": "never",
				"note": "sight blocked by barrier or z separation interim",
				"label": LABEL, "verify": VERIFY}
		if distance > CHANNELS[channel]["range"]:
			return {"ok": true, "verdict": "never", "delay": "never",
				"note": "out of interim sight range", "label": LABEL, "verify": VERIFY}
	if channel == "sound":
		if state == "deaf":
			return {"ok": true, "verdict": "never", "delay": "never",
				"note": "deaf perceiver receives no sound interim",
				"label": LABEL, "verify": VERIFY}
		if barrier == "fluid":
			return {"ok": true, "verdict": "never", "delay": "never",
				"note": "fluid blocks sound interim", "label": LABEL, "verify": VERIFY}
		var cap: int = CHANNELS["sound"]["range"]
		if barrier == "wall":
			cap = 6
		elif barrier == "closed_door":
			cap = 3
		if distance + 2 * z_gap > cap:
			return {"ok": true, "verdict": "never", "delay": "never",
				"note": "out of interim sound range after occlusion",
				"label": LABEL, "verify": VERIFY}
		if state == "asleep":
			return {"ok": true, "verdict": "delayed", "delay": "on_waking",
				"note": "asleep perceiver reports on waking, never same-tick interim",
				"label": LABEL, "verify": VERIFY}
	if channel == "survivor_report":
		if perceiver == "pet":
			return {"ok": true, "verdict": "never", "delay": "never",
				"note": "pet cannot carry a survivor report interim",
				"label": LABEL, "verify": VERIFY}
		return {"ok": true, "verdict": "delayed",
			"delay": "on_return_to_eligible_perceiver",
			"note": "survivor must reach an eligible perceiver interim",
			"label": LABEL, "verify": VERIFY}
	if perceiver == "pet":
		# Pet perceiving does not inform the fortress by itself:
		# a citizen must observe the behaviour (relay row).
		return {"ok": true, "verdict": "delayed",
			"delay": "relay_observed_by_citizen",
			"note": "pet perception alone informs nobody interim",
			"label": LABEL, "verify": VERIFY}
	return {"ok": true, "verdict": "perceives", "delay": "immediate",
		"note": "eligible perceiver in channel range interim",
		"label": LABEL, "verify": VERIFY}

# Whole-event verdict from a perceiver list; each entry is a
# Dictionary channel/perceiver/state/distance/barrier/z_gap.
# Announcement timestamp follows the earliest delay row; a
# witness-gated class with no perceiver stays silent.
static func announce(event_class: String, perceivers: Array) -> Dictionary:
	if event_class not in CLASSES:
		return {"ok": false, "reason": "unknown event class"}
	if CLASSES[event_class]["gate"] == "omniscient_ruling":
		return {"ok": true, "fires": true, "delay": "immediate_ruling",
			"note": "player-omniscient by labelled ruling, never classic fact; faithful-versus-repaired row open",
			"label": LABEL, "verify": VERIFY}
	var best := ""
	for p in perceivers:
		var r := perceive(p["channel"], p["perceiver"], p["state"],
			p["distance"], p["barrier"], p["z_gap"])
		if not r["ok"]:
			return r
		if r["verdict"] == "perceives":
			best = "immediate"
			break
		if r["verdict"] == "delayed" and best == "":
			best = r["delay"]
	if best == "":
		return {"ok": true, "fires": false, "delay": "never",
			"note": "no eligible perceiver in channel range: silence, announcement must not appear interim",
			"label": LABEL, "verify": VERIFY}
	return {"ok": true, "fires": true, "delay": best,
		"note": "timestamp follows delay row, never before conveyance interim",
		"label": LABEL, "verify": VERIFY}

static func census() -> Array:
	var rows := []
	for c in CLASSES:
		var r := channel_row(c)
		for row in r["rows"]:
			rows.append({"ok": true, "class": c + ":" + row["channel"],
				"verdict": r["gate"], "announce": row["delay"],
				"label": LABEL, "verify": VERIFY})
	for s in STATES:
		var p := perceive("sight", "citizen", s, 5, "none", 0)
		rows.append({"ok": true, "class": "state_sight:" + s,
			"verdict": p["verdict"], "announce": p["delay"],
			"label": LABEL, "verify": VERIFY})
	for s in STATES:
		var p := perceive("sound", "citizen", s, 5, "none", 0)
		rows.append({"ok": true, "class": "state_sound:" + s,
			"verdict": p["verdict"], "announce": p["delay"],
			"label": LABEL, "verify": VERIFY})
	return rows
