class_name PreRevealDisclosure
extends RefCounted
## Prompt 10.6 sole owner: pre-reveal disclosure and cross-mode knowledge
## transfer at world/mode selection. Interim candidate project-chosen
## non-classic behind VERIFY-40.21-10-6-knowledge. Host Prompt 10 cited
## never restated; neighbours 30.8/32.5/32.9 cited not re-audited.
## Template 70.34 cited never redefined; registers 140.20/444.17 by label.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY_ID := "VERIFY-40.21-10-6-knowledge"
const SURFACES := ["world_list", "mode_menu", "save_metadata", "legends_entry"]
const FACTS := ["world_name", "world_date", "site_count", "civ_count",
	"legends_availability", "reveal_setting"]
const CONTEXTS := ["pre_choice", "reveal_all", "reveal_no"]
const GENUINE := {
	"reveal_all_history_worldgen": true, # world_gen.txt [REVEAL_ALL_HISTORY:1] per parameter set, fixed at generation
	"legends_binds": true,               # interface.txt LEGENDS_EXPORT_MAP/XML, LEGENDS_TOGGLE_CIVSITE, LEGENDS_STRING_FILTER
	"counts_pre_choice": false,          # site/civ counts are Legends-internal discovered/total, not pre-choice surface
	"ceiling_evidenced": false,          # pre-choice ceiling/transfer/residue unevidenced
}
const TUPLE := "70.34 tuple: subject fact+host 10.6, knower player/dwarf/histfig/fortress/civilisation/external, " \
	+ "per-knower state unknown/believed-true/believed-false/known/stale-as-of, learning channel " \
	+ "discovery/revelation moment, display/action ceiling per surface, leakage closed/NCND/faithful-leak-bound, " \
	+ "propagation none, persistence save-owned reveal setting, decay none, correction rowed observation, " \
	+ "save/load/mode-transfer fate player-side marked, VERIFY-40.21-10-6-knowledge interim label"
const HAZARDS := "fact shown pre-choice that reveal-NO withholds repaired-interim; " \
	+ "legends knowledge entering play unmarked repaired-interim; " \
	+ "mode switching laundering entitlement repaired-interim"
# Facts a selection surface may show before the reveal choice interim:
# identity/date/availability/setting only, never history contents/counts.
const PRE_CHOICE := ["world_name", "world_date", "legends_availability", "reveal_setting"]

static func census() -> Array:
	var rows := []
	for s in SURFACES:
		for f in FACTS:
			for c in CONTEXTS:
				rows.append({
					"ok": true, "surface": s, "fact": f, "context": c,
					"tuple": TUPLE, "label": LABEL, "hazards": HAZARDS,
					"shown": shown_form(s, f, c),
					"transfer": "player-side marked, never dwarf/fortress/civilisation entitlement interim",
					"residue": "world name/date/availability/setting only interim",
				})
	return rows

static func shown_form(surface: String, fact: String, context: String) -> String:
	if context == "pre_choice":
		return "entitled selection form" if fact in PRE_CHOICE \
			else "withheld form identical absent and undiscovered NCND"
	if context == "reveal_no":
		return "entitled selection form" if fact in PRE_CHOICE \
			else "withheld reveal-NO form NCND"
	return "revealed form inside legends only interim"

## Truth accepted and provably ignored unless revealed inside legends:
## identical entitled knowledge presents identical selection surfaces.
static func surface(surface: String, fact: String, context: String, truth: String) -> Dictionary:
	if surface not in SURFACES or fact not in FACTS or context not in CONTEXTS:
		return {"ok": false}
	var shown := shown_form(surface, fact, context)
	if context == "reveal_all" and surface == "legends_entry":
		shown += " " + truth
	return {"ok": true, "surface": surface, "fact": fact, "context": context,
		"shown": shown, "label": LABEL,
		"knower": "player", "entitlement": "player-side only interim"}

## Switching modes accumulates no entitlement beyond the union of rows:
## legends knowledge stays player-side marked in play.
static func transfer(knowledge: String, from_mode: String, to_mode: String) -> Dictionary:
	if from_mode not in ["legends", "fortress", "adventure"] \
			or to_mode not in ["legends", "fortress", "adventure"]:
		return {"ok": false}
	return {"ok": true, "knowledge": knowledge, "knower": "player",
		"marked": true, "dwarf_entitlement": false,
		"fortress_entitlement": false, "civilisation_entitlement": false,
		"label": LABEL}
