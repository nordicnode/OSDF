class_name ExemptTierMaterialState
extends RefCounted
## Prompt 14.28 sole owner: unevidenced project
## material-state regime per exempt tier and
## material class (full decay, frozen, capped
## interval catch-up labels, none classic).
## Cites 14.9 exempt-tier death/birth/discovery,
## 14.27 material-flag rows and interim periods,
## 6.14 fixture; none restated, no rival material,
## substitution, degradation or provenance register.
## No live consumers rewired, no screen changed.
## Genuine evidence first: zero exempt, frozen,
## sealed or off-map tokens in genuine 0.47.05
## interface, d_init, init and announcements text
## (grep verified, 0 hits all four); catch hits are
## only catch-vermin/fishery/butcher binds and trap
## catch announcements, never catch-up. Cage and
## chain surfaces evidenced are trap, mischief and
## justice: announcements :89 MISCHIEF_CAGE and
## :90 MISCHIEF_CHAIN A_D:D_D:P:R, interface cage
## and chain building/justice binds. Material flags
## per 14.27: [ROTS] 34 of 70 templates,
## [GENERATES_MIASMA] 14 separate flag,
## [EVAPORATES] tears/spit/sweat only. No classic
## full-decay, frozen or catch-up regime for
## sealed/caged/chained/off-map/unrevealed matter
## is evidenced; every cell unevidenced, not merely
## interim. Sealing a rotting stockpile is a
## hypothetical project scenario.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-194-01-F18-14-28-exempt,
## spec VERIFY-30.5-exempt-decay, deadline before
## consumers rely on this insert.
const LABEL := "candidate interim project-chosen non-classic unevidenced"
const VERIFY := "VERIFY-194-01-F18-14-28-exempt"
const SPEC_VERIFY := "VERIFY-30.5-exempt-decay"
const GENUINE := {"mischief_cage_announcement_evidenced": true, "mischief_chain_announcement_evidenced": true, "cage_chain_building_justice_binds_evidenced": true, "rots_templates_34_evidenced": true, "generates_miasma_14_separate_flag_evidenced": true, "evaporates_tears_spit_sweat_only_evidenced": true, "exempt_tier_token_evidenced": false, "frozen_regime_evidenced": false, "sealed_regime_evidenced": false, "off_map_regime_evidenced": false, "catch_up_regime_evidenced": false, "full_decay_regime_evidenced": false, "discovery_state_evidenced": false, "exploit_trap_shape_evidenced": false}
const SURFACES := ["sealed_tier", "caged_tier", "chained_tier", "off_map_tier", "unrevealed_tier"]
const FORMS := ["regime_table", "catch_up_cap", "period_citation", "discovery_consequence", "exploit_ruling", "trap_ruling", "assertable_surface", "tuple_fields", "unevidenced_labelling"]
const MATERIALS := ["food", "corpse", "refuse", "worn_gear", "liquid", "contaminant", "plant"]
const REACHABLE := {
	"sealed_tier": ["regime_table", "period_citation", "discovery_consequence", "exploit_ruling", "trap_ruling", "assertable_surface", "tuple_fields", "unevidenced_labelling"],
	"caged_tier": ["regime_table", "period_citation", "discovery_consequence", "exploit_ruling", "trap_ruling", "assertable_surface", "tuple_fields", "unevidenced_labelling"],
	"chained_tier": ["regime_table", "period_citation", "discovery_consequence", "exploit_ruling", "trap_ruling", "assertable_surface", "tuple_fields", "unevidenced_labelling"],
	"off_map_tier": ["regime_table", "catch_up_cap", "period_citation", "discovery_consequence", "exploit_ruling", "trap_ruling", "assertable_surface", "tuple_fields", "unevidenced_labelling"],
	"unrevealed_tier": ["regime_table", "period_citation", "discovery_consequence", "exploit_ruling", "trap_ruling", "assertable_surface", "tuple_fields", "unevidenced_labelling"],
}
const HAZARDS := {
	"state_changes_contrary_to_regime_row": "repaired interim",
	"cell_described_classic_without_evidence": "repaired interim",
	"discovery_describes_unproduced_state": "repaired interim",
	"tier_runs_private_decay_clock": "repaired interim",
	"regime_inherited_from_neighbouring_tier": "repaired interim",
	"miasma_ignores_material_flag": "repaired interim",
}
## Interim project regime per tier, unevidenced in
## every cell, none described as classic. Sealed
## and unrevealed frozen, caged and chained full
## decay, off-map capped catch-up interim. No cell
## inherits from a neighbouring tier by default;
## each tier rowed explicitly here.
static func regime(tier: String) -> String:
	match tier:
		"sealed_tier", "unrevealed_tier":
			return "frozen"
		"caged_tier", "chained_tier":
			return "full_decay"
		"off_map_tier":
			return "catch_up"
	return ""
## Interim catch-up cap in degradation periods,
## project-chosen; only the catch-up tier carries
## a cap, frozen and full-decay refused one.
static func catch_up_cap(tier: String) -> int:
	if regime(tier) == "catch_up":
		return 10
	return -1
## Material-flag respect citing 14.27: rot only
## where the material carries [ROTS], evaporation
## only for [EVAPORATES] tears/spit/sweat, miasma
## only under [GENERATES_MIASMA]. Generic liquid
## and worn gear carry no evidenced flag interim.
static func material_flag(material: String) -> String:
	match material:
		"food", "corpse", "refuse", "plant":
			return "rots"
		"tears", "spit", "sweat":
			return "evaporates"
	return ""
static func generates_miasma(material: String) -> bool:
	return material == "corpse" or material == "refuse"
## Discovery consequence interim: degradation
## periods applied on discovery. Frozen zero,
## catch-up at most the cap, full decay the whole
## elapsed interval, and only where the material
## flag produces the change; flagless matter
## never described rotted or evaporated.
static func periods_applied(tier: String, material: String, elapsed_periods: int) -> int:
	if material_flag(material) == "" or elapsed_periods <= 0:
		return 0
	match regime(tier):
		"frozen":
			return 0
		"catch_up":
			return mini(elapsed_periods, catch_up_cap(tier))
		"full_decay":
			return elapsed_periods
	return 0
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"regime_table":
				behaviour = "every exempt tier crossed with food, corpse, refuse, worn gear, liquid, contaminant and plant prints its project regime label interim, sealed and unrevealed frozen, caged and chained full decay, off-map capped interval catch-up, unevidenced in every cell and none described as classic full-decay, frozen or catch-up, no cell inheriting a regime from a neighbouring tier by default, each cell respecting the material flags from 14.27"
			"catch_up_cap":
				behaviour = "the catch-up cap prints as this insert's own labelled interim row, ten degradation periods project-chosen, caught-up matter showing at most the capped change on discovery and excess beyond cap never applied, frozen and full-decay tiers carrying no cap and refused one, no cap or rate difference classic until staged genuine evidence is entered"
			"period_citation":
				behaviour = "catch-up and full-decay rates rule only by citing 14.27 material-flag rows, interim periods and eligible states interim, an exempt tier running its own decay clock faster, slower or phase-shifted without a printed row a second cadence family and a defect, 14.9 death birth and discovery cited and never restated"
			"discovery_consequence":
				behaviour = "discovery and materialisation describe only what the project regime produced interim citing 14.9 discovery, frozen matter discovered as it was sealed, caught-up matter at most the capped change, full-decay matter already rotted only where its materials carry [ROTS] and evaporated only for [EVAPORATES] tears spit and sweat, announcement or silence consequence printed per regime and none described as a classic regime, discovery never describing what was never simulated or explicitly frozen as classic behaviour"
			"exploit_ruling":
				behaviour = "exploit shapes print as hypothetical project scenarios interim, sealed food emerging fresh after a year under the frozen row a faithful-versus-repaired ruling row VERIFY-flagged and labelled unevidenced-in-classic, adopted repaired or capped only as a labelled project row, never an emergent property of whichever tier shipped first and never preserved classic behaviour without staged evidence"
			"trap_ruling":
				behaviour = "trap shapes print as hypothetical project scenarios interim, a caged corpse or chained refuse discovered rotted under full decay ruled only as a project choice with miasma following the material [GENERATES_MIASMA] flag unless staged evidence shows a tier exception, cage and chain evidenced only as trap mischief and justice surfaces, no trap described as a known classic shape"
			"assertable_surface":
				behaviour = "through 6.14 only tier, material class, regime applied, interval elapsed in fixture terms and state on discovery or materialisation are exposed interim for sealed food, a caged corpse and off-map liquid held a fixture interval, cleanup stated per Check, the negative assertion naming the state change that must not appear for a frozen cell and the excess change beyond cap for a catch-up cell, no classic periods asserted"
			"tuple_fields":
				behaviour = "every act ruled prints the full tuple interim, input material and state, transformation or consumer, exactness or substitution verdict, retained facts, byproduct or waste fate, and provenance carried forward, a row omitting any element incomplete however plausible its surface, count or announcement looks, silent substitution and laundered provenance never hidden in the missing element"
			"unevidenced_labelling":
				behaviour = "every tier-by-material cell prints unevidenced interim, not merely interim, no cell described as classic full-decay frozen or catch-up until staged genuine evidence is entered, zero exempt frozen sealed and off-map tokens in genuine text and catch hits only catch-vermin fishery butcher binds and trap catch announcements, sealing a rotting stockpile a hypothetical project scenario never a classic shape"
	return {"ok": true, "classic": false, "reachable": reachable, "regime_table": "regime table interim as rowed, unevidenced every cell, none classic", "catch_up_cap": "catch-up cap interim as rowed, project-chosen, none classic", "period_citation": "period citation interim as rowed, 14.27 cited, none classic", "discovery_consequence": "discovery consequence interim as rowed, regime-produced only, none classic", "exploit_ruling": "exploit ruling interim as rowed, hypothetical project scenario, none classic", "trap_ruling": "trap ruling interim as rowed, hypothetical project scenario, none classic", "assertable_surface": "assertable surface interim as rowed, 6.14 only, none classic", "tuple_fields": "tuple fields interim as rowed, full tuple, none classic", "unevidenced_labelling": "unevidenced labelling interim as rowed, not merely interim, none classic", "persistence": "persistence interim, tier, regime, sealed state and elapsed interval survive save and load, a reload neither re-sealing fresh nor applying catch-up twice nor resetting the cap", "unknown_tier": "unknown tier interim, unknown represented unknown, never shown as rowed, frozen or classic, an unrowed tier or material gets no invented regime", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(state_changes_contrary_to_regime_row: bool, cell_described_classic_without_evidence: bool, discovery_describes_unproduced_state: bool, tier_runs_private_decay_clock: bool, regime_inherited_from_neighbouring_tier: bool, miasma_ignores_material_flag: bool) -> Dictionary:
	var flags: Array = []
	if state_changes_contrary_to_regime_row:
		flags.append("sealed caged or off-map matter changing state contrary to its regime row")
	if cell_described_classic_without_evidence:
		flags.append("tier-by-material cell described as classic without staged evidence")
	if discovery_describes_unproduced_state:
		flags.append("discovery describing a state no material flag or regime produced")
	if tier_runs_private_decay_clock:
		flags.append("exempt tier running a private decay clock")
	if regime_inherited_from_neighbouring_tier:
		flags.append("regime inherited from a neighbouring tier by default")
	if miasma_ignores_material_flag:
		flags.append("miasma ignoring the material generates-miasma flag")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 6, "unevidenced": 8, "label": LABEL, "verify": VERIFY}
