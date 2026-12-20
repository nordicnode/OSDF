class_name DeathEstate
extends RefCounted
## Prompt 12.53 — Death and possessions:
## inheritance, burial goods, reversion
## and contested claims. SOLE OWNER of
## death title, custody and rights for
## parents 1-70. 12.27 ghost contract,
## 12.49 ghost state, 17.11 dead rows,
## 20.22 single ownership template,
## 14.36 transfer commit order. All
## cited, never restated; no per-system
## owner fields.
## Genuine evidence first: announcements
## .txt:119 CITIZEN_DEATH A_D:D_D:UCR_A,
## :120 PET_DEATH A_D:D_D:UCR_A, :148
## GHOST_ATTACK A_D:D_D:UCR_A, :160
## CITIZEN_MISSING A_D:D_D:UCR_A, :161
## PET_MISSING A_D:D_D:UCR_A, :293
## BUILDING_TOPPLED_BY_GHOST A_D:D_D;
## no inheritance, estate, burial-goods
## or laid-to-rest class in 339 types.
## interface.txt:295 ITEM_FORBID, :1518
## ORDERS_AUTOFORBID, :1522/:1524
## ORDERS_FORBID_YOUR_CORPSE/ITEMS,
## :1526/:1528 ORDERS_FORBID_OTHER_
## CORPSE/ITEMS, :831 HOTKEY_CRAFTS_
## SLAB, :923 HOTKEY_BUILDING_SLAB,
## :1716 HOTKEY_MASON_SLAB, :1822
## BUILDJOB_COFFIN_ASSIGN, :1824
## COFFIN_FREE, :1828 COFFIN_BURIAL,
## :1830 COFFIN_CIV, :1832 COFFIN_PET,
## :2295 DESIGNATE_CLAIM, :2297
## DESIGNATE_UNCLAIM, :2349 DESIGNATE_
## ENGRAVE. entity_default SUCCESSION
## BY_HEIR/BY_POSITION is entity-
## position succession only; no heir,
## spouse or family succession to
## possessions evidenced. Absence
## prints as absence.
## PARTIAL under
## VERIFY-33.3-death-estate-succession.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-33.3-death-estate-succession"
const GENUINE := {
	"citizen_death_announcement": true,
	"pet_death_announcement": true,
	"ghost_attack_announcement": true,
	"citizen_missing_announcement": true,
	"pet_missing_announcement": true,
	"ghost_topple_announcement": true,
	"forbid_your_other_corpse_items_orders": true,
	"autoforbid_order": true,
	"slab_binds": true,
	"coffin_assign_free_burial_civ_pet_binds": true,
	"designate_claim_unclaim_binds": true,
	"engrave_bind": true,
	"position_succession_by_heir_position": true,
	"possession_inheritance_surface_evidenced": false,
	"burial_goods_class_evidenced": false,
	"room_contents_estate_class_evidenced": false,
	"stored_personal_goods_estate_class_evidenced": false,
	"laid_to_rest_announcement_evidenced": false,
	"title_custody_dispute_surface_evidenced": false,
	"title_behaviour_evidenced": false,
}
const CLASSES := ["worn_items",
	"carried_items",
	"assigned_equipment", "pets",
	"burial_goods", "room_contents",
	"stored_personal_goods"]
const EVENTS := ["death_corpse_present",
	"missing_presumed_dead", "burial",
	"memorialisation", "ghost_laying"]
const OWNER_BEFORE := {
	"worn_items": "the living dwarf interim, worn items marked to that dwarf; no genuine worn-item title surface evidenced, absence printed",
	"carried_items": "the living dwarf interim, carried items marked to that dwarf; no genuine carried-item title surface evidenced, absence printed",
	"assigned_equipment": "fortress pool interim, assigned to the living dwarf for use, assignment is not title interim; no genuine assigned-equipment title surface evidenced, absence printed",
	"pets": "the living dwarf interim as named pet owner, pet is a living unit never an item interim; no genuine pet-title surface evidenced, absence printed",
	"burial_goods": "absent interim: burial goods as an estate class unsupported in genuine evidence, absence printed, no successor row",
	"room_contents": "absent interim: room contents as an estate class unsupported in genuine evidence, absence printed, no successor row",
	"stored_personal_goods": "absent interim: stored personal goods as an estate class unsupported in genuine evidence, absence printed, no successor row",
}
const IMPOSSIBLE := {
	"burial_goods_death_corpse_present": true,
	"burial_goods_missing_presumed_dead": true,
	"burial_goods_burial": true,
	"burial_goods_memorialisation": true,
	"burial_goods_ghost_laying": true,
	"room_contents_death_corpse_present": true,
	"room_contents_missing_presumed_dead": true,
	"room_contents_burial": true,
	"room_contents_memorialisation": true,
	"room_contents_ghost_laying": true,
	"stored_personal_goods_death_corpse_present": true,
	"stored_personal_goods_missing_presumed_dead": true,
	"stored_personal_goods_burial": true,
	"stored_personal_goods_memorialisation": true,
	"stored_personal_goods_ghost_laying": true,
}
const RIGHTS_ESTATE := "fortress actor interim: eat refused, wear refused while estate unresolved, haul granted only where claim/forbid orders permit, forbid granted, sell refused, destroy refused, bury granted for the corpse never for goods. Spouse, heir and family interim: eat refused, wear refused, haul refused, forbid refused, sell refused, destroy refused, bury refused, no succession right interim. Hauler interim: eat refused, wear refused, haul granted only under a printed job, forbid refused, sell refused, destroy refused, bury refused"
const RIGHTS_PET := "fortress actor interim: eat refused, wear refused, haul refused for a living pet, forbid refused, sell refused, destroy refused, bury refused while living. Spouse, heir and family interim: eat refused, wear refused, haul refused, forbid refused, sell refused, destroy refused, bury refused, pet does not pass by succession interim. Pet interim: no rights bundle over itself, living unit interim"
const RIGHTS_ABSENT := "impossible interim: eat, wear, haul, forbid, sell, destroy and bury all refused for every actor interim, class absent"
const OBS_ESTATE := "genuine surface only interim: citizen death or missing announcement, claim/unclaim and forbid orders distinguishing your/other dead and death items, stocks inclusion only once claimed and hauled interim; owner, possessor, custodian, claimant and dispute state have no genuine surface, absence printed; estate property never presented as unqualified fortress property interim"
const OBS_PET := "genuine surface only interim: pet death or missing announcement where the pet itself dies or goes missing, coffin pet bind; pet owner, custodian, claimant and dispute state have no genuine surface, absence printed"
const OBS_ABSENT := "absence printed interim, no genuine surface"
const EVENT_ROWS := {
	"death_corpse_present": ["no successor interim: successor absent, title unassigned and contested, never spouse, heir or family, never instant communal confiscation interim",
		"the corpse interim, items in place where death occurred",
		"none interim, claim/forbid orders applied at time of death interim",
		"fortress pool as claimant only interim, spouse heir and family named with no succession right interim",
		RIGHTS_ESTATE,
		"no title transfer at death interim; claim/forbid state set at time of death per genuine orders interim; commit order per 14.36 cited if a printed transfer ever fires",
		"contested interim until a printed resolution row fires; resolution by claim under the orders interim, never container iteration order, estate never frozen forever interim",
		OBS_ESTATE],
	"missing_presumed_dead": ["unchanged interim: missing is not death, successor absent, title does not move on presumption interim",
		"the missing dwarf or none interim, items wherever they lie",
		"none interim",
		"the missing dwarf interim, fortress pool claimant only interim",
		RIGHTS_ESTATE,
		"no transfer on missing or presumed-dead interim; citizen missing announcement is the genuine surface; commit order per 14.36 cited",
		"contested only if death is later confirmed interim; resolution by the death row interim, never iteration order",
		OBS_ESTATE],
	"burial": ["unchanged interim: burial moves the corpse, never title to possessions, successor absent interim",
		"corpse in coffin interim, possessions in place interim",
		"coffin custodian for the corpse only interim, never for goods",
		"fortress pool as claimant only interim",
		RIGHTS_ESTATE,
		"no transfer at burial interim; coffin assign and burial binds are the genuine surface; commit order per 14.36 cited",
		"contested estate unchanged by burial interim; resolution by claim under the orders interim, never iteration order",
		OBS_ESTATE],
	"memorialisation": ["unchanged interim: an engraved placed slab memorialises the dead, never transfers possessions, successor absent interim",
		"possessions in place interim",
		"slab custodian for the memorial only interim, never for goods",
		"fortress pool as claimant only interim",
		RIGHTS_ESTATE,
		"no transfer at memorialisation interim; slab and engrave binds are the genuine surface; commit order per 14.36 cited",
		"contested estate unchanged by memorialisation interim; resolution by claim under the orders interim, never iteration order",
		OBS_ESTATE],
	"ghost_laying": ["unchanged interim: laying the ghost to rest, host transition cited from 12.27 and 12.49, moves no title, successor absent interim",
		"possessions in place interim",
		"none interim",
		"fortress pool as claimant only interim",
		RIGHTS_ESTATE,
		"no transfer at ghost-laying interim, restated none of the host transition; commit order per 14.36 cited",
		"contested estate unchanged by ghost-laying interim; resolution by claim under the orders interim, never iteration order",
		OBS_ESTATE],
}
const HAZARDS := {
	"instant_communal_confiscation_at_death": "repaired interim: death sets claim/forbid state only, title is unassigned and contested with successor absent, never instant communal confiscation; faithful candidate instant confiscation VERIFY-flagged",
	"estate_frozen_forever": "repaired interim: contested estate resolves by claim under the orders, never frozen forever and never by container iteration order; faithful candidate frozen estate VERIFY-flagged",
	"corpse_looting_as_lawful_hauling": "repaired interim: hauling death items is lawful only where claim/forbid orders permit, corpse-looting is not a lawful category interim; faithful candidate lawful corpse-looting VERIFY-flagged",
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
	var owner_after: String = r[0]
	var possessor: String = r[1]
	var custodian: String = r[2]
	var claimants: String = r[3]
	var rights: String = r[4]
	var trigger: String = r[5]
	var dispute: String = r[6]
	var observable: String = r[7]
	if asset_class == "pets" and not impossible:
		owner_after = "no successor interim: the pet stays a living unit, ownership does not pass to spouse, heir or family interim"
		possessor = "the pet itself interim, living unit"
		custodian = "none interim, a pet is never in item custody"
		claimants = "fortress pool as claimant only interim"
		rights = RIGHTS_PET
		observable = OBS_PET
	if asset_class == "assigned_equipment" \
			and not impossible:
		owner_after = "fortress pool interim, assignment lapses at the event, equipment reverts to the pool for reissue, successor absent interim"
	if impossible:
		owner_after = "impossible interim: " \
			+ asset_class + " is an absent estate class, absence printed, row not omitted, no successor"
		possessor = "impossible interim"
		custodian = "impossible interim"
		claimants = "impossible interim"
		rights = RIGHTS_ABSENT
		trigger = "no transfer, class absent interim"
		dispute = "no dispute, class absent interim"
		observable = OBS_ABSENT
	return {"ok": true, "key": key,
		"asset_class": asset_class,
		"event": event,
		"impossible": impossible,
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
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

static func resolve(asset_class: String,
		event: String) -> Dictionary:
	var r := row(asset_class, event)
	if not r["ok"]:
		return r
	return {"ok": true, "key": r["key"],
		"impossible": r["impossible"],
		"successor_present": false,
		"custody_is_title": false,
		"claim_is_title": false,
		"instant_communal_confiscation": false,
		"estate_frozen_forever": false,
		"corpse_looting_lawful": false,
		"two_owners_after_commit": false,
		"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}
