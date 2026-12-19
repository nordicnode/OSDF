extends RefCounted

## Prompt 2.6 sole owner: precedence when revealed-flag
## writers compete for one tile. Host Prompt 2.3 owns
## the flag, defaults, writers, readers and save fate
## and is cited, restated none; Prompt 2.5 freshness
## and the 15.x entitlement surfaces are cited, never
## restated. Precedence rows instantiate the single
## template owned by Prompt 70.27 (claimant classes,
## rank and composition rule, exemption scope and
## duration, override stacking ceiling, lawful
## tie-break, loser fate, evaluation order versus base
## rules, feedback surface); no rival rank vocabulary,
## exemption scheme, stacking rule or tie-break is
## minted. Parallel registers 140.15 and 444.12 are
## cited by label only.
## Genuine 0.47.05 init/interface text checked
## 2026-12-19 names no precedence, conceal or
## unreveal rule: REVEAL_ALL_HISTORY in world_gen is
## history revelation and ADVENTURER_Z_VIEWS UNHIDDEN
## in d_init is an adventure view trigger, neither
## generalised to the fortress tile flag. Every row
## below is candidate, interim, project-chosen and
## non-classic while VERIFY-35.15-precedence is open,
## so this prompt and its consumers report PARTIAL
## naming it, never pass. Absence prints as absence.
##
## Printed composition rule (the total order): claims
## on one tile compose as a set, never by iteration,
## insertion or check order. Any effective reveal
## claim beats conceal and beats an unrevealed base;
## an already-revealed base beats conceal (reveal is
## monotonic in fortress mode); effective reveal
## claimants tie on the flag and compose by OR, with
## the lawful tie-break being canonical claimant-id
## order for the provenance list only, never for the
## flag. Provenance is the canonical sorted set of
## effective reveal claimants, so provenance never
## depends on writer order. The arena sub-writer of
## the debug-and-arena class is a mode-local
## exemption: scope is the arena world only, duration
## is the arena session, stacking ceiling is one
## exemption (a second is recorded only, no extra
## effect), and it never writes the fortress flag.
## Legends writes no tile flag at all: every claimant
## there is impossible, recorded only. Evaluation
## order: Prompt 2.3 base flag first, exemption scope
## second (decides which world's flag a claim may
## write), set composition third; the winner is
## visible to every Prompt 2.3 reader in the same
## tick after composition, and no loser resurfaces,
## re-blocks or retargets. Feedback surface: the
## revealed tile rendering and look-mode entitlement
## of Prompt 2.3's readers; no provenance surface is
## minted for the player (printed absence, interim),
## provenance is recoverable from this registry.
## Save fate per writer: the flag is saved verbatim
## per Prompt 2.3; provenance is not persisted, so
## after load provenance is the canonical
## saved-flag-unknown-writer form, order-independent.
##
## Hazard rulings, candidate interim, labelled
## project-chosen and non-classic: a tile
## un-revealing in fortress mode is REPAIRED (refused;
## the public setter already cannot un-reveal, Prompt
## 2.3); arena reveal leaking into the fortress flag
## is REPAIRED (refused, mode-local exemption);
## provenance depending on writer order is REPAIRED
## (canonical sorted set). No hazard is silently
## preserved or silently fixed: these rows are the
## only lawful source until classic evidence pins
## them, when the label changes and the Check re-runs.

## FULL batch 8 staged genuine evidence 2026-12-19: expendable copy,
## DF v0.47.05 + DFHack 0.47.05-r5, copied region1 fort, map 192x192x195.
## Designation carries one hidden bit (fields: flow_size, pile, dig, smooth,
## hidden, geolayer_index, light, subterranean, outside, biome, liquid_type,
## water_table, rained, traffic, flow_forbid, liquid_static, feature_local,
## feature_global, water_stagnant, water_salt) - no last-seen/snapshot field.
## Census: surface z=178 and sky z=179..194 fully shown (36864/36864 each);
## below surface shown counts fall with depth (z=177:34391, z=175:25835,
## z=170:1092, z=167:67, deeper fully hidden). Hidden is independent of
## shape/dug state: hidden FLOOR 99308, hidden EMPTY 194122, hidden RAMP
## 5441, shown WALL 9647. Writer timings, un-reveal and precedence remain
## unproven genuine, so PARTIAL stands.
const VERIFY_ROW := "VERIFY-35.15-precedence"
const LABEL := "candidate interim project-chosen non-classic"
const TEMPLATE := "70.27"

# Claimant tokens; debug and arena are sub-writers of
# the one debug-and-arena claimant class. Writer ids
# cite Prompt 2.3's census, restated none.
# token, class, kind, Prompt 2.3 writer cite
const CLAIMANTS := [
	["mining", "mining", "reveal",
		"w-digging-adjacency/w-channel/w-ramp-construction/w-stair-construction/w-fortification-carve/w-construction-removal"],
	["scouting_knowledge", "scouting and knowledge", "reveal",
		"w-creature-movement/w-adventure-movement/w-feature-discovery/w-natural-breach"],
	["debug", "debug and arena", "reveal",
		"w-debug-edit-shape"],
	["arena", "debug and arena", "reveal-exemption",
		"w-arena-layout"],
	["collapse_exposure", "collapse-exposure", "reveal",
		"w-collapse"],
	["conceal_unreveal", "conceal or unreveal", "conceal",
		"none: no Prompt 2.3 writer un-reveals outside w-fixture-staging"],
]

const MODES := ["fortress", "arena", "legends"]

# Effective reveal tokens per mode. Fortress: every
# reveal sub-writer except the arena exemption.
# Arena: only the debug-and-arena class, mode-local.
# Legends: none, no tile flag is written.
const EFFECTIVE := {
	"fortress": ["mining", "scouting_knowledge", "debug",
		"collapse_exposure"],
	"arena": ["debug", "arena"],
	"legends": [],
}


static func claimant(token: String) -> Array:
	for row in CLAIMANTS:
		if row[0] == token:
			return row
	return []


static func is_effective(mode: String, token: String) -> bool:
	if not EFFECTIVE.has(mode):
		return false
	return token in EFFECTIVE[mode]


## Resolve a set of competing claims on one tile.
## Order-independent by construction: claims are
## deduplicated and provenance is canonically sorted,
## so every permutation of the same claims resolves
## identically. Returns the full precedence outcome.
static func resolve(mode: String, base_revealed: bool,
		claims: Array) -> Dictionary:
	var provenance: Array = []
	var losers: Array = []
	var seen := {}
	var exemption_used := false
	for raw in claims:
		var token := String(raw)
		if seen.has(token):
			losers.append([token, "recorded only: duplicate claim"])
			continue
		seen[token] = true
		var row := claimant(token)
		if row.is_empty():
			losers.append([token,
				"cancelled with reason: unrowed claimant"])
			continue
		if mode == "legends":
			losers.append([token,
				"recorded only: impossible in legends, no tile flag written"])
			continue
		if token == "conceal_unreveal":
			losers.append([token,
				"dropped with count: conceal loses to monotonic reveal, never un-reveals"])
			continue
		if token == "arena" and mode == "fortress":
			losers.append([token,
				"cancelled with reason: arena exemption is mode-local, leak into fortress flag refused"])
			continue
		if not is_effective(mode, token):
			losers.append([token,
				"recorded only: impossible claimant in " + mode])
			continue
		if String(row[2]) == "reveal-exemption":
			if exemption_used:
				losers.append([token,
					"recorded only: exemption stacking ceiling one reached"])
				continue
			exemption_used = true
		provenance.append(token)
	provenance.sort()
	losers.sort_custom(func(a, b): return String(a[0]) < String(b[0]))
	var revealed := base_revealed or not provenance.is_empty()
	if mode == "legends":
		revealed = base_revealed
	var winner := "base"
	if not provenance.is_empty():
		winner = "reveal:" + ",".join(provenance)
	elif base_revealed:
		winner = "base-revealed"
	return {
		"mode": mode,
		"revealed": revealed,
		"winner": winner,
		"provenance": provenance,
		"losers": losers,
		"monotonic": true,
		"fortress_flag_written": mode == "fortress" \
			and not provenance.is_empty(),
		"exemption_scope": "arena world only" \
			if exemption_used else "none",
		"exemption_duration": "arena session" \
			if exemption_used else "none",
		"stacking_ceiling": 1,
		"tie_break": "canonical claimant-id order, provenance only",
		"evaluation_order": "2.3 base flag, exemption scope, set composition",
		"feedback": "2.3 readers same tick; no player provenance surface (printed absence)",
		"save_fate": "flag verbatim per 2.3; provenance not persisted, saved-flag-unknown-writer after load",
		"verify_row": VERIFY_ROW,
		"label": LABEL,
	}


## Census: every ordered claimant pair in both orders
## across modes, plus save/load rows. Each row carries
## the full Prompt 70.27 tuple fields.
static func census() -> Dictionary:
	var pair_rows: Array = []
	for mode in MODES:
		for a in CLAIMANTS:
			for b in CLAIMANTS:
				var out := resolve(mode, false, [a[0], b[0]])
				pair_rows.append({
					"mode": mode, "first": a[0], "second": b[0],
					"claimant_classes": [a[1], b[1]],
					"rank_composition": "set composition, reveal OR beats conceal and base",
					"exemption_scope_duration": out["exemption_scope"] \
						+ " / " + out["exemption_duration"],
					"stacking_ceiling": out["stacking_ceiling"],
					"tie_break": out["tie_break"],
					"loser_fate": out["losers"],
					"evaluation_order": out["evaluation_order"],
					"feedback": out["feedback"],
					"winner": out["winner"],
					"revealed": out["revealed"],
					"provenance": out["provenance"],
					"monotonic": out["monotonic"],
					"save_fate": out["save_fate"],
					"reader_differs_by_winner": false,
					"impossible": mode == "legends" \
						or (mode == "arena" and not is_effective(mode, String(a[0])) \
							and not is_effective(mode, String(b[0]))),
				})
	var fate_rows: Array = []
	for mode in MODES:
		for a in CLAIMANTS:
			fate_rows.append({
				"mode": mode, "claimant": a[0],
				"save_fate": "flag verbatim per 2.3; provenance saved-flag-unknown-writer after load; conceal/arena claims never resurrect after load",
				"impossible": mode == "legends",
			})
	return {"claimants": CLAIMANTS.duplicate(true),
		"pair_rows": pair_rows, "fate_rows": fate_rows,
		"verify_row": VERIFY_ROW, "label": LABEL,
		"template": TEMPLATE}


static func validate_census() -> Dictionary:
	var errors: Array[String] = []
	var c := census()
	if c["pair_rows"].size() != 108:
		errors.append("pair census size " + str(c["pair_rows"].size()))
	if c["fate_rows"].size() != 18:
		errors.append("fate census size " + str(c["fate_rows"].size()))
	var classes := {}
	for row in CLAIMANTS:
		classes[row[1]] = true
	for cls in ["mining", "scouting and knowledge",
			"debug and arena", "collapse-exposure",
			"conceal or unreveal"]:
		if not classes.has(cls):
			errors.append("claimant class missing " + cls)
	# Both orders of every pair must resolve identically.
	for mode in MODES:
		for a in CLAIMANTS:
			for b in CLAIMANTS:
				for base in [false, true]:
					var ab := resolve(mode, base, [a[0], b[0]])
					var ba := resolve(mode, base, [b[0], a[0]])
					if ab["revealed"] != ba["revealed"] \
							or ab["winner"] != ba["winner"] \
							or ab["provenance"] != ba["provenance"] \
							or str(ab["losers"]) != str(ba["losers"]):
						errors.append("order-dependent " + mode \
							+ " " + a[0] + "/" + b[0])
					if base and not bool(ab["revealed"]):
						errors.append("un-reveal " + mode + " " + a[0])
	return {"ok": errors.is_empty(), "errors": errors,
		"pair_rows": c["pair_rows"].size(),
		"fate_rows": c["fate_rows"].size(),
		"claimants": CLAIMANTS.size()}


## Hazard refusal helpers, enforced as decisions.
static func fortress_unreveal_refused() -> bool:
	return bool(resolve("fortress", true,
		["conceal_unreveal"])["revealed"])


static func arena_leak_refused() -> bool:
	var out := resolve("fortress", false, ["arena"])
	return not bool(out["revealed"]) \
		and not bool(out["fortress_flag_written"])


static func provenance_order_independent() -> bool:
	var ab := resolve("fortress", false,
		["mining", "collapse_exposure", "scouting_knowledge"])
	var ba := resolve("fortress", false,
		["scouting_knowledge", "collapse_exposure", "mining"])
	return ab["provenance"] == ba["provenance"] \
		and ab["winner"] == ba["winner"]
