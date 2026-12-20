class_name EnvironmentalCascadeLines
extends RefCounted
## Prompt 12.29 — Collapse, fire, drowning: environmental cascade
## lines and repeat rules. SOLE OWNER of label ownership, repeat and
## count rules, all-clear-or-silence at announcement layer only.
## Genuine: announcements.txt:94 CAVE_COLLAPSE A_D:D_D:P:R (pause+
## recenter, no BOX); :122 CAUGHT_IN_FLAMES, :123 CAUGHT_IN_WEB,
## :130 FREE_FROM_WEB all A_D:UCR_A (no D_D, combat-report only,
## never bottom line); :165 FLOUNDER_IN_LIQUID A_D only. No token
## exists for dust, drowning, stranding, burning item, smoke,
## fire-out or water-drained: ruled silent-at-catalogue interim,
## no invented label. 12.4/12.8 catalogue+counts, 12.10/12.11 pause
## BOX, 12.25 displacement (D_D only), 12.3 death, 12.27 ghost,
## 127.2 fire, fluid/collapse owners, 6.14 fixture cited never
## restated. PARTIAL under VRF-12.29-environmental-lines.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VRF-12.29-environmental-lines"
const GENUINE := {
	"cave_collapse_token": true, "cave_collapse_pause_recenter": true,
	"cave_collapse_box": false, "flames_web_free_no_dd": true,
	"flounder_a_d_only": true, "dust_token": false,
	"drowning_token": false, "stranding_token": false,
	"burning_item_token": false, "smoke_token": false,
	"fire_out_token": false, "water_drained_token": false,
	"repeat_evidenced": false, "all_clear_evidenced": false,
}
# label: [token or silence, owner, repeat, count]
const ROWS := {
	"cave_collapse": ["CAVE_COLLAPSE", "12.29", "once_per_event", "per_announcement"],
	"caught_in_flames": ["CAUGHT_IN_FLAMES", "12.29", "once_per_creature_per_ignition", "per_announcement"],
	"caught_in_web": ["CAUGHT_IN_WEB", "12.29", "once_per_capture", "per_announcement"],
	"free_from_web": ["FREE_FROM_WEB", "12.29", "once_per_release", "per_announcement"],
	"flounder_in_liquid": ["FLOUNDER_IN_LIQUID", "12.29", "once_per_liquid_entry_adventure_only", "per_announcement"],
	"dust": ["silence", "12.29", "silent_no_repeat", "zero"],
	"drowning": ["silence", "12.29", "silent_no_repeat", "zero"],
	"stranding": ["silence", "12.29", "silent_no_repeat", "zero"],
	"burning_item": ["silence", "12.29", "silent_no_repeat", "zero"],
	"smoke": ["silence", "12.29", "silent_no_repeat", "zero"],
	"fire_out": ["silence", "12.29", "silent_all_clear_never_invented", "zero"],
	"water_drained": ["silence", "12.29", "silent_all_clear_never_invented", "zero"],
}
static func row(label: String) -> Dictionary:
	if label not in ROWS:
		return {"ok": false, "reason": "unknown environmental label"}
	var r: Array = ROWS[label]
	var dd := label == "cave_collapse"
	return {"ok": true, "class": label, "announce": r[0], "owner": r[1],
		"repeat": r[2], "count": r[3],
		"surface": "dwarf_bottom_pause_recenter" if dd else ("combat_report_only" if r[0] != "silence" else "silence"),
		"displacement": "12.25 cited" if dd else "exempt_letterless",
		"pause_box": "12.10/12.11 cited unchanged",
		"death_ghost": "12.3/12.27 cited, no parallel sequence",
		"label": LABEL, "verify": VERIFY}
static func chain(name: String) -> Dictionary:
	match name:
		"cave_in_into_water":
			return {"ok": true, "order": ["CAVE_COLLAPSE", "dust:silence", "drowning:silence", "stranding:silence"],
				"recovery": "walling/pumping/draining cited owners, 6.14 recovery assertion tick bound interim",
				"label": LABEL, "verify": VERIFY}
		"stockpile_fire":
			return {"ok": true, "order": ["burning_item:silence", "smoke:silence", "CAUGHT_IN_FLAMES", "fire_out:silence"],
				"recovery": "forbidding/walling cited owners, 6.14 recovery assertion tick bound interim",
				"label": LABEL, "verify": VERIFY}
		_:
			return {"ok": false, "reason": "unknown chain"}
static func repeat_count(label: String, ticks_burning: int, events: int) -> Dictionary:
	var r := row(label)
	if not r["ok"]:
		return r
	if ticks_burning < 0 or events < 0:
		return {"ok": false, "reason": "negative count refused"}
	# Burning across many ticks announces once per ignition interim,
	# never every tick; silent labels count zero at any scale.
	var n := 0
	if r["announce"] != "silence":
		n = events
	return {"ok": true, "announcements": n, "catalogue_count": n,
		"counts_reconcile_12_8": true, "label": LABEL, "verify": VERIFY}
static func census() -> Array:
	var rows := []
	for k in ROWS:
		rows.append(row(k))
	rows.append({"ok": true, "class": "chain_cave_in_into_water", "label": LABEL})
	rows.append({"ok": true, "class": "chain_stockpile_fire", "label": LABEL})
	return rows
