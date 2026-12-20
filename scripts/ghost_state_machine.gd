class_name GhostStateMachine
extends RefCounted
## Prompt 12.49 — Ghost state machine:
## creation triggers, terminal remedies and
## remedy-destruction resurrection. SOLE
## OWNER of the ghost state machine for
## parents 1-70. 12.27 owns appearance,
## attack and laid-to-rest announcement;
## 12.40 memorial text; 17.11 dead/missing
## row exits; 20.21 tombstones and ID
## non-reuse. All cited, never restated.
## Genuine evidence first: announcements.txt
## :148 GHOST_ATTACK A_D:D_D:UCR_A, :293
## BUILDING_TOPPLED_BY_GHOST A_D:D_D; no
## ghost-appearance or laid-to-rest token
## in the 339 types; interface.txt slab
## binds :831 HOTKEY_CRAFTS_SLAB, :923
## HOTKEY_BUILDING_SLAB, :1716
## HOTKEY_MASON_SLAB, :2349
## DESIGNATE_ENGRAVE; coffin binds :859
## HOTKEY_BUILDING_COFFIN, :1822
## BUILDJOB_COFFIN_ASSIGN, :1824
## BUILDJOB_COFFIN_FREE, :1828
## BUILDJOB_COFFIN_BURIAL; entity_default
## REQUIRED_TOMB is a noble room
## requirement, not an assignable remedy
## building. No memorial list is evidenced
## in interface/raw text; no exhume action
## is evidenced. Creation triggers,
## terminal remedies and remedy-destruction
## behaviour unevidenced; absence prints
## as absence.
## PARTIAL under VERIFY-32.3-ghost-terminals.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-32.3-ghost-terminals"
const GENUINE := {
	"ghost_attack_ucr": true,
	"building_toppled_by_ghost_display": true,
	"no_appearance_token": true,
	"no_laid_to_rest_token": true,
	"slab_binds": true,
	"coffin_binds": true,
	"coffin_free_bind": true,
	"required_tomb_noble_room": true,
	"memorial_list_evidenced": false,
	"exhume_action_evidenced": false,
	"creation_trigger_evidenced": false,
	"terminal_remedy_evidenced": false,
	"resurrection_evidenced": false,
}
# Creation census interim: 8 dead-unit
# states, no state inherits another's rule,
# never one global unburied flag. Tuple:
# entity/state, transition trigger, ghost
# state entered or no-ghost verdict, who
# evaluates and when, observable surface.
# Creation evaluated once per dead unit by
# the ghost engine interim at the 12.27
# cited delay after death; a second
# evaluation path never spawns a second
# ghost interim.
const CREATION := {
	"corpse_present_unburied": ["dead unit, corpse present unburied interim",
		"death without burial before the 12.27 cited delay expires interim",
		"ghost active interim, one record interim",
		"ghost engine interim, once, at delay expiry cited from 12.27",
		"ghost presence per 12.27 cited; dead row per 17.11 cited"],
	"corpse_buried": ["dead unit, corpse buried in coffin interim",
		"burial completed before delay expiry interim",
		"no-ghost verdict interim, creation pre-empted interim",
		"ghost engine interim, remedy checked at delay expiry interim",
		"no ghost interim; coffin burial marker genuine bind cited"],
	"corpse_destroyed": ["dead unit, corpse destroyed interim",
		"corpse destroyed before or after death interim, separate row interim",
		"ghost active interim, slab is the remaining remedy interim",
		"ghost engine interim, once, at delay expiry cited from 12.27",
		"ghost presence per 12.27 cited; no corpse to bury interim"],
	"corpse_missing": ["dead unit, corpse missing interim",
		"corpse never recovered interim, separate row interim",
		"ghost active interim, slab is the remaining remedy interim",
		"ghost engine interim, once, at delay expiry cited from 12.27",
		"ghost presence per 12.27 cited; missing row per 17.11 cited"],
	"slab_absent": ["dead unit, no slab interim",
		"no slab engraved or placed interim",
		"creation follows the corpse row interim, slab absence alone creates nothing interim",
		"ghost engine interim, corpse state decides interim",
		"no slab presentation interim, absence printed"],
	"slab_engraved_unplaced": ["dead unit, slab engraved naming the dead, unplaced interim",
		"engraving completed interim, placement not done interim",
		"ghost active interim if corpse row creates one; engraving alone is not terminal interim",
		"ghost engine interim, placement checked at delay expiry interim",
		"slab item presentation per 12.40 cited; ghost still active interim"],
	"slab_placed": ["dead unit, engraved slab placed interim",
		"placement completed interim",
		"no-ghost verdict interim if before creation, laid to rest interim if after",
		"ghost engine interim, at placement transition interim",
		"placed slab per 12.40 cited; ghost never presented active interim"],
	"slab_destroyed": ["dead unit, placed slab destroyed interim",
		"slab destruction interim",
		"ghost resurrected as the same entity interim, never a second ghost interim",
		"ghost engine interim, at destruction transition interim",
		"ghost presence returns per 12.27 cited; slab gone interim"],
}
# Terminal remedies interim. Tuple:
# terminal fate, cleanup obligations,
# cleanup owner and release order,
# observable surface. No memorial list
# cleanup: none evidenced. Tomb carries
# no remedy rows: noble room requirement.
const CLEANUP_COMMON := "jobs: engraving and hauling jobs for the remedy complete or cancel at terminal transition interim; claims: slab/coffin claim released interim; lists: dead/missing row exit per 17.11 cited, no memorial list evidenced so no list cleanup printed; relationships: links to the dead unit retained as record interim, never actionable interim; inventories: corpse/slab inventory membership ends interim; schedules: no schedule references the ghost interim, not applicable with reason printed; release order terminal transition first, then remedy references, never iteration order interim"
const REMEDIES := {
	"burial": ["laid to rest interim, terminal while corpse stays buried interim",
		CLEANUP_COMMON,
		"ghost engine interim owns terminal transition; coffin assignment per genuine binds cited",
		"silent, no laid-to-rest token genuine; coffin burial marker interim"],
	"slab_engraving": ["not terminal interim; ghost stays active or pending interim until placement",
		"engraving job completes interim; slab item unclaimed interim; all other classes unchanged interim, not applicable until terminal remedy interim",
		"workshop engine interim owns engraving job; ghost engine interim owns no transition here",
		"engraved slab presentation per 12.40 cited; ghost still active interim"],
	"slab_placement": ["laid to rest interim, terminal while slab stays placed interim",
		CLEANUP_COMMON,
		"ghost engine interim owns terminal transition; hauling job per genuine binds cited",
		"silent, no laid-to-rest token genuine; placed slab per 12.40 cited"],
}
# Remedy destruction interim. Tuple:
# verdict per prior remedy state, ID and
# slot verdict under 20.21 cited,
# observable surface. One dead unit has
# at most one ghost record interim; a
# resurrected ghost reuses its tombstoned
# identity only under these printed rows
# interim; a new ghost never aliases onto
# another dead unit's memorial interim.
const DESTRUCTION := {
	"slab_destroyed": ["laid to rest by slab: resurrects as the same entity interim; active ghost: stays the same one interim; no ghost yet: creation re-evaluated per corpse row interim, never a second ghost interim",
		"same ghost ID reused under this printed row interim per 20.21 cited; count stays at most one interim",
		"ghost presence returns per 12.27 cited"],
	"coffin_deconstructed": ["laid to rest by burial: corpse unburied interim, ghost resurrects as the same entity interim; active ghost: stays the same one interim",
		"same ghost ID reused under this printed row interim per 20.21 cited; count stays at most one interim",
		"ghost presence returns per 12.27 cited; corpse unburied interim"],
	"coffin_freed": ["laid to rest by burial: BUILDJOB_COFFIN_FREE genuine bind cited, corpse removed interim, ghost resurrects as the same entity interim; no exhume action evidenced, absence printed",
		"same ghost ID reused under this printed row interim per 20.21 cited; count stays at most one interim",
		"ghost presence returns per 12.27 cited"],
	"corpse_butchered": ["laid to rest by burial: remedy destroyed interim, ghost resurrects as the same entity interim and slab becomes the remaining remedy interim; active ghost: stays the same one interim, never a second interim",
		"same ghost ID reused under this printed row interim per 20.21 cited; count stays at most one interim",
		"ghost presence per 12.27 cited; corpse gone interim"],
	"tomb_deconstructed": ["nothing happens interim: tomb is a noble room requirement REQUIRED_TOMB genuine, not a remedy building interim; ghost state unchanged interim in every prior state",
		"no ID or slot change interim per 20.21 cited",
		"no ghost surface change interim, absence printed"],
}
const HAZARDS := {
	"remedy_destruction_resurrects": "faithful-preserved candidate interim: destroying slab/coffin remedy resurrects the same ghost; repaired candidate permanent rest VERIFY-flagged",
	"multiple_ghosts_one_dead": "repaired interim: at most one ghost record per dead unit, repeated remedy destruction never adds another; faithful candidate unbounded ghosts VERIFY-flagged",
	"ghost_no_possible_remedy": "faithful-preserved candidate interim: destroyed or missing corpse still raises a ghost, slab remains the remedy; repaired candidate no ghost without corpse VERIFY-flagged",
}
const STATES := ["no_ghost", "active", "laid_to_rest"]

static func creation_row(key: String) -> Dictionary:
	if not CREATION.has(key):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	var r: Array = CREATION[key]
	return {"ok": true, "key": key,
		"entity_state": r[0], "trigger": r[1],
		"ghost_state": r[2], "evaluator": r[3],
		"observable": r[4],
		"label": LABEL, "verify": VERIFY}

static func remedy_row(key: String) -> Dictionary:
	if not REMEDIES.has(key):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	var r: Array = REMEDIES[key]
	return {"ok": true, "key": key,
		"terminal_fate": r[0], "cleanup": r[1],
		"cleanup_owner": r[2], "observable": r[3],
		"label": LABEL, "verify": VERIFY}

static func destruction_row(key: String) -> Dictionary:
	if not DESTRUCTION.has(key):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	var r: Array = DESTRUCTION[key]
	return {"ok": true, "key": key,
		"verdict": r[0], "id_verdict": r[1],
		"observable": r[2],
		"label": LABEL, "verify": VERIFY}

static func census() -> Dictionary:
	return {"creation": CREATION.size(),
		"remedies": REMEDIES.size(),
		"destruction": DESTRUCTION.size(),
		"label": LABEL, "verify": VERIFY}

# State transition interim. Ghost count is
# at most one per dead unit interim;
# resurrection reuses the same identity
# interim under the printed destruction
# rows; unknown state or act refused.
static func transition(state: String,
		act: String) -> Dictionary:
	if not STATES.has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	var next := ""
	match act:
		"death_unburied", "death_corpse_destroyed", \
				"death_corpse_missing":
			next = "active" if state == "no_ghost" \
				else state
		"death_buried", "burial", "slab_placed":
			next = "laid_to_rest"
		"slab_engraved":
			next = state
		"slab_destroyed", "coffin_deconstructed", \
				"coffin_freed", "corpse_butchered":
			next = "active" if state == "laid_to_rest" \
				else state
		"tomb_deconstructed":
			next = state
		_:
			return {"ok": false, "label": LABEL,
				"verify": VERIFY}
	return {"ok": true, "from": state, "act": act,
		"to": next,
		"ghost_count": 1 if next == "active" else 0,
		"same_identity": true,
		"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}
