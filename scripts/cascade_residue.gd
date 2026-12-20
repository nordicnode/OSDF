class_name CascadeResidue
extends RefCounted
## Prompt 12.42 — Cascade material fate: residue by
## material class beneath fire, collapse and drowning.
## SOLE OWNER of cascade residue fate by input material
## class and cleanup eligibility of that residue. 12.29
## keeps cascade lines/repeat rules; 12.38 keeps cascade
## signalling; post-70 fire/fluid/collapse mechanics
## cited by label only. All cited, never restated.
## Genuine evidence first: material_template_default.txt
## STONE_TEMPLATE ignite NONE melt 11500 liquid magma;
## METAL_TEMPLATE ignite NONE melt 12768 liquid molten
## metal; WOOD_TEMPLATE ignite 10508 melt NONE.
## announcements.txt:94 CAVE_COLLAPSE:A_D:D_D:P:R,
## :108 MAGMA_DEFACES_ENGRAVING:A_D:D_D,
## :109 ENGRAVING_MELTS:A_D:D_D,
## :119 CITIZEN_DEATH:A_D:D_D:UCR_A,
## :122 CAUGHT_IN_FLAMES:A_D:UCR_A,
## :160 CITIZEN_MISSING:A_D:D_D:UCR_A pin labels/flags
## only. Item-level residue outcome, retained facts and
## cleanup eligibility are unevidenced in genuine files.
## PARTIAL under VERIFY-30.2-cascade-residue.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-30.2-cascade-residue"
const CASCADES := ["fire", "collapse", "drowning"]
const MATERIALS := ["wood", "stone", "metal",
	"stored_goods", "corpse", "equipped_gear"]
const GENUINE := {
	"wood_ignite_point": 10508, "wood_melting_point": -1,
	"stone_ignite_point": -1, "stone_melting_point": 11500,
	"stone_liquid_name": "magma",
	"metal_ignite_point": -1, "metal_melting_point": 12768,
	"metal_liquid_name": "molten metal",
	"cave_collapse_pause_recenter": true,
	"magma_defaces_engraving_token": true,
	"engraving_melts_token": true,
	"citizen_death_token": true,
	"caught_in_flames_combat_only": true,
	"citizen_missing_token": true,
	"residue_outcome_evidenced": false,
	"retained_facts_evidenced": false,
	"cleanup_eligibility_evidenced": false,
}
# Interim residue rows. Every row prints the full tuple:
# input material/state, transformation, substitution
# verdict, retained facts, byproduct fate, provenance,
# announcement consequence, cleanup eligibility.
# Faithful candidate printed per row: classic may leave
# identical residue over fuel and stone, or residue
# nobody may clean up; ruled, never assumed.
const ROWS := {
	"fire:wood": {
		"residue": "ash coating interim; item destroyed interim",
		"retained": "material identity as ash interim; quality/decoration/ownership/named/artifact destroyed interim; contaminant identity destroyed interim",
		"announcement": "silent interim; no genuine ash class; discoverable on inspection interim",
		"cleanup": "cleaning job eligible interim; not forbidden by default interim; ash not production material interim",
		"byproduct": "smoke cited 12.38 never restated interim",
	},
	"fire:stone": {
		"residue": "intact stone below 11500 interim; magma pool at/above 11500 interim",
		"retained": "below melt all facts retained interim; melted: material identity as magma interim, quality/decoration/ownership/named/artifact destroyed interim, engraving defaced/melted genuine classes cited",
		"announcement": "MAGMA_DEFACES_ENGRAVING/ENGRAVING_MELTS genuine classes cited 12.29; plain stone silent interim",
		"cleanup": "intact stone haulable interim; magma pool no cleanup job interim, permanence ruled until cooled interim; cooled obsidian-like residue haulable interim",
		"byproduct": "none interim",
	},
	"fire:metal": {
		"residue": "intact metal below 12768 interim; molten metal pool at/above 12768 interim; resolidified lump on cooling interim",
		"retained": "below melt all facts retained interim; melted: material identity retained interim, quality/decoration/ownership/named/artifact destroyed interim, contaminant identity destroyed interim; resolidified lump provenance material-only interim, never laundered item identity interim",
		"announcement": "silent interim; no genuine molten-metal class; CAUGHT_IN_FLAMES combat-only genuine cited for creatures",
		"cleanup": "intact haulable interim; molten pool no cleanup interim permanence ruled until cooled interim; resolidified lump haulable and recycling-eligible as material interim",
		"byproduct": "none interim",
	},
	"collapse:stored_goods": {
		"residue": "rubble over crushed goods interim; goods damaged not destroyed interim",
		"retained": "material/quality degraded interim; decoration degraded interim; ownership/named/artifact retained interim; contaminant identity retained interim",
		"announcement": "CAVE_COLLAPSE genuine pause+recenter cited 12.29; crushed-goods detail silent interim inspection only",
		"cleanup": "rubble clearing job eligible interim; recovered goods haulable interim; forbidden-by-default no interim; rubble not production material interim",
		"byproduct": "dust cited 12.38 never restated interim",
	},
	"collapse:stone": {
		"residue": "stone rubble interim",
		"retained": "material identity retained interim; quality/decoration/ownership/named/artifact destroyed interim",
		"announcement": "CAVE_COLLAPSE genuine cited 12.29",
		"cleanup": "rubble clearing eligible interim; not production material interim",
		"byproduct": "dust cited 12.38 interim",
	},
	"collapse:wood": {
		"residue": "broken wood debris interim",
		"retained": "material identity retained interim; quality/decoration degraded interim; ownership/named/artifact retained interim",
		"announcement": "CAVE_COLLAPSE genuine cited 12.29",
		"cleanup": "debris haulable/dumpable interim; recycling as fuel only interim",
		"byproduct": "dust cited 12.38 interim",
	},
	"collapse:metal": {
		"residue": "dented metal item under rubble interim",
		"retained": "material/ownership/named/artifact retained interim; quality degraded interim; decoration degraded interim",
		"announcement": "CAVE_COLLAPSE genuine cited 12.29",
		"cleanup": "rubble clearing then haulable interim; recycling-eligible interim",
		"byproduct": "dust cited 12.38 interim",
	},
	"drowning:corpse": {
		"residue": "soaked corpse interim; no material transformation interim",
		"retained": "identity/ownership/named/artifact retained interim; contaminant identity retained interim",
		"announcement": "CITIZEN_DEATH/CITIZEN_MISSING genuine classes cited 12.29/12.31; residue itself silent interim",
		"cleanup": "burial/hauling eligible interim; forbidden-by-default no interim; never production material interim",
		"byproduct": "none interim",
	},
	"drowning:equipped_gear": {
		"residue": "soaked gear interim; undamaged interim",
		"retained": "material/quality/decoration/ownership/named/artifact all retained interim; water contaminant coating interim",
		"announcement": "silent interim; inspection only interim",
		"cleanup": "haulable interim once recovered; not forbidden interim; recycling unchanged interim",
		"byproduct": "none interim",
	},
}
const FAITHFUL := "faithful candidate: identical residue over fuel and stone, or residue nobody may clean up, VERIFY-flagged interim"

static func census() -> Array:
	var out: Array = []
	for k in ROWS.keys():
		var parts: PackedStringArray = k.split(":")
		out.append(row(parts[0], parts[1]))
	return out

static func row(cascade: String, material: String) -> Dictionary:
	if not CASCADES.has(cascade):
		return {"ok": false, "error": "unknown cascade refused"}
	if not MATERIALS.has(material):
		return {"ok": false, "error": "unknown material refused"}
	var key := cascade + ":" + material
	if not ROWS.has(key):
		return {"ok": false, "error": "unruled combination refused interim"}
	var r: Dictionary = ROWS[key]
	return {
		"ok": true, "cascade": cascade, "material": material,
		"input": material + " in " + cascade + " interim",
		"transformation": r["residue"],
		"substitution": "no substitution; residue never counts as original item interim",
		"retained": r["retained"],
		"byproduct": r["byproduct"],
		"provenance": "material provenance only where retained row states interim; never silently laundered interim",
		"announcement": r["announcement"],
		"cleanup": r["cleanup"],
		"faithful": FAITHFUL,
		"label": LABEL, "verify": VERIFY, "partial": true,
	}
