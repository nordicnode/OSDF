class_name CascadeEntityCleanup
extends RefCounted
## Prompt 12.50 — Cascade entity cleanup:
## designation, job, claim and assignment
## release under environmental destruction.
## SOLE OWNER of cascade entity cleanup
## for parents 1-70. 12.42 owns residue
## by material class, 12.29 cascade lines,
## 14.34 generic degradation terminals,
## 18.12 job claim release, 16.13 building
## exit partitions, 20.21 tombstones and
## ID non-reuse. All cited, never restated.
## Genuine evidence first: announcements
## .txt:94 CAVE_COLLAPSE A_D:D_D:P:R,
## :108 MAGMA_DEFACES_ENGRAVING A_D:D_D,
## :109 ENGRAVING_MELTS A_D:D_D, :119
## CITIZEN_DEATH A_D:D_D:UCR_A, :122
## CAUGHT_IN_FLAMES A_D:UCR_A, :165
## FLOUNDER_IN_LIQUID A_D, :320
## BUILDING_DESTROYED_OR_TOPPLED A_D:D_D;
## d_init.txt:37 TEMPERATURE:YES, :41
## CAVEINS:YES; material_template_default
## STONE melt 11500, METAL melt 12768,
## WOOD ignite 10508 heatdam 10250. No
## waterlogged or drowned-recovered item
## state surface evidenced. Entity fates
## per class and cascade, cleanup order
## and damaged-state expiry unevidenced;
## absence prints as absence.
## PARTIAL under VERIFY-32.14-cascade-cleanup.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-32.14-cascade-cleanup"
const GENUINE := {
	"cave_collapse_pause_recenter": true,
	"magma_defaces_engraving_display": true,
	"engraving_melts_display": true,
	"citizen_death_ucr": true,
	"caught_in_flames_ucr_only": true,
	"flounder_in_liquid_adventure_only": true,
	"building_destroyed_display": true,
	"temperature_default_yes": true,
	"caveins_default_yes": true,
	"stone_melt_11500": true,
	"metal_melt_12768": true,
	"wood_ignite_10508_heatdam_10250": true,
	"waterlogged_surface_evidenced": false,
	"drowned_recovered_surface_evidenced": false,
	"entity_fate_evidenced": false,
	"cleanup_order_evidenced": false,
	"damaged_expiry_evidenced": false,
}
const CLASSES := ["construction", "item", "plant",
	"occupant", "fluid_contaminant"]
const CASCADES := ["fire", "collapse", "drowning"]
# Census interim: 5 entity classes crossed
# with 3 cascades, no class inherits
# another's rule. Tuple: entry state,
# terminal fate, cleanup per referencing
# class, cleanup owner and release order,
# ID and residue-inheritance verdict,
# observable surface. Residue rows: the
# original ceases to exist as a live,
# claimable entity at the same transition
# interim; residue inherits no reference
# interim; silent resurrection through a
# surviving claim forbidden every row.
const ID_COMMON := "ID tombstoned per 20.21 cited, never reused interim; residue inherits no claim, designation, ownership or room assignment interim; stale job, list row or selection resolves to the tombstone refusal interim, never onto residue or a reusing entity"
const CLEAN_DESTROYED := "jobs targeting, hauling or constructing it cancel at the terminal transition interim, release order per 18.12 cited; claims held on it release interim; lists and screens remove the row interim; relationships ownership, assignment and occupancy end interim; inventories and container membership end interim, contents displaced to the tile interim; schedules and recurring orders anchored to it lapse interim; room and zone assignments anchored to it are lost interim; pathing and topology references invalidated same transition by their cited owner interim, never left to the next path query"
const CLEAN_SURVIVING := "jobs targeting it cancel or suspend per row interim, release order per 18.12 cited; claims release interim unless row retains them; lists and screens keep the row with damaged marker interim; relationships ownership and assignment retained interim unless row ends them; inventories and container membership per row interim; schedules and recurring orders retained interim unless row lapses them; pathing and topology references revalidated same transition by their cited owner interim"
const CLEAN_FLUID := "jobs: not applicable interim, no genuine job targets a fluid body, reason printed; claims: not applicable interim, no claim surface evidenced, reason printed; lists and screens: no row interim; relationships: not applicable interim, no ownership or assignment surface evidenced, reason printed; inventories: container membership ends interim if contained; schedules: not applicable interim, no genuine reference surface evidenced, reason printed; room and zone assignments: not applicable interim, reason printed; pathing and topology references invalidated same transition by their cited owner interim, never left to the next path query"
const ROWS := {
	"construction_fire": ["construction claimed, designated, room-assigned or already damaged interim",
		"destroyed outright or converted to residue cited from 12.42 interim; original ceases to exist as a live, claimable entity at the same transition interim",
		CLEAN_DESTROYED,
		"cascade engine interim owns terminal transition; building partitions per 16.13 cited; release order terminal, then residue creation cited from 12.42, then references interim",
		ID_COMMON,
		"residue per 12.42 cited; designation and job disappearance interim; room assignment loss interim; lines per 12.29 cited"],
	"construction_collapse": ["construction claimed, designated, room-assigned or already damaged interim",
		"destroyed outright, rubble residue cited from 12.42 interim; original ceases to exist as a live, claimable entity at the same transition interim",
		CLEAN_DESTROYED,
		"cascade engine interim owns terminal transition; building partitions per 16.13 cited; release order terminal, then residue, then references interim",
		ID_COMMON,
		"rubble per 12.42 cited; designation and job disappearance interim; room assignment loss interim; CAVE_COLLAPSE line genuine per 12.29 cited"],
	"construction_drowning": ["construction claimed, designated or room-assigned, flooded interim",
		"surviving submerged interim, not destroyed interim; displaced contents only interim",
		CLEAN_SURVIVING + "; jobs suspend while submerged interim; room and zone assignment retained but unusable interim",
		"cascade engine interim owns submersion transition; release order submersion, then job suspension interim",
		"identity retained interim, no tombstone interim per 20.21 cited; recovered construction resumes pre-cascade references interim under this printed row",
		"submerged construction interim; assignment retained interim; no destruction line interim, absence printed"],
	"item_fire": ["item claimed, designated, contained, worn, held or already damaged interim",
		"converted to residue cited from 12.42 interim; original ceases to exist as a live, claimable entity at the same transition interim, never residue plus original both claimable interim",
		CLEAN_DESTROYED,
		"cascade engine interim owns terminal transition; release order terminal, then residue cited from 12.42, then references interim",
		ID_COMMON,
		"ash or molten residue per 12.42 cited; stocks row gone interim; designation and job disappearance interim"],
	"item_collapse": ["item claimed, designated, contained, worn or held interim",
		"displaced to the rubble tile interim, surviving damaged interim; destroyed outright only where 12.42 cited row converts it, then original ceases live claimable same transition interim",
		CLEAN_SURVIVING + "; hauling job cancels interim and re-queues only after uncovering interim; claim releases interim; designation retained interim",
		"cascade engine interim owns displacement; release order displacement, then job and claim release per 18.12 cited interim",
		"identity retained interim if surviving; tombstoned per 20.21 cited if converted interim; residue inherits none interim",
		"item under rubble interim, distinguishable from destroyed interim; damaged marker interim"],
	"item_drowning": ["item claimed, designated, contained, worn or held interim",
		"displaced by flow interim, surviving soaked interim; no waterlogged state evidenced, absence printed",
		CLEAN_SURVIVING + "; claim releases interim; container membership ends if washed out interim; designation retained interim",
		"cascade engine interim owns displacement; release order displacement, then claim release interim",
		"identity retained interim per 20.21 cited; recovered item resumes designation interim under this printed row, claim does not resume interim",
		"soaked item at displaced location interim; no damaged-state marker evidenced, absence printed"],
	"plant_fire": ["plant designated for gathering or felling, zone-assigned interim",
		"destroyed outright, ash residue cited from 12.42 interim; original ceases to exist as a live, claimable entity at the same transition interim",
		CLEAN_DESTROYED + "; zone assignment itself survives interim, only the plant reference ends interim",
		"cascade engine interim owns terminal transition; release order terminal, then residue, then references interim",
		ID_COMMON,
		"ash per 12.42 cited; gathering designation disappearance interim"],
	"plant_collapse": ["plant designated or zone-assigned interim",
		"destroyed outright or displaced damaged interim per 12.42 cited residue row; destroyed original ceases live claimable same transition interim",
		CLEAN_DESTROYED + "; zone assignment itself survives interim",
		"cascade engine interim owns terminal transition; release order terminal, then residue, then references interim",
		ID_COMMON,
		"rubble or damaged plant interim, distinguishable interim; designation disappearance if destroyed interim"],
	"plant_drowning": ["plant designated or zone-assigned, flooded interim",
		"surviving submerged interim; designation suspended interim, not destroyed interim",
		CLEAN_SURVIVING + "; gathering jobs suspend interim; zone assignment retained interim",
		"cascade engine interim owns submersion; release order submersion, then job suspension interim",
		"identity retained interim per 20.21 cited; recovered plant resumes designation interim under this printed row",
		"submerged plant interim; no destruction surface interim, absence printed"],
	"occupant_fire": ["occupant claimed by job, assigned room, squad or schedule interim",
		"death, incapacitation and escape are separate terminal fates interim, never one generic casualty row interim; death converts to corpse per 12.42 cited and original ceases live claimable same transition interim",
		"death: jobs cancel, claims release, lists exit, relationships room and squad assignment end, inventories drop, schedules lapse interim; incapacitation: job releases, relationships room and squad retained interim; escape: job cancels, relationships room and squad retained interim; release order per 18.12 cited interim",
		"cascade engine interim owns fate transition; death references per 12.49 cited interim",
		"death ID tombstoned per 20.21 cited never reused interim; incapacitated or escaped occupant retains identity and resumes references interim under this printed row; corpse inherits no job or assignment interim",
		"CAUGHT_IN_FLAMES genuine combat-report only per 12.29 cited; death line genuine; escape has no line interim, absence printed"],
	"occupant_collapse": ["occupant job-claimed, room-assigned or scheduled interim",
		"death, incapacitation and escape separate terminal fates interim; death corpse per 12.42 cited, original ceases live claimable same transition interim",
		"death: jobs cancel, claims release, lists exit, relationships room and squad end, inventories drop under rubble, schedules lapse interim; incapacitation: job releases, relationships assignments retained interim; escape: job cancels, relationships assignments retained interim",
		"cascade engine interim owns fate transition; release order per 18.12 cited interim",
		"death ID tombstoned per 20.21 cited; survivor identity retained interim; corpse inherits none interim",
		"CAVE_COLLAPSE genuine pause and recenter per 12.29 cited; survivor distinguishable from dead interim"],
	"occupant_drowning": ["occupant job-claimed, room-assigned or scheduled interim",
		"death, incapacitation and escape separate terminal fates interim; drowned corpse per 12.42 cited, original ceases live claimable same transition interim",
		"death: jobs cancel, claims release, lists exit, relationships room and squad end, inventories drop soaked, schedules lapse interim; incapacitation: job releases, relationships assignments retained interim; escape: job cancels, relationships assignments retained interim",
		"cascade engine interim owns fate transition; release order per 18.12 cited interim",
		"death ID tombstoned per 20.21 cited; recovered occupant identity retained interim and resumes assignments interim under this printed row, job does not resume interim",
		"FLOUNDER_IN_LIQUID genuine adventure-only, no fortress line evidenced, absence printed; death line genuine per 12.29 cited"],
	"fluid_contaminant_fire": ["fluid or contaminant contained or pooled interim",
		"destroyed outright interim, evaporated or burnt off interim; original ceases to exist as a live entity at the same transition interim",
		CLEAN_FLUID,
		"cascade engine interim owns terminal transition; topology owner cited invalidates same transition interim",
		ID_COMMON,
		"fluid gone interim; no announcement evidenced interim, absence printed"],
	"fluid_contaminant_collapse": ["fluid or contaminant pooled interim",
		"displaced to a lower location class interim; identity of the body ceases interim where it merges interim",
		CLEAN_FLUID,
		"cascade engine interim owns displacement; topology owner cited invalidates same transition interim",
		"merged body identity tombstoned per 20.21 cited interim; displaced fluid inherits no reference interim",
		"fluid at new level interim; CAVE_COLLAPSE line genuine per 12.29 cited"],
	"fluid_contaminant_drowning": ["fluid or contaminant pooled or contained interim",
		"displaced and merged interim, contaminant diluted interim; original body ceases as a separate live entity same transition interim",
		CLEAN_FLUID,
		"cascade engine interim owns merge transition; topology owner cited invalidates same transition interim",
		ID_COMMON,
		"merged fluid interim; no line evidenced interim, absence printed"],
}
# Damaged-state lifecycle interim. Tuple:
# entry trigger, expiry or terminal,
# lawful references while damaged,
# observable surface. States with no
# genuine surface print absence, never an
# invented expiry lifecycle.
const DAMAGED := {
	"caught_in_flames": ["ignition, CAUGHT_IN_FLAMES genuine combat-report surface interim",
		"expiry flames extinguished interim or death terminal interim; cleanup by extinguishing interim, never permanent by default interim",
		"while damaged interim: may not be claimed, hauled, worn, eaten, assigned or designated interim",
		"combat-report line genuine; fortress marker unevidenced interim, absence printed"],
	"flounder_in_liquid": ["in liquid, FLOUNDER_IN_LIQUID genuine adventure-only surface interim",
		"expiry leaving the liquid interim or death terminal interim; cleanup by escape or rescue interim",
		"while damaged interim: may not be claimed, hauled, worn, eaten, assigned or designated interim",
		"no fortress line evidenced, absence printed"],
	"heatdam": ["temperature past material HEATDAM_POINT genuine, wood 10250 interim",
		"expiry degradation to the terminal owned by 14.34 cited interim, or disposal interim; permanent retention only as this stated interim ruling if neither fires interim",
		"while damaged interim: may be hauled and designated for disposal interim; may not be worn, eaten or assigned interim; claim only for disposal interim",
		"damaged marker interim; material points genuine"],
	"waterlogged": ["absence: no genuine surface evidenced, no entry trigger printed interim",
		"absence: no expiry lifecycle invented interim",
		"absence: lawful references not ruled interim, absence printed",
		"absence printed interim"],
	"drowned_recovered": ["absence: no genuine persistent item state evidenced interim",
		"absence: no expiry lifecycle invented interim",
		"absence: lawful references not ruled interim, absence printed",
		"absence printed interim"],
}
const HAZARDS := {
	"duplication_by_cleanup_omission": "repaired interim: residue creation and original ceasing live claimable are the same transition, never both claimable; faithful candidate surviving claimed original VERIFY-flagged",
	"residue_inherits_claim": "repaired interim: residue inherits no claim, designation, ownership or assignment; faithful candidate silent inheritance VERIFY-flagged",
	"job_targets_ash": "repaired interim: no job or designation visibly targets open space, ash or water where the entity stood; faithful candidate dangling target VERIFY-flagged",
	"damaged_state_no_expiry": "repaired interim: every damaged state has an expiry, terminal or stated permanence row, never permanent by default; faithful candidate silent permanence VERIFY-flagged",
}

static func row(entity_class: String,
		cascade: String) -> Dictionary:
	var key := entity_class + "_" + cascade
	if not ROWS.has(key):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	var r: Array = ROWS[key]
	return {"ok": true, "key": key,
		"entity_class": entity_class,
		"cascade": cascade,
		"entry_state": r[0],
		"terminal_fate": r[1], "cleanup": r[2],
		"cleanup_owner": r[3],
		"id_verdict": r[4], "observable": r[5],
		"label": LABEL, "verify": VERIFY}

static func damaged_row(key: String) -> Dictionary:
	if not DAMAGED.has(key):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	var r: Array = DAMAGED[key]
	return {"ok": true, "key": key,
		"entry_trigger": r[0], "expiry": r[1],
		"lawful_references": r[2],
		"observable": r[3],
		"label": LABEL, "verify": VERIFY}

static func census() -> Dictionary:
	return {"rows": ROWS.size(),
		"damaged": DAMAGED.size(),
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

# Resolution interim: single fate per
# class and cascade, original never live
# claimable beside residue, residue
# inherits nothing, ID never reused.
static func resolve(entity_class: String,
		cascade: String) -> Dictionary:
	var r := row(entity_class, cascade)
	if not r["ok"]:
		return r
	var destroyed := cascade != "drowning" \
		or entity_class == "fluid_contaminant"
	if entity_class == "occupant":
		destroyed = false
	return {"ok": true, "key": r["key"],
		"destroyed": destroyed,
		"original_live_claimable": not destroyed,
		"residue_inherits_reference": false,
		"id_reused": false,
		"silent_resurrection": false,
		"label": LABEL, "verify": VERIFY}

static func resolve_occupant(outcome: String) -> Dictionary:
	if not ["death", "incapacitated",
			"escaped"].has(outcome):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "outcome": outcome,
		"job_retained": false,
		"assignment_retained": outcome != "death",
		"id_reused": false,
		"corpse_inherits_reference": false,
		"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}
