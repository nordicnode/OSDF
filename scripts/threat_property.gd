class_name ThreatProperty
extends RefCounted
## Prompt 12.51 — Threat property: loot,
## prisoner custody and confiscation
## triggers. SOLE OWNER of threat title,
## custody and rights for parents 1-70.
## 12.24 owns threat lifecycle and the
## siege-active predicate, 12.47 threat
## terminal entity fate, 20.22 the single
## ownership template, 14.36 transfer
## commit order. All cited, never
## restated; no per-system owner fields.
## Genuine evidence first: announcements
## .txt:64-78 AMBUSH_* A_D:D_D:P:R, :66
## AMBUSH_HERO also BOX, :106 MEGABEAST_
## ARRIVAL BOX:P:R, :154 CREATURE_STEALS_
## OBJECT A_D:D_D, :159 UNDEAD_ATTACK
## BOX:P:R; no siege, surrender, capture,
## prisoner, loot or confiscation class in
## the 339 types. interface.txt:295 ITEM_
## FORBID, :297 ITEM_MELT, :299 ITEM_DUMP,
## :301 ITEM_HIDE, :1518 ORDERS_AUTOFORBID,
## :1522/:1524 ORDERS_FORBID_YOUR_CORPSE/
## ITEMS, :1526/:1528 ORDERS_FORBID_OTHER_
## CORPSE/ITEMS, :1790 BUILDJOB_CAGE_
## JUSTICE, :1792 CAGE_FREE, :1796 CAGE_
## ASSIGN_OCC, :1800 CAGE_ASSIGN, :1802
## CHAIN_ASSIGN_OCC, :1804 CHAIN_JUSTICE,
## :1806 CHAIN_ASSIGN, :1808 CHAIN_FREE,
## :2096 TRADE_SEIZE, :2295 DESIGNATE_
## CLAIM, :2297 DESIGNATE_UNCLAIM, :2299
## DESIGNATE_MELT, :2303 DESIGNATE_DUMP,
## :2307 DESIGNATE_HIDE. No ownership,
## title, custody or dispute surface
## evidenced; absence prints as absence.
## PARTIAL under
## VERIFY-33.1-threat-property-title.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-33.1-threat-property-title"
const GENUINE := {
	"ambush_family_pause_recenter": true,
	"ambush_hero_box": true,
	"megabeast_arrival_box": true,
	"creature_steals_object_display": true,
	"undead_attack_box": true,
	"item_forbid_melt_dump_hide_binds": true,
	"orders_forbid_your_other_corpse_items": true,
	"cage_chain_assign_free_justice_binds": true,
	"trade_seize_bind": true,
	"designate_claim_unclaim_binds": true,
	"siege_announcement_class_evidenced": false,
	"surrender_surface_evidenced": false,
	"capture_prisoner_surface_evidenced": false,
	"confiscation_surface_evidenced": false,
	"title_custody_dispute_surface_evidenced": false,
	"title_behaviour_evidenced": false,
}
const CLASSES := ["worn_equipment",
	"wielded_weapons", "carried_loot",
	"mounts_pets", "caged_chained_occupant",
	"corpse_effects"]
const EVENTS := ["drop_in_combat",
	"death_on_map", "capture", "surrender",
	"flight", "departure_off_map", "release"]
# Owner before, by class. No class
# inherits another class's owner.
const OWNER_BEFORE := {
	"worn_equipment": "invader individual wearing it interim",
	"wielded_weapons": "invader individual wielding it interim",
	"carried_loot": "original owner, fortress or third party, interim; invader is possessor only, never owner by carrying interim",
	"mounts_pets": "invader individual or invader civilisation interim, per animal interim",
	"caged_chained_occupant": "none: no title or rights bundle over the person evidenced, absence printed interim; ruled only through genuine cage/chain assign/free/justice binds",
	"corpse_effects": "deceased invader, estate contested interim",
}
# Impossible crossings print as
# impossible, never omitted.
const IMPOSSIBLE := {
	"worn_equipment_surrender": true,
	"wielded_weapons_surrender": true,
	"carried_loot_surrender": true,
	"mounts_pets_drop_in_combat": true,
	"mounts_pets_surrender": true,
	"caged_chained_occupant_drop_in_combat": true,
	"caged_chained_occupant_surrender": true,
	"corpse_effects_drop_in_combat": true,
	"corpse_effects_capture": true,
	"corpse_effects_surrender": true,
	"corpse_effects_flight": true,
	"corpse_effects_departure_off_map": true,
	"corpse_effects_release": true,
}
const RIGHTS_GROUND := "fortress actor interim: haul granted only after a claim action on the genuine claim surface, refused while forbidden; forbid granted; equip refused until claimed and hauled; melt refused until claimed, then granted on the genuine melt surface; sell refused until claimed and brought to trade, trade-seize is the genuine surface; destroy refused; release not applicable, refused. Invader actor interim: haul granted on recovery, forbid refused, equip granted on recovery, melt refused, sell refused, destroy refused, release refused"
const RIGHTS_CUSTODY := "fortress actor interim: haul granted only as cage or chain movement, never as stripping; forbid granted on the cage or chain; equip refused; melt refused; sell refused; destroy refused; release granted only through the genuine cage/chain free binds. Invader actor interim: haul refused, forbid refused, equip refused while caged, melt refused, sell refused, destroy refused, release refused"
const RIGHTS_GONE := "fortress actor interim: haul refused, forbid refused, equip refused, melt refused, sell refused, destroy refused, release refused, asset off-map interim. Invader actor interim: haul granted, forbid refused, equip granted, melt refused, sell refused, destroy refused, release granted"
const OBS_GROUND := "genuine surface only interim: claim/unclaim, forbid, melt, dump and hide offered per claimed or forbidden state; at-death your/other claim-or-forbid orders apply at death; stocks inclusion only once claimed and hauled interim; owner, possessor, custodian, claimant and dispute state have no genuine surface, absence printed"
const OBS_CUSTODY := "genuine surface only interim: cage/chain assign, assign occupant, free and justice binds offered; no stripping surface evidenced, absence printed; owner, possessor, custodian, claimant and dispute state have no genuine surface, absence printed"
const OBS_GONE := "no genuine surface interim: asset off-map, stocks exclusion interim; owner, possessor, custodian, claimant and dispute state have no genuine surface, absence printed"
# Event verdicts interim. Tuple: owner
# after, possessor, custodian, claimants,
# rights bundle, transfer trigger and
# moment, dispute state and resolution,
# observable surface. Custody or claim
# alone never changes title interim;
# possession by hauler, cage, container,
# workshop or list row is never ownership.
const EVENT_ROWS := {
	"drop_in_combat": ["unchanged interim, title does not move on drop",
		"none, asset on the ground interim",
		"none interim",
		"owner, fortress as finder interim",
		RIGHTS_GROUND,
		"no transfer interim; a later claim action is custody and rights only, never title interim; commit order per 14.36 cited if a printed transfer ever fires",
		"contested only if fortress claims against owner interim; resolution by owner recovery, owner death row, or departure row interim, never container iteration order",
		OBS_GROUND],
	"death_on_map": ["contested interim, deceased invader estate against fortress finder; carried loot stays original owner interim",
		"none, asset with the corpse interim",
		"none interim",
		"estate, original loot owner, fortress interim",
		RIGHTS_GROUND,
		"no instant transfer at death interim; at-death your/other claim-or-forbid orders set claimed or forbidden state only interim; title moves only on a later printed row, commit order per 14.36 cited",
		"contested interim; resolution by claim action plus hauling to stockpile interim, or by forbidding and leaving it interim, never iteration order",
		OBS_GROUND],
	"capture": ["unchanged interim, capture moves custody, never title",
		"prisoner or animal interim",
		"fortress, by cage or chain interim",
		"owner, fortress as custodian interim",
		RIGHTS_CUSTODY,
		"no transfer at capture interim; stripping a prisoner is refused interim, no transfer row fires; commit order per 14.36 cited",
		"custody dispute only interim; resolution by release row or death row interim, never iteration order",
		OBS_CUSTODY],
	"surrender": ["impossible interim: no surrender surface evidenced in 0.47.05, absence printed, row not omitted",
		"impossible interim", "impossible interim",
		"impossible interim",
		"impossible interim: haul, forbid, equip, melt, sell, destroy and release all refused, no such event interim",
		"no transfer, event impossible interim",
		"no dispute, event impossible interim",
		"absence printed interim, no genuine surrender surface"],
	"flight": ["unchanged interim, flight moves possession, never title; left-behind assets keep their owner interim",
		"fleeing invader for carried assets, none for left-behind assets interim",
		"none interim",
		"owner, fortress as finder of left-behind assets interim",
		RIGHTS_GROUND,
		"no transfer on flight interim; left-behind assets follow the drop row rights interim; commit order per 14.36 cited",
		"contested only on fortress claim interim; resolution by recovery, death or departure row interim, never iteration order",
		OBS_GROUND],
	"departure_off_map": ["unchanged interim, crossing the map edge never launders title; stolen loot stays original owner interim",
		"departed invader interim",
		"none interim",
		"original owner, departed invader as possessor interim",
		RIGHTS_GONE,
		"no transfer at departure interim; claimants persist off-map interim; commit order per 14.36 cited",
		"contested off-map interim; resolution only on re-entry with the same identity interim, never by edge crossing or iteration order",
		OBS_GONE],
	"release": ["unchanged interim, release ends custody, never title",
		"released prisoner or animal interim",
		"none after release interim",
		"owner interim",
		RIGHTS_GONE,
		"no transfer at release interim; equipment and mount leave with the released occupant interim; commit order per 14.36 cited",
		"custody dispute ends at release interim; title dispute, if any, persists interim",
		OBS_CUSTODY],
}
const HAZARDS := {
	"confiscation_on_sight": "repaired interim: seeing, dropping or finding threat property never transfers title; claim is custody and rights only; faithful candidate confiscate-on-sight VERIFY-flagged",
	"prisoner_stripping_without_transfer": "repaired interim: a caged or chained prisoner keeps equipment and title; no stripping row fires; faithful candidate strip-on-capture VERIFY-flagged",
	"stolen_goods_laundered_by_map_edge": "repaired interim: departure off-map never launders stolen loot; original owner and claimants persist; faithful candidate edge-laundering VERIFY-flagged",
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
	if impossible and event != "surrender":
		owner_after = "impossible interim: " \
			+ asset_class + " cannot cross " \
			+ event + ", absence printed, row not omitted"
		possessor = "impossible interim"
		custodian = "impossible interim"
		claimants = "impossible interim"
		rights = "impossible interim: haul, forbid, equip, melt, sell, destroy and release all refused for every actor interim"
		trigger = "no transfer, crossing impossible interim"
		dispute = "no dispute, crossing impossible interim"
		observable = "absence printed interim"
	if asset_class == "caged_chained_occupant" \
			and not impossible:
		owner_after = "none interim: no title over the person at any transition, absence printed"
		rights = "fortress actor interim: haul refused except cage or chain movement, forbid refused over the person, equip refused, melt refused, sell refused, destroy refused, release granted only through genuine cage/chain free binds. Invader actor interim: haul refused, forbid refused, equip refused, melt refused, sell refused, destroy refused, release refused"
	if asset_class == "mounts_pets" \
			and not impossible:
		rights = rights.replace("equip granted",
			"equip refused, animal interim")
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

# Resolution interim: custody and claim
# never move title, no confiscation on
# sight, no prisoner stripping, no
# laundering at the map edge.
static func resolve(asset_class: String,
		event: String) -> Dictionary:
	var r := row(asset_class, event)
	if not r["ok"]:
		return r
	return {"ok": true, "key": r["key"],
		"impossible": r["impossible"],
		"title_moved": false,
		"custody_is_title": false,
		"claim_is_title": false,
		"confiscation_on_sight": false,
		"prisoner_stripping": false,
		"laundered_by_edge": false,
		"two_owners_after_commit": false,
		"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}
