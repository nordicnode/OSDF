class_name MoodProperty
extends RefCounted
## Prompt 12.52 — Mood property:
## gathered-item title, artifact
## ownership and leftover return.
## SOLE OWNER of mood title, custody
## and rights for parents 1-70.
## 12.41 owns demand exactness and
## delivered-material fate, 12.45 mood
## arbitration, 12.48 exit cleanup,
## 20.22 the single ownership template,
## 14.36 transfer commit order. All
## cited, never restated; no per-system
## owner fields.
## Genuine evidence first: announcements
## .txt:98 STRANGE_MOOD A_D:D_D:P:R,
## :99 MADE_ARTIFACT and :100 NAMED_
## ARTIFACT A_D:D_D:BOX:P:R, :104 MOOD_
## BUILDING_CLAIMED and :105 ARTIFACT_
## BEGUN A_D:D_D:P:R, :107 BERSERK_
## CITIZEN A_D:D_D:P:R; no mood-failure,
## leftover, ownership or confiscation
## class in the 339 types. d_init.txt:42
## ARTIFACTS:YES. interface.txt:295
## ITEM_FORBID, :297 ITEM_MELT, :299
## ITEM_DUMP, :301 ITEM_HIDE, :933
## HOTKEY_BUILDING_DISPLAY_FURNITURE,
## :1382 CIV_ARTIFACTS, :1976/:1978
## BUILDJOB_DISPLAY_FURNITURE_SET/
## CANCEL, :2096 TRADE_SEIZE, :2295
## DESIGNATE_CLAIM, :2297 DESIGNATE_
## UNCLAIM. No gathered-item title,
## leftover return, artifact owner or
## sell/wear/display/destroy right
## evidenced; absence prints as absence.
## PARTIAL under
## VERIFY-33.2-mood-property-title.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-33.2-mood-property-title"
const GENUINE := {
	"strange_mood_pause_recenter": true,
	"made_named_artifact_box": true,
	"mood_building_claimed_pause_recenter": true,
	"artifact_begun_pause_recenter": true,
	"berserk_citizen_pause_recenter": true,
	"artifacts_toggle_yes": true,
	"item_forbid_melt_dump_hide_binds": true,
	"display_furniture_binds": true,
	"civ_artifacts_bind": true,
	"trade_seize_bind": true,
	"designate_claim_unclaim_binds": true,
	"mood_failure_announcement_class_evidenced": false,
	"leftover_return_surface_evidenced": false,
	"artifact_owner_surface_evidenced": false,
	"artifact_sell_wear_display_destroy_right_evidenced": false,
	"title_custody_dispute_surface_evidenced": false,
	"title_behaviour_evidenced": false,
}
const CLASSES := ["communal_input",
	"personal_input", "foreign_input",
	"forbidden_input", "artifact_input",
	"gathered_leftover",
	"resulting_artifact"]
const EVENTS := ["gathered_to_workshop",
	"consumed_in_artifact",
	"leftover_returned",
	"artifact_created",
	"artifact_disposition"]
# Owner before, by class. No class
# inherits another class's owner.
# Classes with no genuine evidence
# print absence in the row itself.
const OWNER_BEFORE := {
	"communal_input": "fortress pool interim",
	"personal_input": "named personal owner dwarf interim; no genuine personal-input surface evidenced, absence printed",
	"foreign_input": "named foreign owner interim; no genuine foreign-input surface evidenced, absence printed",
	"forbidden_input": "prior owner unchanged interim, forbidden state is not title; no genuine forbidden-input mood surface evidenced, absence printed",
	"artifact_input": "artifact owner per its own row interim; no genuine artifact-input mood surface evidenced, absence printed",
	"gathered_leftover": "prior owner of the gathered item interim, communal pool unless marked personal or foreign; no genuine leftover surface evidenced, absence printed",
	"resulting_artifact": "none before creation interim; no genuine artifact-owner surface evidenced, absence printed",
}
# Refused crossings print as refused,
# never omitted: 12.41 cited refuses
# forbidden, owned, worn and artifact
# inputs, restated none of it.
const REFUSED := {
	"personal_input_gathered_to_workshop": true,
	"personal_input_consumed_in_artifact": true,
	"foreign_input_gathered_to_workshop": true,
	"foreign_input_consumed_in_artifact": true,
	"forbidden_input_gathered_to_workshop": true,
	"forbidden_input_consumed_in_artifact": true,
	"artifact_input_gathered_to_workshop": true,
	"artifact_input_consumed_in_artifact": true,
}
# Impossible crossings print as
# impossible, never omitted.
const IMPOSSIBLE := {
	"communal_input_artifact_created": true,
	"communal_input_artifact_disposition": true,
	"personal_input_artifact_created": true,
	"personal_input_artifact_disposition": true,
	"foreign_input_artifact_created": true,
	"foreign_input_artifact_disposition": true,
	"forbidden_input_artifact_created": true,
	"forbidden_input_artifact_disposition": true,
	"artifact_input_artifact_created": true,
	"artifact_input_artifact_disposition": true,
	"gathered_leftover_gathered_to_workshop": true,
	"gathered_leftover_consumed_in_artifact": true,
	"gathered_leftover_artifact_created": true,
	"gathered_leftover_artifact_disposition": true,
	"resulting_artifact_gathered_to_workshop": true,
	"resulting_artifact_consumed_in_artifact": true,
	"resulting_artifact_leftover_returned": true,
}
const RIGHTS_HELD := "fortress actor interim: wear refused while gathered, haul granted only to the claimed workshop, display refused, forbid granted, sell refused, destroy refused, retain refused while the mood holds it. Mood dwarf interim: wear refused, haul granted to the claimed workshop only, display refused, forbid refused, sell refused, destroy refused, retain refused beyond the mood. Prior owner interim: wear refused while gathered, haul refused while gathered, display refused, forbid granted, sell refused, destroy refused, retain granted as title, never as custody"
const RIGHTS_RETURNED := "fortress actor interim: wear granted only as ordinary communal use, haul granted, display refused for a leftover, forbid granted, sell refused for a marked leftover, destroy refused, retain granted for communal leftovers only. Mood dwarf interim: wear refused, haul refused after return, display refused, forbid refused, sell refused, destroy refused, retain refused, leftovers never retained by the mood dwarf interim. Prior owner interim: wear granted, haul granted, display granted, forbid granted, sell granted for personal or foreign leftovers, destroy granted, retain granted"
const RIGHTS_ARTIFACT := "fortress actor interim: wear unpinned, neither granted nor refused interim; haul granted; display unpinned, neither granted nor refused interim, display-furniture binds are the genuine surface; forbid granted; sell unpinned, neither granted nor refused interim; destroy unpinned, neither granted nor refused interim; retain granted interim. Creator dwarf interim: wear unpinned, neither granted nor refused interim; haul granted; display unpinned, neither granted nor refused interim; forbid refused; sell unpinned, neither granted nor refused interim; destroy unpinned, neither granted nor refused interim; retain refused, creation alone mints no personal title interim"
const OBS_HELD := "genuine surface only interim: mood and building-claimed announcements, workshop presentation cited from its owner; owner, possessor, custodian, claimant and dispute state have no genuine surface, absence printed; contested, personal or foreign property never presented as unqualified fortress property interim"
const OBS_RETURNED := "genuine surface only interim: claim/unclaim, forbid, melt, dump and hide offered per state; stocks inclusion only once returned and hauled interim; owner, possessor, custodian, claimant and dispute state have no genuine surface, absence printed"
const OBS_ARTIFACT := "genuine surface only interim: made/named artifact BOX announcement, civ artifacts list bind, display-furniture set/cancel binds; artifact owner, possessor, custodian, claimant and dispute state have no genuine surface, absence printed"
# Event verdicts interim. Tuple: owner
# after, possessor, custodian, claimants,
# rights bundle, transfer trigger and
# moment, dispute state and resolution,
# observable surface. Custody or claim
# alone never changes title interim;
# possession by hauler, container,
# workshop or list row is never ownership.
const EVENT_ROWS := {
	"gathered_to_workshop": ["unchanged interim, gathering moves custody to the claimed workshop, never title",
		"mood dwarf or hauler interim",
		"claimed workshop interim",
		"prior owner, mood dwarf as custodian interim",
		RIGHTS_HELD,
		"no transfer at gathering interim; personal, foreign, forbidden and artifact inputs refused before gathering per 12.41 cited; commit order per 14.36 cited if a printed transfer ever fires",
		"contested only if a marked personal or foreign input is gathered interim; resolution by return to the prior owner interim, never container iteration order",
		OBS_HELD],
	"consumed_in_artifact": ["extinguished interim, communal input ceases as a separate asset on consumption, title never passes to the mood dwarf",
		"none, consumed interim",
		"none interim",
		"fortress pool interim",
		RIGHTS_HELD,
		"consumption at artifact creation interim, host transition cited from 12.41 and 12.48, restated none of it; commit order per 14.36 cited",
		"no dispute for communal inputs interim; a marked personal or foreign input reaching consumption is the hazard row, resolution by refusal before gathering interim",
		OBS_HELD],
	"leftover_returned": ["prior owner interim, leftovers return to the prior owner, communal pool or marked personal or foreign owner, never to the mood dwarf",
		"none, leftover in place unclaimed interim per 12.48 cited",
		"none after return interim",
		"prior owner interim",
		RIGHTS_RETURNED,
		"no title transfer interim, custody released at mood exit on success, failure or interruption alike interim; commit order per 14.36 cited",
		"contested only where the prior owner is marked personal or foreign interim; resolution by return to that owner interim, never iteration order",
		OBS_RETURNED],
	"artifact_created": ["fortress pool interim, creator is claimant only, creation mints no personal title interim",
		"creator dwarf interim",
		"claimed workshop interim",
		"fortress pool, creator dwarf interim",
		RIGHTS_ARTIFACT,
		"new title minted at artifact creation interim, host transition cited from 12.48, restated none of it; commit order per 14.36 cited",
		"contested only if creator claim is asserted interim; resolution by the printed owner row interim, never iteration order",
		OBS_ARTIFACT],
	"artifact_disposition": ["unchanged interim, wear, display, trade, forbid or destroy attempts move no title until a printed transfer row fires",
		"holder, wearer or display furniture interim",
		"fortress interim",
		"fortress pool, creator dwarf interim",
		RIGHTS_ARTIFACT,
		"no transfer interim; sell, wear, display and destroy rights unpinned, neither granted nor refused until staged genuine evidence exists interim; commit order per 14.36 cited",
		"contested only on an asserted creator or foreign claim interim; resolution by the printed owner row interim, never iteration order",
		OBS_ARTIFACT],
}
const HAZARDS := {
	"mood_silently_consuming_personal_foreign_inputs": "repaired interim: personal and foreign inputs are refused before gathering and never consumed; faithful candidate silent consumption VERIFY-flagged",
	"leftovers_retained_by_mood_dwarf": "repaired interim: leftovers return to the prior owner on success, failure or interruption; the mood dwarf retains nothing; faithful candidate retained leftovers VERIFY-flagged",
	"freely_saleable_artifact_no_ownership_row": "repaired interim: the artifact carries a printed ownership row and sell, wear, display and destroy rights stay unpinned, neither granted nor refused; faithful candidate freely saleable artifact VERIFY-flagged",
}

static func row(asset_class: String,
		event: String) -> Dictionary:
	var key := asset_class + "_" + event
	if not CLASSES.has(asset_class) \
			or not EVENTS.has(event):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	var r: Array = EVENT_ROWS[event]
	var impossible := IMPOSSIBLE.has(key)
	var refused := REFUSED.has(key)
	var owner_after: String = r[0]
	var possessor: String = r[1]
	var custodian: String = r[2]
	var claimants: String = r[3]
	var rights: String = r[4]
	var trigger: String = r[5]
	var dispute: String = r[6]
	var observable: String = r[7]
	if impossible:
		owner_after = "impossible interim: " \
			+ asset_class + " cannot cross " \
			+ event + ", absence printed, row not omitted"
		possessor = "impossible interim"
		custodian = "impossible interim"
		claimants = "impossible interim"
		rights = "impossible interim: wear, haul, display, forbid, sell, destroy and retain all refused for every actor interim"
		trigger = "no transfer, crossing impossible interim"
		dispute = "no dispute, crossing impossible interim"
		observable = "absence printed interim"
	elif refused:
		owner_after = "unchanged interim, " \
			+ asset_class + " refused before gathering per 12.41 cited, title never moves"
		possessor = "prior owner or none interim, never the mood dwarf"
		custodian = "none interim, refused input never enters workshop custody"
		claimants = "prior owner interim"
		rights = RIGHTS_RETURNED
		trigger = "no transfer, gathering refused interim; commit order per 14.36 cited"
		dispute = "no dispute interim, refusal precedes any claim; resolution is return to the prior owner interim"
		observable = OBS_RETURNED
	return {"ok": true, "key": key,
		"asset_class": asset_class,
		"event": event,
		"impossible": impossible,
		"refused": refused,
		"owner_before": OWNER_BEFORE[asset_class],
		"owner_after": owner_after,
		"possessor": possessor,
		"custodian": custodian,
		"claimants": claimants,
		"rights_bundle": rights,
		"transfer_trigger": trigger,
		"dispute_state": dispute,
		"observable": observable,
		"template": "20.22 cited, never redefined interim",
		"label": LABEL, "verify": VERIFY}

static func census() -> Dictionary:
	return {"rows": CLASSES.size() * EVENTS.size(),
		"impossible": IMPOSSIBLE.size(),
		"refused": REFUSED.size(),
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

# Resolution interim: custody and claim
# never move title, personal and foreign
# inputs never consumed, leftovers return
# to the prior owner, artifact rights
# sell/wear/display/destroy unpinned.
static func resolve(asset_class: String,
		event: String) -> Dictionary:
	var r := row(asset_class, event)
	if not r["ok"]:
		return r
	return {"ok": true, "key": r["key"],
		"impossible": r["impossible"],
		"refused": r["refused"],
		"title_moved": event == "artifact_created" \
			and not r["impossible"],
		"custody_is_title": false,
		"claim_is_title": false,
		"personal_foreign_consumed": false,
		"leftover_retained_by_mood_dwarf": false,
		"artifact_saleable_without_row": false,
		"artifact_rights_unpinned": true,
		"two_owners_after_commit": false,
		"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}
