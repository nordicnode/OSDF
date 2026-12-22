class_name PanelFactProvenance
extends RefCounted

## Prompt 16.7 sole owner: panel fact provenance and
## supersession (extends 16.5) -- the provenance table only
## (source classes per panel fact class, rendering
## distinction, supersession/contradiction, entitlement
## boundary). Distinct file/class from Prompt 16
## InspectionModes (inspection_modes.gd), Prompt 16.1
## ViewModeActions (view_mode_actions.gd), Prompt 16.2
## nearest-creature selection (also inspection_modes.gd),
## Prompt 16.3 BuildingContents (building_contents.gd),
## Prompt 16.4 ViewCreatureSubviews
## (view_creature_subviews.gd), Prompt 16.5
## ViewUnitDisclosure (view_unit_disclosure.gd) and Prompt
## 16.6 PanelSubjectInvalidation
## (panel_subject_invalidation.gd), whose owners stay
## untouched and are re-validated preserved in the gate; no
## earlier panel-fact provenance owner existed
## (look_panel_provenance_forms.gd and report_provenance.gd
## are look-panel/report form owners, not this table).
## Cited never restated: panel entitlement 16.5, panel
## invalidation 16.6, legends knowledge schema 63.14,
## rumour grades 70.6, monochrome rendering 5.7, fixture
## contract 6.14. No rival panel, rumour or
## knowledge-schema register is created. Staged legs run
## only through Prompt 6.14 (knowledge state, negative
## assertions, fixture worlds outside data/save, never
## listed in Start Playing, never writing gamelog, legends
## or records, cleanup per Check, leak is Reject).
## PARTIAL naming the 1 open row
## VRF-16.7-panel-provenance (owner Prompt 16.7, type
## EVIDENCE, deadline before consumers rely on this
## insert): no quoted genuine 0.47.05 pin per row yet,
## every interim ruling below is candidate, project-chosen
## and non-classic, strings are unpinned, and while the
## row is open this prompt and its consumers report
## PARTIAL naming it, never pass. The 1 pinned classic leg
## is the thought surface recency framing (see
## THOUGHT_RECENCY); it is an as-of form, not provenance.
## Owner not yet wired into any live panel.

const PROMPT_OWNER := "16.7"
const INTERIM_LABEL := "candidate, interim, project-chosen, non-classic"
const VRF_ID := "VRF-16.7-panel-provenance"
const VRF_IDS: Array[String] = [VRF_ID]
const FACT_CLASSES: Array[String] = ["thoughts", "wounds",
	"age", "preferences", "relationships", "alias_facts"]
const SOURCE_CLASSES: Array[String] = ["directly_observed",
	"reported", "rumoured", "inferred"]
# Possible source classes per fact class, interim: thoughts
# are never directly observed (a unit reports them, or
# behaviour supports an inference), and an alias fact is
# never directly observed as true identity on the panel
# (revelation/entitlement stay cited 16.5). No fact class
# here can only ever be observed, so none inherits a
# printed observed-only ruling; the 3 impossible cells
# (thoughts/alias x directly_observed, thoughts x
# rumoured) print impossible rather than borrowing
# provenance machinery they never use.
const POSSIBLE_SOURCES := {
	"thoughts": ["reported", "inferred"],
	"wounds": ["directly_observed", "reported",
		"rumoured", "inferred"],
	"age": ["directly_observed", "reported", "rumoured",
		"inferred"],
	"preferences": ["directly_observed", "reported",
		"rumoured", "inferred"],
	"relationships": ["directly_observed", "reported",
		"rumoured", "inferred"],
	"alias_facts": ["reported", "rumoured", "inferred"],
}
# Rendering distinction, interim strings unpinned: every
# fact class renders a visible text source label, so
# rumour and observation are never indistinguishable and
# no printed no-distinction ruling is needed. The label
# is text, survives monochrome rendering citing Prompt
# 5.7, and never depends on colour alone; no tooltip,
# ordering or row-presence side-channel restores a
# distinction beyond the printed label.
const SOURCE_LABELS := {
	"directly_observed": "[observed] ",
	"reported": "[reported] ",
	"rumoured": "[rumoured] ",
	"inferred": "[inferred] ",
}
const RENDERING := {
	"thoughts": "visible_source_label",
	"wounds": "visible_source_label",
	"age": "visible_source_label",
	"preferences": "visible_source_label",
	"relationships": "visible_source_label",
	"alias_facts": "visible_source_label",
}
# Pinned classic leg: thought recency framing is an as-of
# form, preserved exactly once, never dropped, duplicated
# or treated as provenance.
const THOUGHT_RECENCY := {
	"examples": ["Within the last season", "dwelling on",
		"remembering"],
	"is_provenance": false,
	"preserved": true,
	"duplicated": false,
}
# Supersession precedence, interim: direct observation
# outranks a report, a report outranks an inference, an
# inference outranks a rumour (rumour strength grades
# themselves stay cited 70.6, never restated). A newer
# form of equal rank supersedes an older one, which also
# covers the underlying fact changing after observation
# (newer observed healthy supersedes older observed
# wounded). A lower-rank or older incoming form never
# overwrites the current form. The superseded form stays
# visible only as marked history with its own as-of
# moment, never as simultaneous current fact, and panel
# history the player already acted on is never silently
# rewritten.
const SOURCE_RANK := {"directly_observed": 4,
	"reported": 3, "inferred": 2, "rumoured": 1}
const SUPERSESSION_STATES: Array[String] = ["current",
	"superseded_history", "contradicted_not_current",
	"absent_unentitled"]
# Entitlement boundary, interim citing Prompt 16.5: the
# label names the source class only, never the hidden
# source identity; inference inputs print in general
# terms only, never the hidden inputs, so an inferred
# preference cannot become a summary oracle for hidden
# thoughts or traits; an unentitled fact renders no row
# and no provenance label at all.
const INFERENCE_INPUT_TERMS := {
	"thoughts": "observed behaviour in general terms",
	"wounds": "visible signs in general terms",
	"age": "appearance in general terms",
	"preferences": "observed choices in general terms",
	"relationships": "observed association in general terms",
	"alias_facts": "public conduct in general terms",
}
const FIXTURE_LEGS: Array[String] = [
	"rumoured_wound_then_observed_healthy",
	"inferred_preference_hidden_inputs",
	"newer_report_contradicts_older",
	"rumour_after_observation",
	"unentitled_fact_absent"]


static func possible(fact_class: String,
		source_class: String) -> bool:
	return source_class in POSSIBLE_SOURCES.get(
		fact_class, [])


static func fact_record(fact_class: String,
		source_class: String, value: String, as_of: int,
		entitled: bool, recency: String = "") -> Dictionary:
	# Prompt 6.14 assertable surface. Hidden source identity
	# and hidden inference inputs are never fields here:
	# only the source class and general input terms print.
	return {"fact_class": fact_class,
		"source_class": source_class,
		"possible": possible(fact_class, source_class),
		"value": value, "as_of": as_of,
		"entitled": entitled,
		"recency_framing": recency,
		"recency_is_provenance": false,
		"source_label": str(SOURCE_LABELS.get(
			source_class, "")),
		"rendering": str(RENDERING.get(fact_class, "")),
		"hidden_source_shown": false,
		"hidden_inputs_shown": false,
		"inference_inputs_general": str(
			INFERENCE_INPUT_TERMS.get(fact_class, ""))
			if source_class == "inferred" else "",
		"supersession_state": "current" if entitled
			else "absent_unentitled",
		"entitlement_cited": "16.5",
		"rumour_grades_cited": "70.6",
		"knowledge_schema_cited": "63.14",
		"monochrome_cited": "5.7",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func render_row(record: Dictionary) -> String:
	# Unentitled or impossible facts render no row and no
	# label. Entitled rows carry the text source label;
	# thought recency framing prints exactly once after
	# the label, preserved and never duplicated.
	if not bool(record.get("entitled", false)) \
			or not bool(record.get("possible", false)):
		return ""
	var row := str(record["source_label"]) \
		+ str(record["value"])
	var recency := str(record.get("recency_framing", ""))
	if str(record["fact_class"]) == "thoughts" \
			and not recency.is_empty() \
			and not row.contains(recency):
		row += " (" + recency + ")"
	return row


static func supersede(current: Dictionary,
		incoming: Dictionary) -> Dictionary:
	# One current form only. Higher rank wins, equal rank
	# newer as-of wins (including fact changed after
	# observation); otherwise the current form stands and
	# the incoming form is contradicted history. Both
	# forms keep their own as-of moments.
	var cur_rank := int(SOURCE_RANK.get(
		str(current["source_class"]), 0))
	var inc_rank := int(SOURCE_RANK.get(
		str(incoming["source_class"]), 0))
	var incoming_wins := inc_rank > cur_rank or (
		inc_rank == cur_rank
		and int(incoming["as_of"]) > int(current["as_of"]))
	var winner := incoming.duplicate(true) \
		if incoming_wins else current.duplicate(true)
	var loser := current.duplicate(true) \
		if incoming_wins else incoming.duplicate(true)
	winner["supersession_state"] = "current"
	loser["supersession_state"] = "superseded_history" \
		if incoming_wins else "contradicted_not_current"
	return {"current": winner, "history": [loser],
		"simultaneous_current_forms": 1,
		"history_rewritten": false,
		"current_row": render_row(winner),
		"history_row": render_row(loser)
			+ " (superseded, as of %d)" % int(loser["as_of"])
			if incoming_wins else render_row(loser)
			+ " (contradicted, as of %d)"
				% int(loser["as_of"]),
		"interim": true, "verify": [VRF_ID]}


static func fixture_legs() -> Array:
	# Prompt 6.14 fixture legs for the Check, descriptors
	# only. Negative assertions name the hidden source and
	# hidden input strings that must not appear on the
	# panel, in the gamelog, legends or records.
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"knowledge_state_block": true,
			"negative_assertions": [
				"hidden source identity on panel",
				"hidden inference input on panel",
				"rumoured fact rendered as observed",
				"simultaneous incompatible current forms",
				"provenance label for unentitled fact"],
			"outside_data_save": true,
			"listed_in_start_playing": false,
			"writes_gamelog_legends_records": false,
			"cleanup": "remove fixture world; play save, " \
				+ "legends, gamelog and RNG unchanged",
			"status": "PARTIAL-until-staged-genuine",
			"verify": [VRF_ID]})
	return legs


static func census() -> Dictionary:
	var possible_cells := 0
	for fact_class in FACT_CLASSES:
		for source_class in SOURCE_CLASSES:
			if possible(fact_class, source_class):
				possible_cells += 1
	var distinguished := 0
	for fact_class in FACT_CLASSES:
		if str(RENDERING[fact_class]) \
				== "visible_source_label":
			distinguished += 1
	return {"fact_classes": FACT_CLASSES.size(),
		"source_classes": SOURCE_CLASSES.size(),
		"cells": FACT_CLASSES.size() * SOURCE_CLASSES.size(),
		"possible_cells": possible_cells,
		"impossible_cells": FACT_CLASSES.size()
			* SOURCE_CLASSES.size() - possible_cells,
		"distinguished_classes": distinguished,
		"supersession_pairs": SOURCE_CLASSES.size()
			* SOURCE_CLASSES.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size()}


static func validate() -> Array:
	var errs: Array = []
	if FACT_CLASSES.size() != 6 \
			or SOURCE_CLASSES.size() != 4:
		errs.append("table shape")
	var c := census()
	if int(c["cells"]) != 24 \
			or int(c["possible_cells"]) != 21 \
			or int(c["impossible_cells"]) != 3 \
			or int(c["distinguished_classes"]) != 6:
		errs.append("census " + str(c))
	# Impossible cells exact; every class has a source.
	if possible("thoughts", "directly_observed") \
			or possible("thoughts", "rumoured") \
			or possible("alias_facts", "directly_observed"):
		errs.append("impossible cells")
	for fact_class in FACT_CLASSES:
		if (POSSIBLE_SOURCES[fact_class] as Array).is_empty():
			errs.append("no source " + fact_class)
	# Labels distinct per source, text not colour alone;
	# rumour never renders as observed.
	var labels := {}
	for source_class in SOURCE_CLASSES:
		var label := str(SOURCE_LABELS[source_class])
		if label.is_empty() or labels.has(label):
			errs.append("label " + source_class)
		labels[label] = true
	var rumour := fact_record("wounds", "rumoured",
		"wounded", 100, true)
	if not render_row(rumour).begins_with("[rumoured] ") \
			or render_row(rumour).contains("[observed]"):
		errs.append("rumour renders observed")
	# Thought recency preserved exactly once, not provenance.
	var thought := fact_record("thoughts", "reported",
		"dwelling on a loss", 200, true,
		"Within the last season")
	var trow := render_row(thought)
	if trow.count("Within the last season") != 1 \
			or bool(THOUGHT_RECENCY["is_provenance"]) \
			or not bool(THOUGHT_RECENCY["preserved"]):
		errs.append("thought recency")
	# Supersession: observation beats rumour, newer report
	# beats older, rumour after observation loses, newer
	# observed (fact changed) beats older observed.
	var healthy := fact_record("wounds",
		"directly_observed", "healthy", 300, true)
	var s1 := supersede(rumour, healthy)
	if str(s1["current"]["value"]) != "healthy" \
			or str(s1["history"][0]["value"]) != "wounded" \
			or int(s1["simultaneous_current_forms"]) != 1 \
			or bool(s1["history_rewritten"]):
		errs.append("rumour then observed")
	var old_rep := fact_record("age", "reported",
		"age 40", 100, true)
	var new_rep := fact_record("age", "reported",
		"age 41", 200, true)
	if str(supersede(old_rep, new_rep)["current"]["value"]) \
			!= "age 41":
		errs.append("newer report")
	var late_rumour := fact_record("wounds", "rumoured",
		"wounded again", 400, true)
	var s3 := supersede(healthy, late_rumour)
	if str(s3["current"]["value"]) != "healthy" \
			or str(s3["history"][0][
				"supersession_state"]) \
				!= "contradicted_not_current":
		errs.append("rumour after observation")
	var wounded_obs := fact_record("wounds",
		"directly_observed", "wounded", 100, true)
	if str(supersede(wounded_obs, healthy)[
			"current"]["value"]) != "healthy":
		errs.append("fact changed after observation")
	# Entitlement: unentitled renders nothing, hidden source
	# and inputs never shown, inference terms general only.
	var unentitled := fact_record("alias_facts",
		"rumoured", "true name", 100, false)
	if not render_row(unentitled).is_empty():
		errs.append("unentitled row")
	var inferred := fact_record("preferences", "inferred",
		"likes plump helmets", 100, true)
	if bool(inferred["hidden_source_shown"]) \
			or bool(inferred["hidden_inputs_shown"]) \
			or str(inferred["inference_inputs_general"]) \
				!= "observed choices in general terms":
		errs.append("inference leak")
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs
