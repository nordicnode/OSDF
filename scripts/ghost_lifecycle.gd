class_name GhostLifecycle
extends RefCounted
## Prompt 12.27 — Ghost lifecycle announcement contract. SOLE OWNER of
## appearance, attack and laid-to-rest ship-or-silent rows and the
## recovery flow at the announcement layer. Genuine evidence first:
## announcements.txt GHOST_ATTACK:148 A_D:D_D:UCR_A and
## BUILDING_TOPPLED_BY_GHOST:293 A_D:D_D (announce, no pause, no BOX);
## CITIZEN_MISSING:160 A_D:D_D:UCR_A. No ghost-appearance and no
## laid-to-rest announcement token exists in the 339 types. Slab binds
## exist in interface.txt (HOTKEY_CRAFTS_SLAB, HOTKEY_BUILDING_SLAB,
## HOTKEY_MASON_SLAB). Appearance/laid-to-rest feedback, timer start
## and value, repeat behaviour and recovery fate are unevidenced.
## Behaviour 176.6, burial/memorial 175.5/175.8, discovery 14.9,
## death rows 12.3, catalogue 12.8, pause/BOX 12.10/12.11, alerts
## 12.25, fixture 6.14 cited never restated.
## PARTIAL under VRF-12.27-ghost-rows (loss-class).
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VRF-12.27-ghost-rows"
# Interim timer: ghost may rise this many ticks after death. Starts at
# death (14.9 cited); announcement rows never precede discovery
# except attack/topple tokens, printed as a classic-hazard row.
const TIMER_TICKS := 100800
const GENUINE := {
	"ghost_attack_token": true,
	"ghost_attack_pause": false,
	"ghost_attack_box": false,
	"building_toppled_by_ghost_token": true,
	"citizen_missing_token": true,
	"appearance_token": false,
	"laid_to_rest_token": false,
	"slab_binds": true,
	"timer_evidenced": false,
	"repeat_behaviour_evidenced": false,
	"recovery_fate_evidenced": false,
}
# Lifecycle rows: announce = token label or "silence"
const ROWS := [
	{"transition": "appearance", "announce": "silence",
		"repeat": "once per ghost; second ghost of same dwarf impossible interim, one ghost per dwarf",
		"note": "no appearance token in genuine catalogue; ghost is a visible unit only interim"},
	{"transition": "attack", "announce": "GHOST_ATTACK",
		"repeat": "every attack re-announces interim, no coalescing",
		"note": "A_D:D_D:UCR_A genuine; fires even if death undiscovered, printed classic hazard interim"},
	{"transition": "building_toppled", "announce": "BUILDING_TOPPLED_BY_GHOST",
		"repeat": "every toppling re-announces interim",
		"note": "A_D:D_D genuine, no pause no BOX"},
	{"transition": "laid_to_rest_burial", "announce": "silence",
		"repeat": "once; haunting stops within 1 tick of burial interim",
		"note": "no laid-to-rest token genuine; ruled silence, helpful confirmation is a defect"},
	{"transition": "laid_to_rest_memorial", "announce": "silence",
		"repeat": "once; haunting stops within 1 tick of slab placement interim",
		"note": "no laid-to-rest token genuine; ruled silence interim"},
	{"transition": "ceasing_other", "announce": "silence",
		"repeat": "once interim",
		"note": "any other ceasing reason behaviour owner 176.6 names; silent interim"},
]
const RECOVERY := [
	{"case": "body_unrecoverable", "fate": "memorial_slab_route",
		"announce": "silence interim; slab for correct dwarf ends haunting"},
	{"case": "wrong_dwarf_slab", "fate": "no_effect",
		"announce": "silence interim; haunting continues, no error line invented"},
	{"case": "memorial_destroyed_after_placement", "fate": "ghost_returns",
		"announce": "silence interim; timer does not restart, ghost returns at once"},
	{"case": "attack_during_recovery", "fate": "recovery_continues",
		"announce": "GHOST_ATTACK row fires; recovery job unaffected interim"},
	{"case": "burial_and_memorial_both", "fate": "first_wins",
		"announce": "silence interim; second action is ordinary burial/memorial, no double row"},
	{"case": "never_laid_to_rest", "fate": "haunts_indefinitely",
		"announce": "silence interim; no invented fallback, stated as such"},
]

static func census() -> Array:
	var rows := []
	for r in ROWS:
		rows.append({"ok": true, "class": "lifecycle:" + r["transition"],
			"label": LABEL, "verify": VERIFY, "announce": r["announce"],
			"repeat": r["repeat"], "note": r["note"],
			"pause_box": "12.10/12.11 cited unchanged",
			"displacement_alert": "12.25 cited unchanged",
			"hazards": "repaired-interim: silence explicit, never omission"})
	rows.append({"ok": true, "class": "timer_start", "label": LABEL,
		"verify": VERIFY, "starts": "at death interim, 14.9 discovery table cited",
		"length_ticks": TIMER_TICKS,
		"sequence": "missing (CITIZEN_MISSING) then found-dead (12.3 cited) then appearance silence; attack/topple tokens may precede discovery, printed hazard",
		"hazards": "repaired-interim: printed exact timer, never posed as classic"})
	for r in RECOVERY:
		rows.append({"ok": true, "class": "recovery:" + r["case"],
			"label": LABEL, "verify": VERIFY, "fate": r["fate"],
			"announce": r["announce"],
			"hazards": "repaired-interim: every failure ruled, silence explicit"})
	return rows

# state: {transition, recovery_case, death_tick, now_tick, discovered,
#         memorial_destroyed}
# Returns announcement rows fired and haunting state after the event.
static func evaluate(state: Dictionary) -> Dictionary:
	var tr := str(state.get("transition", ""))
	var rc := str(state.get("recovery_case", ""))
	if rc != "":
		for r in RECOVERY:
			if r["case"] == rc:
				var haunting: bool = r["fate"] in ["no_effect",
					"ghost_returns", "recovery_continues",
					"haunts_indefinitely"]
				return {"ok": true, "rows": ["GHOST_ATTACK"]
					if rc == "attack_during_recovery" else [],
					"haunting": haunting, "fate": r["fate"]}
		return {"ok": false, "error": "unknown recovery case"}
	for r in ROWS:
		if r["transition"] == tr:
			if tr == "appearance":
				var elapsed := int(state.get("now_tick", 0)) \
					- int(state.get("death_tick", 0))
				if elapsed < 0:
					return {"ok": false, "error": "now before death"}
				if elapsed < TIMER_TICKS:
					return {"ok": true, "rows": [], "haunting": false,
						"risen": false,
						"ticks_remaining": TIMER_TICKS - elapsed}
				return {"ok": true, "rows": [], "haunting": true,
					"risen": true}
			var rows: Array = [] if r["announce"] == "silence" \
				else [r["announce"]]
			var haunting: bool = tr in ["attack", "building_toppled"]
			return {"ok": true, "rows": rows, "haunting": haunting}
	return {"ok": false, "error": "unknown transition"}
