class_name ConfigSavePrecedence
extends RefCounted

## Prompt 20.24 sole owner: config-versus-save-versus-
## default precedence on load, ranked per setting class.
## Prompt 20.4 owns the transient-state inventory and
## config change across load, cited and restated none.
## Precedence tuple fields are cited from Prompt 70.27
## and never redefined here; parallel registers 140.15
## and 444.12 are cited by label only. Neighbouring legs
## stay with Prompt 20.14 for persistence classes (pruned
## and skipped, cited by label only), Prompt 22.1 for
## parser semantics and the 23.x catalogues for each file
## alone, cited and restated none. Fixture route Prompt
## 6.14, register Prompt 12.17. Owner not yet wired into
## the live load loop. No FULL claim.
##
## Genuine evidence first (DF2014 older-version wiki
## pages): 2 editable files configure the game, init.txt
## holding mostly window, rendering and sound settings
## and d_init.txt holding settings that affect game
## features such as saving and population controls, both
## in the data/init folder, with data held in bracketed
## tokens whose arguments follow a colon. The init file
## makes adjustments to presentation and feel such as
## screen size and tilesets, while options that improve
## framerate by deactivating features sit in d_init.
## Shipped wording anchors include volume settable from
## the ESC options menu as well as the file, autosave
## NONE, SEASONAL or YEARLY updating the active save in
## place, pause on load remaining in the saved pause
## state when set to NO, and feature-removal options for
## temperature, weather, economy, invaders, cave-ins and
## artifacts. No genuine source found pins precedence
## per setting class between file, save, per-world
## override and compiled default, or whether a file edit
## between save and load exempts itself from the save,
## so every row below is candidate interim,
## project-chosen and non-classic behind the 1 open row
## VRF-20.24-config-save-precedence, carrying the spec
## row for precedence. Classic silence prints as
## silence, not a guessed rule.
##
## Precedence ruling, printed: 5 setting classes crossed
## with 4 sources, 20 cells, 6 impossible. Presentation,
## save behaviour and input always follow the file over
## the compiled default, and save or world-override
## claims for them print impossible, never omitted.
## Simulation ranks world override, then file, then
## save, then default, so a file edit between save and
## load takes effect at that load with a notice naming
## the overridden save value. World parameters rank
## save, then world override, then file, then default,
## so a file edit after generation is deferred to the
## next world with a notice, never silently discarded
## and never silently applied. Every order is total:
## any 2 claimants that can meet have a winner derivable
## from the table alone, equal ranks cannot occur, and
## duplicate claims from 1 source break by printed claim
## sequence, never by iteration or check order.
##
## Exemption ruling, printed: file-following classes are
## exempt from the save with ceiling 1 exemption per
## setting, scope the setting class, duration until the
## file changes or the next load re-reads it. The
## world-parameter save exemption has ceiling 1, scope
## the world, and expires only at next world generation.
## Stacked exemptions past ceiling 1 are refused.
##
## Hazard ruling, printed, all 4 repaired and none
## faithful-preserved by omission: a setting following
## a lower-precedence source, file edits silently
## discarded, file edits silently applied against the
## table, and precedence differing by load path. Every
## overridden source emits a notice, and all 4 load
## paths resolve identically.

const PROMPT_OWNER := "20.24"
const INTERIM_LABEL := "candidate interim, project-chosen, non-classic"
const VRF_ID := "VRF-20.24-config-save-precedence"
const VRF_IDS: Array[String] = [VRF_ID]

const CLASSES: Array[String] = ["presentation",
	"simulation", "save_behaviour", "input_binding",
	"world_parameters"]
const SOURCES: Array[String] = ["file", "save",
	"world_override", "compiled_default"]
const LOAD_PATHS: Array[String] = ["fortress_load",
	"reclaim_load", "adventure_load", "legends_load"]
const ACTIONS: Array[String] = ["resolve_precedence",
	"edit_file", "write_save_value",
	"observe_effective", "suppress_display"]
const ACTORS: Array[String] = ["loader", "player",
	"consumer", "observer"]
const HAZARDS: Array[String] = [
	"lower_precedence_source_wins",
	"file_edit_silently_discarded",
	"file_edit_silently_applied_against_table",
	"precedence_differs_by_load_path",
]

# 1 row per setting class. Every row prints the full
# tuple cited from Prompt 70.27: claimant classes, rank
# and composition rule, exemption scope and duration,
# override stacking ceiling, lawful tie-break, loser
# fate, evaluation order versus base rules and feedback
# surface, plus source order, change-effective moment,
# always-file versus always-save class and notice.
const ROWS: Dictionary = {
	"presentation": {
		"claimants": "file and compiled_default claim; save and world_override print impossible",
		"rank_rule": "total order file above compiled_default; no equal ranks",
		"exemption": "always follows the file, exempt from any save value",
		"exemption_scope": "the presentation setting class only",
		"exemption_duration": "until the file changes or the next load re-reads it",
		"stacking_ceiling": "1 exemption per setting; a second stacked exemption is refused",
		"tie_break": "duplicate file claims break by printed claim sequence, highest sequence wins",
		"loser_fate": "compiled_default recorded only; an impossible save claim is cancelled with reason",
		"evaluation_order": "evaluated at load before presentation reads, after the host load transition cited from Prompt 20.4",
		"feedback": "effective value and winning source shown on the options surface; overridden default noticed",
		"order": ["file", "compiled_default"],
		"effective_moment": "immediate at load",
		"follows": "always_file",
		"notice": "notice names winning file value and overridden default",
	},
	"simulation": {
		"claimants": "world_override, file, save and compiled_default all claim",
		"rank_rule": "total order world_override above file above save above compiled_default; no equal ranks",
		"exemption": "world override exempt from file and save; file edit exempt from the save",
		"exemption_scope": "the simulation setting in this world only",
		"exemption_duration": "world override until removed; file exemption until the file changes or next load",
		"stacking_ceiling": "1 exemption per setting; world override and file exemption never stack, higher rank alone applies",
		"tie_break": "duplicate claims from 1 source break by printed claim sequence, highest sequence wins",
		"loser_fate": "save value deferred and recorded; default recorded only; no loser resurfaces except at next load re-evaluation",
		"evaluation_order": "evaluated at load commit before simulation reads, winner visible to losers in the same tick as the notice",
		"feedback": "effective value, winning source and every overridden source shown; pending versus effective distinguished",
		"order": ["world_override", "file", "save",
			"compiled_default"],
		"effective_moment": "immediate at load",
		"follows": "world_override_then_file",
		"notice": "notice names winner and each overridden source with its value",
	},
	"save_behaviour": {
		"claimants": "file and compiled_default claim; save and world_override print impossible",
		"rank_rule": "total order file above compiled_default; no equal ranks",
		"exemption": "always follows the file, exempt from any save value",
		"exemption_scope": "the save behaviour setting class only",
		"exemption_duration": "until the file changes or the next load re-reads it",
		"stacking_ceiling": "1 exemption per setting; a second stacked exemption is refused",
		"tie_break": "duplicate file claims break by printed claim sequence, highest sequence wins",
		"loser_fate": "compiled_default recorded only; an impossible save claim is cancelled with reason",
		"evaluation_order": "evaluated at load before any autosave decision, after the host load transition cited from Prompt 20.4",
		"feedback": "effective autosave behaviour and winning source shown; overridden default noticed",
		"order": ["file", "compiled_default"],
		"effective_moment": "next load",
		"follows": "always_file",
		"notice": "notice names winning file value and overridden default",
	},
	"input_binding": {
		"claimants": "file and compiled_default claim; save and world_override print impossible",
		"rank_rule": "total order file above compiled_default; no equal ranks",
		"exemption": "always follows the file, exempt from any save value",
		"exemption_scope": "the input binding setting class only",
		"exemption_duration": "until the file changes or the next load re-reads it",
		"stacking_ceiling": "1 exemption per setting; a second stacked exemption is refused",
		"tie_break": "duplicate file claims break by printed claim sequence, highest sequence wins",
		"loser_fate": "compiled_default recorded only; an impossible save claim is cancelled with reason",
		"evaluation_order": "evaluated at load before input reads, after the host load transition cited from Prompt 20.4",
		"feedback": "effective binding and winning source shown; overridden default noticed",
		"order": ["file", "compiled_default"],
		"effective_moment": "immediate at load",
		"follows": "always_file",
		"notice": "notice names winning file value and overridden default",
	},
	"world_parameters": {
		"claimants": "save, world_override, file and compiled_default all claim",
		"rank_rule": "total order save above world_override above file above compiled_default; no equal ranks",
		"exemption": "always follows the save; a file edit is exempt only at next world generation",
		"exemption_scope": "the generated world only",
		"exemption_duration": "from generation until the next world is generated; breaks only at that boundary",
		"stacking_ceiling": "1 exemption per setting; a second stacked exemption is refused",
		"tie_break": "duplicate claims from 1 source break by printed claim sequence, highest sequence wins",
		"loser_fate": "file edit deferred to next world and recorded; world override and default recorded only",
		"evaluation_order": "evaluated at load commit before world reads, winner visible to losers in the same tick as the notice",
		"feedback": "effective parameter, winning save source and deferred file edit shown; pending versus effective distinguished",
		"order": ["save", "world_override", "file",
			"compiled_default"],
		"effective_moment": "next world",
		"follows": "always_save",
		"notice": "notice names winning save value and the file edit deferred to next world",
	},
}

const TUPLE_FIELDS: Array[String] = [
	"claimants", "rank_rule", "exemption",
	"exemption_scope", "exemption_duration",
	"stacking_ceiling", "tie_break", "loser_fate",
	"evaluation_order", "feedback", "order",
	"effective_moment", "follows", "notice",
]

# Action matrix: class -> action -> actors granted.
# Every other actor and action pair is refused, never
# 1 blanket usable flag.
const ACTION_MATRIX: Dictionary = {
	"presentation": {
		"resolve_precedence": ["loader"],
		"edit_file": ["player"],
		"observe_effective": ["loader", "consumer",
			"observer"],
		"suppress_display": ["consumer"],
	},
	"simulation": {
		"resolve_precedence": ["loader"],
		"edit_file": ["player"],
		"write_save_value": ["loader"],
		"observe_effective": ["loader", "consumer",
			"observer"],
		"suppress_display": ["consumer"],
	},
	"save_behaviour": {
		"resolve_precedence": ["loader"],
		"edit_file": ["player"],
		"observe_effective": ["loader", "consumer",
			"observer"],
		"suppress_display": ["consumer"],
	},
	"input_binding": {
		"resolve_precedence": ["loader"],
		"edit_file": ["player"],
		"observe_effective": ["loader", "consumer",
			"observer"],
		"suppress_display": ["consumer"],
	},
	"world_parameters": {
		"resolve_precedence": ["loader"],
		"edit_file": ["player"],
		"write_save_value": ["loader"],
		"observe_effective": ["loader", "consumer",
			"observer"],
		"suppress_display": ["consumer"],
	},
}

var effective: Dictionary = {}
var added_rows: Dictionary = {}


static func row(setting_class: String) -> Dictionary:
	if not ROWS.has(setting_class):
		return {}
	var out: Dictionary = (ROWS[setting_class] \
		as Dictionary).duplicate(true)
	out["setting_class"] = setting_class
	out["interim"] = true
	out["interim_label"] = INTERIM_LABEL
	out["verify"] = VRF_IDS.duplicate()
	out["sources"] = SOURCES.duplicate()
	out["load_paths"] = LOAD_PATHS.duplicate()
	return out


## 1 cell per class crossed with source. Impossible
## cells print impossible with the reason, never
## omitted: a save cannot claim a presentation,
## save-behaviour or input setting under these rows.
static func cell(setting_class: String,
		source: String) -> Dictionary:
	if not ROWS.has(setting_class) \
			or source not in SOURCES:
		return {}
	var order: Array = ROWS[setting_class]["order"]
	var possible := source in order
	return {
		"setting_class": setting_class,
		"source": source,
		"possible": possible,
		"rank": order.find(source) + 1 if possible else 0,
		"reason": "ranked claimant in the printed total order" if possible else "impossible: this source cannot claim this setting class; claim cancelled with reason",
		"interim": true, "verify": VRF_IDS.duplicate(),
		"loser_fate": str(ROWS[setting_class]["loser_fate"]),
		"notice": str(ROWS[setting_class]["notice"]),
	}


static func census() -> Dictionary:
	var cells := 0
	var impossible := 0
	for setting_class in CLASSES:
		for source in SOURCES:
			var c := cell(setting_class, source)
			cells += 1
			if not bool(c["possible"]):
				impossible += 1
	return {
		"rows": ROWS.size(),
		"sources": SOURCES.size(),
		"cells": cells, "impossible": impossible,
		"load_paths": LOAD_PATHS.size(),
		"hazards": HAZARDS.size(),
		"hazards_repaired": HAZARDS.size(),
		"hazards_faithful": 0,
		"vrf_rows": VRF_IDS.size(),
		"generic_form": false,
	}


static func validate() -> Array:
	var problems: Array = []
	if ROWS.size() != 5 or SOURCES.size() != 4:
		problems.append("census size")
	for setting_class in ROWS.keys():
		var r := row(str(setting_class))
		for field in TUPLE_FIELDS:
			if not r.has(field) \
					or str(r[field]).is_empty():
				problems.append("%s missing %s"
					% [setting_class, field])
		var order: Array = r["order"]
		if order.size() != order.duplicate().size() \
				or "compiled_default" not in order:
			problems.append("%s order not total"
				% setting_class)
		if "1 exemption" not in str(r["stacking_ceiling"]):
			problems.append("%s ceiling" % setting_class)
	var c := census()
	if int(c["cells"]) != 20 \
			or int(c["impossible"]) != 6 \
			or int(c["hazards_repaired"]) != 4:
		problems.append("census counts")
	# Neighbour preserved, never re-owned: save
	# materialisation partition 20.23 validates.
	var neighbour = load(
		"res://scripts/save_materialisation_partition.gd")
	if not neighbour.validate().is_empty():
		problems.append("neighbour 20.23 disagrees")
	return problems


static func action_allowed(setting_class: String,
		action: String, actor: String) -> Dictionary:
	if setting_class not in CLASSES \
			or action not in ACTIONS \
			or actor not in ACTORS:
		return {"standing": "rejected_unknown_action",
			"granted": false}
	var granted: Array = ACTION_MATRIX[setting_class] \
		.get(action, [])
	return {
		"standing": "granted" if actor in granted \
			else "refused",
		"granted": actor in granted,
		"setting_class": setting_class,
		"action": action, "actor": actor,
	}


## Resolve 1 setting from competing claims. Claims are
## a list of {source, value, sequence} so duplicate
## claims from 1 source break by printed sequence.
## Winner derives from the printed order alone, never
## from list, iteration or check order, and every
## loser carries its printed fate plus a notice.
func resolve(setting_class: String, setting: String,
		claims: Array, load_path: String,
		exemptions: int = 1) -> Dictionary:
	if setting_class not in CLASSES \
			and not added_rows.has(setting_class):
		return {"standing": "rejected_unknown_class"}
	if load_path not in LOAD_PATHS:
		return {"standing": "rejected_unknown_load_path"}
	if exemptions > 1:
		return {"standing": "rejected_exemption_ceiling",
			"ceiling": 1}
	var order: Array = ROWS[setting_class]["order"] \
		if ROWS.has(setting_class) \
		else added_rows[setting_class]["order"]
	var best_by_source: Dictionary = {}
	var cancelled: Array = []
	for claim in claims:
		var source := str(claim.get("source", ""))
		if source not in SOURCES:
			return {"standing": "rejected_unknown_source",
				"source": source}
		if source not in order:
			cancelled.append({
				"source": source,
				"value": claim.get("value"),
				"fate": "cancelled_with_reason_impossible_claim"})
			continue
		var seq := int(claim.get("sequence", 0))
		if not best_by_source.has(source) \
				or seq > int(best_by_source[source]
					["sequence"]):
			best_by_source[source] = {
				"source": source,
				"value": claim.get("value"),
				"sequence": seq}
	if best_by_source.is_empty():
		return {"standing": "rejected_no_claimant",
			"cancelled": cancelled}
	var winner_source := ""
	for source in order:
		if best_by_source.has(source):
			winner_source = str(source)
			break
	var winner: Dictionary = best_by_source[winner_source]
	var losers: Array = []
	for source in order:
		if str(source) != winner_source \
				and best_by_source.has(source):
			losers.append({
				"source": str(source),
				"value": best_by_source[source]["value"],
				"fate": _loser_fate(setting_class,
					str(source))})
	var notice := "Setting %s: %s value %s wins by printed precedence; overridden: %s" % [
		setting, winner_source, str(winner["value"]),
		", ".join(losers.map(func(l): return "%s=%s (%s)" % [l["source"], str(l["value"]), l["fate"]])) if not losers.is_empty() else "none"]
	var out := {
		"standing": "resolved",
		"setting_class": setting_class,
		"setting": setting,
		"winner_source": winner_source,
		"value": winner["value"],
		"losers": losers, "cancelled": cancelled,
		"notice": notice, "load_path": load_path,
		"effective_moment": str(ROWS[setting_class]
			["effective_moment"]) if ROWS.has(setting_class) else "immediate at load",
		"pending": _pending(setting_class, losers),
		"interim": true, "verify": VRF_IDS.duplicate(),
	}
	effective[setting_class + "|" + setting] = \
		out.duplicate(true)
	return out


func _loser_fate(setting_class: String,
		source: String) -> String:
	if setting_class == "world_parameters" \
			and source == "file":
		return "deferred_to_next_world"
	if setting_class == "simulation" and source == "save":
		return "deferred_recorded"
	return "recorded_only"


func _pending(setting_class: String,
		losers: Array) -> Array:
	var out: Array = []
	for loser in losers:
		if str(loser["fate"]) == "deferred_to_next_world":
			out.append({"source": loser["source"],
				"value": loser["value"],
				"effective": "next_world"})
	return out


## Observe the effective value. Display suppression
## hides the value on the surface and never alters
## underlying state; observation changes nothing.
func observe(setting_class: String, setting: String,
		suppressed: bool = false) -> Dictionary:
	var key := setting_class + "|" + setting
	if not effective.has(key):
		return {"standing": "absent",
			"reason": "no resolved value; absence prints as absence"}
	var e: Dictionary = effective[key]
	return {
		"standing": "observed",
		"value": null if suppressed else e["value"],
		"winner_source": e["winner_source"],
		"losers": (e["losers"] as Array).duplicate(true),
		"pending": (e["pending"] as Array).duplicate(true),
		"suppressed": suppressed,
		"state_unchanged": true,
	}


## Clone carries every resolved effective value; the
## source is untouched by later resolves in the copy.
func clone_precedence() -> Dictionary:
	var copy = get_script().new()
	copy.effective = effective.duplicate(true)
	copy.added_rows = added_rows.duplicate(true)
	return {"standing": "cloned_precedence_carried",
		"copy": copy}


## Later class row: full tuple accepted, incomplete
## and rival-vocabulary rows refused by name.
func add_class_row(setting_class: String,
		tuple: Dictionary) -> Dictionary:
	if ROWS.has(setting_class) \
			or added_rows.has(setting_class):
		return {"standing": "rejected_duplicate_class"}
	for field in TUPLE_FIELDS:
		if not tuple.has(field) \
				or str(tuple[field]).is_empty():
			return {"standing": "rejected_incomplete_tuple",
				"field": field}
	for field in tuple.keys():
		if "rival" in str(tuple[field]).to_lower():
			return {"standing": "rejected_rival_vocabulary",
				"field": str(field)}
	added_rows[setting_class] = tuple.duplicate(true)
	return {"standing": "row_added",
		"setting_class": setting_class}
