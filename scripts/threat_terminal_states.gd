class_name ThreatTerminalStates
extends RefCounted
## Prompt 12.47 — Threat terminal states:
## departed, captured, killed and despawned
## cleanup. SOLE OWNER of threat terminal
## cleanup for parents 1-70. 12.24 owns
## arrival/reinforcement/flight/lifting/
## departure and the siege-active predicate,
## cited never restated; 12.50 cascade-caught
## entities; 18.12 job claim-release order;
## 20.21 tombstones and ID non-reuse; 17.11
## unit-list fate; 13.16 report residue;
## 19.27 stocks. All cited, never restated.
## Genuine evidence first: announcements.txt
## :64-78 AMBUSH_* A_D:D_D:P:R, :66
## AMBUSH_HERO also BOX, :106
## MEGABEAST_ARRIVAL BOX:P:R, :159
## UNDEAD_ATTACK BOX:P:R, :145/:146
## NIGHT_ATTACK_STARTS/ENDS BOX only; no
## siege, departed, captured, surrendered or
## despawned announcement class in the 339
## types; interface.txt cage binds
## HOTKEY_BUILDING_CAGE, HOTKEY_TRAP_CAGE,
## BUILDJOB_CAGE_FREE/ASSIGN; capture 11
## SIEGE header word. Exit fate, loot fate,
## prisoner retention and re-entry identity
## unevidenced; absence prints as absence.
## PARTIAL under VERIFY-32.1-threat-terminals.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-32.1-threat-terminals"
const KEYS := ["fled_off_map", "departed_unseen",
	"captured_caged", "killed_on_map",
	"killed_off_map", "surrendered",
	"despawned_at_edge"]
const GENUINE := {
	"ambush_family_pause_recenter": true,
	"megabeast_arrival_box": true,
	"no_siege_announcement_class": true,
	"no_departed_announcement_class": true,
	"no_captured_announcement_class": true,
	"no_surrendered_announcement_class": true,
	"cage_binds_evidenced": true,
	"siege_header_word_evidenced": true,
	"exit_fate_evidenced": false,
	"loot_fate_evidenced": false,
	"prisoner_retention_evidenced": false,
	"reentry_identity_evidenced": false,
}
# Interim terminal table. Every row prints
# the full tuple: exit trigger, terminal
# fate, cleanup obligations, re-entry and
# identity verdict, observable surface.
# Cleanup order follows 18.12 cited, never
# container iteration order; tombstoned
# references follow 20.21 cited.
const CLEANUP_COMMON := "kill orders and military targets cleared at terminal transition interim, never dangling; squad and leader references released interim; burrow and alert justifications re-evaluated interim; announcement and report references tombstoned per 20.21 cited, never resolving to a live target interim; job claim release order per 18.12 cited, never iteration order interim"
const ROWS := {
	"fled_off_map": ["invader crosses map edge fleeing interim; transition performed by threat engine after 12.24 predicate cited",
		"retained off-map as same entity interim; equipment and loot carried out interim; mount and pet leave with it if able interim",
		"no corpse or cage jobs interim; hauling jobs targeting its dropped items only interim",
		"may re-enter as itself with wounds, equipment and relationships interim under this printed row; ID never reused by another entity per 20.21 cited",
		"unit-list row removed interim per 17.11 cited; no departed announcement, absence printed; equipment not visible, haulable or countable interim per 19.27 cited"],
	"departed_unseen": ["invader leaves unobserved interim; evidence absence printed, no genuine departed surface",
		"retained off-map as same entity interim; equipment and loot carried out interim",
		"no corpse or cage jobs interim",
		"may re-enter as itself interim under this printed row; ID never reused per 20.21 cited",
		"indistinguishable from fled after banner lifts interim, absence printed; never presented as live target interim"],
	"captured_caged": ["invader trapped in cage interim; cage surface genuine binds cited",
		"converted to prisoner record interim; equipment retained on prisoner interim, removed only by player action interim; mount and pet fate ruled separately interim, never silently deleted",
		"cage-hauling job to stockpile interim; no corpse-disposal job interim",
		"escape or release returns same entity interim; recapture reuses same prisoner record interim; ID never reused per 20.21 cited",
		"prisoner and cage listings show it interim; equipment visible in cage interim, countable per 19.27 cited; no captured announcement, absence printed"],
	"killed_on_map": ["invader dies on map interim",
		"converted to corpse with equipment partition interim: worn and wielded items drop beside corpse interim; mount and pet survive as separate entities interim",
		"corpse-disposal and hauling jobs created interim; equipment haulable interim",
		"never re-enters interim; ID tombstoned, never reused while any reference resolves per 20.21 cited",
		"dead/missing fate per 17.11 cited interim; report residue per 13.16 cited; equipment visible, haulable, countable per 19.27 cited interim"],
	"killed_off_map": ["invader dies off-map interim; evidence absence printed",
		"deleted with tombstone interim; equipment removed with entity interim, loot lost interim",
		"no corpse, cage or hauling jobs interim",
		"never re-enters interim; ID tombstoned never reused per 20.21 cited",
		"no observable surface interim, absence printed; never presented as live target interim"],
	"surrendered": ["no-such-exit verdict interim: no surrender announcement or surface evidenced in 0.47.05; absence printed",
		"no terminal fate interim; entity remains under its current state interim until another exit row applies",
		"not applicable interim, no exit occurs",
		"not applicable interim",
		"no observable surface interim, absence printed"],
	"despawned_at_edge": ["no-such-exit verdict interim: no despawn evidenced; edge exit is fled_off_map or departed_unseen interim",
		"no terminal fate interim; never silently deleted at edge interim",
		"not applicable interim, no exit occurs",
		"not applicable interim",
		"no observable surface interim, absence printed"],
}
const HAZARDS := {
	"departed_loot_leaves_economy": "faithful-preserved candidate interim: departed invaders take loot out of the economy; repaired candidate loot dropped at edge VERIFY-flagged",
	"prisoners_retained_indefinitely": "faithful-preserved candidate interim: caged prisoners retained indefinitely until player acts; repaired candidate expiry or release VERIFY-flagged",
	"kill_orders_dangle_on_departed": "repaired interim: kill orders cleared at terminal transition, never dangling; faithful candidate dangling target VERIFY-flagged",
}

static func row(key: String) -> Dictionary:
	if not ROWS.has(key):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	var r: Array = ROWS[key]
	return {"ok": true, "key": key,
		"trigger": r[0], "terminal_fate": r[1],
		"cleanup": CLEANUP_COMMON + "; " + r[2],
		"reentry": r[3], "observable": r[4],
		"label": LABEL, "verify": VERIFY}

static func census() -> Array:
	var out: Array = []
	for key in KEYS:
		out.append(row(key))
	return out

# Terminal transition interim: every
# reference class gets an explicit verdict;
# no list row points at a deleted unit; a
# deleted ID is never reused or resurrected
# onto a new invader's kill order.
static func terminal(key: String,
		refs: Dictionary) -> Dictionary:
	var r := row(key)
	if not r["ok"]:
		return r
	var no_exit := String(r["trigger"]).find(
		"no-such-exit") >= 0
	return {"ok": true, "key": key,
		"exited": not no_exit,
		"kill_order": "none interim" if no_exit else "cleared interim, never dangling",
		"list_row_live": no_exit,
		"id_reused": false,
		"equipment": String(r["terminal_fate"]),
		"refs_seen": refs.keys().size(),
		"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}
