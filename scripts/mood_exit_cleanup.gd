class_name MoodExitCleanup
extends RefCounted
## Prompt 12.48 — Mood exit cleanup: claim
## release, gathered-item fate and terminal
## dwarf state. SOLE OWNER of mood exit
## cleanup for parents 1-70. 12.26 owns
## demand surface, failure clock and outcome
## rows; 12.41 delivered-material fate;
## 12.45 preemption; 18.12 job claim-release
## order; 20.21 tombstones; 12.49 and 17.11
## death references. All cited, never
## restated.
## Genuine evidence first: announcements.txt
## :98 STRANGE_MOOD A_D:D_D:P:R, :99
## MADE_ARTIFACT and :100 NAMED_ARTIFACT
## A_D:D_D:BOX:P:R, :104
## MOOD_BUILDING_CLAIMED and :105
## ARTIFACT_BEGUN A_D:D_D:P:R, :107
## BERSERK_CITIZEN A_D:D_D:P:R, :261
## CITIZEN_SNATCHED A_D:D_D, :320
## BUILDING_DESTROYED_OR_TOPPLED A_D:D_D;
## no mood-failure, stark-raving or
## melancholy token in the 339 types;
## creature_standard.txt:16 STRANGE_MOODS.
## Claim release, gathered-item fate,
## terminal state and expiry unevidenced;
## absence prints as absence.
## PARTIAL under VERIFY-32.2-mood-exit.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-32.2-mood-exit"
const KEYS := ["success", "failure_berserk",
	"failure_stark_raving", "failure_melancholy",
	"death_mid_mood", "workshop_destroyed",
	"snatched"]
const GENUINE := {
	"strange_mood_pause_recenter": true,
	"made_artifact_box": true,
	"named_artifact_box": true,
	"mood_building_claimed_pause_recenter": true,
	"artifact_begun_pause_recenter": true,
	"berserk_citizen_pause_recenter": true,
	"citizen_snatched_display": true,
	"building_destroyed_display": true,
	"no_mood_failure_token": true,
	"claim_release_evidenced": false,
	"gathered_item_fate_evidenced": false,
	"terminal_state_evidenced": false,
	"terminal_expiry_evidenced": false,
	"snatch_reaches_moody_evidenced": false,
}
# Interim exit table. Every row prints the
# full tuple: exit trigger, terminal dwarf
# state with expiry or permanence verdict,
# claim and gathered-item cleanup, prior-
# reference fate, observable surface.
# Transition order interim: terminal state
# entered first, then claim released, then
# item cleanup, then dwarf returned or not;
# release order follows 18.12 cited, never
# workshop or item iteration order.
const CLEANUP_COMMON := "workshop claim released by mood engine at exit transition interim, shop reusable immediately after release interim, never locked by finished mood interim; gathered claimed-at-source unclaimed in place interim; gathered being-hauled hauling job cancelled and item dropped unclaimed interim; gathered inside-shop left in place unclaimed unforbidden interim consistent with 12.41 cited; consumed stays consumed interim, never duplicated; queued job displaced by claim re-queued interim; release order per 18.12 cited, never iteration order interim"
const PRIOR_COMMON := "pre-mood current job discarded and re-queued to pool interim, never resumed by this dwarf interim per 12.45 cited; labour settings unchanged interim; squad assignment retained, deferred orders resume interim; burrow and alert membership retained interim; relationships unchanged interim; no ownership of gathered items interim; mood record tombstoned per 20.21 cited, ID never reused or resurrected by later mood interim"
const ROWS := {
	"success": ["artifact completed interim; MADE_ARTIFACT/NAMED_ARTIFACT genuine BOX cited",
		"returned to job pool interim; mood state expires at exit interim, no residual terminal state interim",
		"delivered material consumed into artifact interim per 12.41 cited; artifact unclaimed in shop interim",
		PRIOR_COMMON,
		"MADE_ARTIFACT/NAMED_ARTIFACT BOX genuine; workshop free interim; no claimed or forbidden marker survives on consumed items interim"],
	"failure_berserk": ["failure clock expires interim, outcome class per 12.26 cited; BERSERK_CITIZEN genuine cited",
		"berserk hostile interim; permanent interim, further exit only death interim, never expires back to pool interim",
		"nothing consumed interim; gathered items unclaimed per common cleanup interim",
		"squad orders and burrow/alert justifications void interim; labour and relationships retained as record interim; mood record tombstoned per 20.21 cited, ID never reused interim",
		"BERSERK_CITIZEN pause+recenter genuine; workshop free interim; dwarf never presented as available worker interim"],
	"failure_stark_raving": ["failure clock expires interim, outcome class per 12.26 cited; no genuine token, absence printed",
		"stark raving wandering interim; permanent interim, further exit only death interim, never expires back to pool interim",
		"nothing consumed interim; gathered items unclaimed per common cleanup interim",
		"squad orders and burrow/alert justifications void interim; labour and relationships retained as record interim; mood record tombstoned per 20.21 cited, ID never reused interim",
		"no mood-failure announcement, absence printed; workshop free interim; dwarf never presented as available worker interim"],
	"failure_melancholy": ["failure clock expires interim, outcome class per 12.26 cited; no genuine token, absence printed",
		"melancholy withdrawn interim; permanent interim, further exit only death interim, never expires back to pool interim",
		"nothing consumed interim; gathered items unclaimed per common cleanup interim",
		"squad orders and burrow/alert justifications void interim; labour and relationships retained as record interim; mood record tombstoned per 20.21 cited, ID never reused interim",
		"no mood-failure announcement, absence printed; workshop free interim; dwarf never presented as available worker interim"],
	"death_mid_mood": ["dwarf dies while moody interim; death references per 12.49 and 17.11 cited",
		"dead interim; permanent interim, ghost fate per 12.27 cited, never returned to pool interim",
		"nothing consumed interim; gathered items unclaimed per common cleanup interim; corpse and gear per 12.49 cited",
		"all live references released interim; corpse, ghost and list references exactly per 12.49 and 17.11 cited; mood record tombstoned per 20.21 cited, ID never reused interim",
		"death surface per 12.49 cited; workshop free interim; gathering job never presented as live interim"],
	"workshop_destroyed": ["claimed workshop destroyed or toppled interim; BUILDING_DESTROYED_OR_TOPPLED genuine cited",
		"mood fails interim, terminal outcome class per 12.26 cited; permanence follows that failure row interim, never silently returned to pool interim",
		"claim void with building interim, no shop to reuse interim; gathered inside-shop items dropped unclaimed at site interim, never destroyed with building interim; nothing consumed interim",
		PRIOR_COMMON,
		"BUILDING_DESTROYED_OR_TOPPLED display genuine; no mood-failure token, absence printed; items unclaimed at site interim"],
	"snatched": ["no-such-exit verdict interim: CITIZEN_SNATCHED genuine token exists but no staged evidence it can reach a moody dwarf; absence printed",
		"no terminal fate interim; dwarf remains moody interim until another exit row applies",
		"not applicable interim, no exit occurs; claim and gathered items unchanged interim",
		"not applicable interim; mood record live interim",
		"no observable surface interim, absence printed"],
}
const ITEM_STATES := {
	"claimed_at_source": "unclaimed in place interim",
	"being_hauled": "hauling job cancelled, dropped unclaimed interim",
	"inside_shop": "left in place unclaimed unforbidden interim per 12.41 cited",
	"consumed": "stays consumed interim, never duplicated",
}
const HAZARDS := {
	"failed_mood_locks_workshop": "repaired interim: claim released at every exit, shop reusable immediately; faithful candidate workshop locked forever VERIFY-flagged",
	"gathered_items_vanish": "repaired interim: gathered items unclaimed in place per item state, never vanish or duplicate; faithful candidate vanishing VERIFY-flagged",
	"terminal_state_never_expires": "faithful-preserved candidate interim: failure terminal states permanent until death; repaired candidate expiry and return to pool VERIFY-flagged",
}

static func row(key: String) -> Dictionary:
	if not ROWS.has(key):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	var r: Array = ROWS[key]
	return {"ok": true, "key": key,
		"trigger": r[0], "terminal_state": r[1],
		"cleanup": CLEANUP_COMMON + "; " + r[2],
		"prior_refs": r[3], "observable": r[4],
		"label": LABEL, "verify": VERIFY}

static func census() -> Array:
	var out: Array = []
	for key in KEYS:
		out.append(row(key))
	return out

static func item_fate(state: String) -> Dictionary:
	if not ITEM_STATES.has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "state": state,
		"fate": ITEM_STATES[state],
		"label": LABEL, "verify": VERIFY}

# Exit transition interim: terminal state
# first, claim release second, item cleanup
# third; a finished mood never leaves a
# claimed workshop, claimed item or live
# gathering job behind.
static func exit_cleanup(key: String,
		items: Dictionary) -> Dictionary:
	var r := row(key)
	if not r["ok"]:
		return r
	var no_exit := String(r["trigger"]).find(
		"no-such-exit") >= 0
	var fates := {}
	for state in items.keys():
		var f := item_fate(String(state))
		if not f["ok"]:
			return f
		fates[state] = f["fate"]
	return {"ok": true, "key": key,
		"exited": not no_exit,
		"order": "terminal, claim release, item cleanup interim",
		"workshop_claimed": no_exit,
		"shop_reusable": not no_exit and key != "workshop_destroyed",
		"item_fates": fates,
		"mood_record_reused": false,
		"returned_to_pool": key == "success",
		"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}
