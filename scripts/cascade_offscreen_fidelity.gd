class_name CascadeOffscreenFidelity
extends RefCounted
## Prompt 12.55 — Environmental
## cascade off-screen / unloaded-tile
## fidelity. SOLE OWNER of cascade
## grain, materialisation, aggregation
## and loss for parents 1-70. 12.29
## host cascade lines, 12.42 residue,
## 14.27/14.28 degradation, 70.26
## scale-tier template, 14.37 cadence
## tiers. All cited, never restated;
## no rival tier vocabulary minted.
## Genuine evidence first:
## d_init.txt:37 [TEMPERATURE:YES],
## :38 [WEATHER:YES], :41
## [CAVEINS:YES], :45/:46
## WALKING_SPREADS_SPATTER_DWF:NO /
## ADV:YES, :280 [SHOW_FLOW_AMOUNTS:NO];
## announcements.txt:94 CAVE_COLLAPSE
## A_D:D_D:P:R, :122 CAUGHT_IN_FLAMES
## A_D:UCR_A, :162 STRANGE_RAIN_SNOW
## A_D:D_D, :165 FLOUNDER_IN_LIQUID
## A_D, :215 CURRENT_WEATHER A_D:D_D,
## :299-301 WEATHER_BECOMES_CLEAR/
## SNOW/RAIN A_D:D_D. No smoke or
## contaminant cascade class, no
## camera/reveal/unloading fidelity
## rule, grain, catch-up burst or
## boundary evidenced in init, raws,
## interface text and captures;
## absence prints as absence.
## PARTIAL under VERIFY-34.2-scale.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-34.2-scale"
const GENUINE := {
	"temperature_toggle": true,
	"weather_toggle": true,
	"caveins_toggle": true,
	"walking_spreads_spatter_dwf_no": true,
	"walking_spreads_spatter_adv_yes": true,
	"show_flow_amounts_no": true,
	"cave_collapse_pause_recenter": true,
	"caught_in_flames_combat_report": true,
	"strange_rain_snow_announcement": true,
	"flounder_in_liquid_announcement": true,
	"current_weather_announcement": true,
	"weather_becomes_announcements": true,
	"smoke_cascade_class_evidenced": false,
	"contaminant_cascade_class_evidenced": false,
	"camera_fidelity_rule_evidenced": false,
	"reveal_catchup_burst_evidenced": false,
	"unloaded_tile_grain_evidenced": false,
	"aggregation_pooling_evidenced": false,
	"conservation_equation_evidenced": false,
}
const CLASSES := ["cave_ins",
	"temperature", "weather",
	"fluids_flow_display",
	"spatter_spreading", "smoke",
	"contaminant"]
const TRANSITIONS := ["camera_on",
	"camera_away", "unrevealed",
	"reveal", "grain_boundary_crossing"]
const ABSENT := ["smoke", "contaminant"]
const GRAIN_BEFORE := {
	"cave_ins": "full individual tiles interim: supported/unsupported tile state per tile, CAVEINS toggle genuine, no pooled collapse count evidenced, absence printed",
	"temperature": "full individual tiles interim: per-tile temperature, TEMPERATURE toggle genuine, no pooled heat record evidenced, absence printed",
	"weather": "pooled quantity interim: fortress-wide weather state, WEATHER toggle and weather announcements genuine, no per-tile rain grain evidenced, absence printed",
	"fluids_flow_display": "full individual tiles interim: per-tile fluid depth, SHOW_FLOW_AMOUNTS:NO genuine display rule, no pooled fluid count evidenced, absence printed",
	"spatter_spreading": "full individual tiles interim: per-tile spatter, walking-spreads toggles genuine DWF:NO ADV:YES, no pooled spatter record evidenced, absence printed",
	"smoke": "absent interim: smoke cascade class unsupported in genuine evidence, absence printed, no grain inherited",
	"contaminant": "absent interim: contaminant cascade class unsupported in genuine evidence, absence printed, no grain inherited",
}
const CONSERVATION := "interim: materialised plus remainder plus losses equals starting count is NOT evidenced for cascades; interim rule conserves the exact non-count quantities instead, tile count for cave-ins, total heat for temperature, precipitation state for weather, total fluid volume for fluids, spatter amount for spatter; no mass or heat appears at a grain boundary interim, losses are printed loss-ledger entries, never silently dropped"
const LOSS := "interim loss ledger: no field discarded by camera, reveal or boundary transition interim; fields fixed before, sampled at, carried through and discarded by each transition named per row; remainder fate retained at full grain interim, never frozen, aged, re-sampled or discarded"
const BOUNDARY := "interim count-versus-individual boundary: a tile is simulated at full individual grain or the class is absent, never both and never pooled by camera position interim; observation alone never changes the tuple interim"
const CADENCE := "cadence tier cited from 14.37, never re-derived interim; no rate lawful unless it names its 14.37 tier"
const FIELDS := "interim: tile identity, material and cascade state fixed before the transition; nothing sampled at camera or reveal transitions; mass, heat, fluid volume and spatter amount carried through; nothing discarded; announcement entitlement per genuine token flags interim, host lines cited from 12.29"
const OBS := "genuine surface only interim: collapse, flames, flounder, strange rain/snow and weather announcement wording per token, revealed tile state and look-mode lines at the grain that produced them; unrevealed tiles show no finer detail interim, absence printed"
const TRANSITION_ROWS := {
	"camera_on": ["full individual tiles interim, identical grain to camera away interim",
		"materialisation trigger interim: none, camera position does not materialise or aggregate interim",
		"dematerialisation trigger interim: none, camera position never unloads a tile interim"],
	"camera_away": ["full individual tiles interim, identical outcomes to camera on interim",
		"materialisation trigger interim: none, outcome does not depend on camera position interim",
		"dematerialisation trigger interim: none, off-screen tiles keep full grain interim"],
	"unrevealed": ["full individual tiles interim, simulated identically while unrevealed interim",
		"materialisation trigger interim: none, revelation is not a simulation trigger interim",
		"dematerialisation trigger interim: none, unrevealed is not unloaded interim"],
	"reveal": ["revealed tile state exactly as simulated interim, no catch-up burst interim",
		"materialisation trigger interim: none at reveal, reveal triggering an unprinted catch-up burst refused interim",
		"dematerialisation trigger interim: none at reveal"],
	"grain_boundary_crossing": ["same full grain both sides interim, propagation crosses without aggregation interim",
		"materialisation trigger interim: none, no count-to-individual conversion at the boundary interim",
		"dematerialisation trigger interim: none, cascade mass or heat appearing at a grain boundary refused interim"],
}
const HAZARDS := {
	"outcome_depends_on_camera_position": "repaired interim: identical seeded fixtures give identical tile outcomes and announcement sets camera on, away and unrevealed; faithful candidate camera-dependent outcome VERIFY-flagged",
	"reveal_catchup_burst": "repaired interim: reveal shows state as simulated, no unprinted catch-up burst; faithful candidate reveal catch-up burst VERIFY-flagged",
	"mass_heat_appears_at_boundary": "repaired interim: mass and heat conserved across grain boundaries, nothing appears; faithful candidate boundary creation VERIFY-flagged",
}

static func row(cascade_class: String,
		transition: String) -> Dictionary:
	if not CLASSES.has(cascade_class) \
			or not TRANSITIONS.has(transition):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	var absent := ABSENT.has(cascade_class)
	var t: Array = TRANSITION_ROWS[transition]
	var grain_after: String = t[0]
	var mat_trigger: String = t[1]
	var demat_trigger: String = t[2]
	if absent:
		grain_after = "impossible interim: " \
			+ cascade_class + " is an absent cascade class, absence printed, row not omitted, no grain inherited"
		mat_trigger = "impossible interim, class absent"
		demat_trigger = "impossible interim, class absent"
	return {"ok": true,
		"key": cascade_class + "_" + transition,
		"cascade_class": cascade_class,
		"transition": transition,
		"impossible": absent,
		"grain_before": GRAIN_BEFORE[cascade_class],
		"grain_after": grain_after,
		"cadence_tier": CADENCE,
		"materialisation_trigger": mat_trigger,
		"dematerialisation_trigger": demat_trigger,
		"loss_ledger": LOSS,
		"count_individual_boundary": BOUNDARY,
		"conservation_equation": CONSERVATION,
		"fields": FIELDS,
		"observable": OBS,
		"template": "70.26 cited, never redefined interim; cadence 14.37 cited; host 12.29 cited, restated none of it",
		"label": LABEL, "verify": VERIFY}

static func census() -> Dictionary:
	return {"rows": CLASSES.size() \
			* TRANSITIONS.size(),
		"impossible": ABSENT.size() \
			* TRANSITIONS.size(),
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

static func resolve(cascade_class: String,
		transition: String) -> Dictionary:
	var r := row(cascade_class, transition)
	if not r["ok"]:
		return r
	return {"ok": true, "key": r["key"],
		"impossible": r["impossible"],
		"two_representations_one_member": false,
		"observation_changes_tuple": false,
		"outcome_depends_on_camera": false,
		"reveal_catchup_burst": false,
		"mass_heat_appears_at_boundary": false,
		"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}
