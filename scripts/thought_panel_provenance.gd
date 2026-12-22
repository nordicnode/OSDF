class_name ThoughtPanelProvenance
extends RefCounted

## Prompt 16.9 sole owner: thought-panel provenance,
## visibility by unit class and alias-leak guarding --
## the thought-visibility table only (whose thoughts
## are readable, at what memory depth and staleness,
## through which channel, and what an alias withholds).
## Distinct file/class from Prompt 16 InspectionModes
## (inspection_modes.gd), Prompt 16.1 ViewModeActions
## (view_mode_actions.gd), Prompt 16.2 nearest-creature
## selection (also inspection_modes.gd), Prompt 16.3
## BuildingContents (building_contents.gd), Prompt 16.4
## ViewCreatureSubviews (view_creature_subviews.gd),
## Prompt 16.5 ViewUnitDisclosure
## (view_unit_disclosure.gd), Prompt 16.6
## PanelSubjectInvalidation
## (panel_subject_invalidation.gd), Prompt 16.7
## PanelFactProvenance (panel_fact_provenance.gd) and
## Prompt 16.8 ProfileIdentityContinuity
## (profile_identity_continuity.gd), whose owners stay
## untouched and are re-validated preserved in the
## gate; no earlier thought-panel owner existed.
## Cited never restated: view-unit ignorance rows
## 16.5, false-identity presentation and exposure
## 55.6, profile identity continuity 16.8, panel fact
## provenance 16.7, fixture contract 6.14. No rival
## communication, channel, language or knowledge
## register is created. Every act ruled here prints
## its full tuple: speaker or source, channel, range
## and occlusion where they apply, eligible perceiver
## or audience, delay, and comprehension or failure
## form. Player-omniscient-by-design rows are labelled
## a ruling, never smuggled in as classic fact.
## Staged legs run only through Prompt 6.14 (fixture
## worlds outside data/save, never listed in Start
## Playing, never writing gamelog, legends or records,
## cleanup per Check, leak is Reject).
## PARTIAL naming the 1 open row
## VERIFY-29.14-thought-visibility (owner Prompt 16.9,
## type EVIDENCE, deadline before consumers rely on
## this insert): no quoted genuine 0.47.05 pin per row
## yet, every interim ruling below is candidate,
## interim, project-chosen and non-classic, and while
## the row is open this prompt and its consumers report
## PARTIAL naming it, never pass. No faithful hazard
## (instant fortress-wide revelation, omniscient
## reporting, perfect transmission) is claimed or
## silently fixed here; none is evidenced. Owner not
## yet wired into any live panel.

const PROMPT_OWNER := "16.9"
const INTERIM_LABEL := "candidate, interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-29.14-thought-visibility"
const VRF_IDS: Array[String] = [VRF_ID]
# Visibility by unit class, interim: every class has
# an explicit row, no class inherits citizen
# visibility by default, and a class ruled invisible
# renders a printed absence form rather than an empty
# panel indistinguishable from having no thoughts.
# Depth and staleness are interim values, not classic
# constants: citizen thoughts reach the dwelling and
# remembering window of the last season (the recency
# framing itself is the pinned classic as-of form
# cited from 16.7, not provenance), residents and
# merchants show recent surface thoughts only,
# visitors show inferred recent surface only with no
# memory depth, prisoners show only what confession
# or report has actually delivered, and invaders and
# animals show no thoughts at all.
const UNIT_CLASSES: Array[String] = ["citizen",
	"long_term_resident", "visitor", "prisoner",
	"invader", "merchant", "animal"]
const CLASS_ROWS := {
	"citizen": {"visibility": "visible_full",
		"depth": "recent_and_remembered_last_season",
		"staleness": "up_to_last_season",
		"provenance": "player_omniscient_narration_ruling",
		"absence_form": "no_recent_thoughts_line"},
	"long_term_resident": {"visibility": "visible_recent",
		"depth": "recent_surface_only",
		"staleness": "up_to_last_month",
		"provenance": "inference_from_behaviour",
		"absence_form": "no_recent_thoughts_line"},
	"visitor": {"visibility": "visible_surface_inferred",
		"depth": "recent_surface_no_memories",
		"staleness": "up_to_last_week",
		"provenance": "inference_from_behaviour",
		"absence_form": "no_recent_thoughts_line"},
	"prisoner": {"visibility": "visible_confessed_only",
		"depth": "confessed_or_reported_only",
		"staleness": "as_of_confession_or_report",
		"provenance": "confession_or_report",
		"absence_form": "nothing_reported_line"},
	"invader": {"visibility": "invisible",
		"depth": "none",
		"staleness": "none",
		"provenance": "none",
		"absence_form": "thoughts_not_readable_line"},
	"merchant": {"visibility": "visible_recent_overheard",
		"depth": "recent_surface_only",
		"staleness": "up_to_last_week",
		"provenance": "overheard_speech",
		"absence_form": "no_recent_thoughts_line"},
	"animal": {"visibility": "invisible",
		"depth": "none",
		"staleness": "none",
		"provenance": "none",
		"absence_form": "thoughts_not_readable_line"},
}
# Full channel tuple per class, interim: source,
# channel, range and occlusion, eligible perceiver,
# delay, comprehension or failure form, update cadence
# and error possibilities. The channel decides the
# error form: an inferred thought can be wrong, a
# confessed one can be a lie, overheard speech can be
# misheard or performed, and omniscient narration can
# be neither wrong nor a lie, which is exactly why
# the citizen row is labelled a ruling and not
# classic fact. A panel never refreshes with facts
# the unit could not yet know: every displayed
# thought carries an as-of moment at or before the
# display moment, and inferred or reported rows
# refresh only at their printed cadence.
const CHANNEL_TUPLES := {
	"citizen": {"source": "the unit itself",
		"channel": "player_omniscient_narration_ruling",
		"range_occlusion": "none_ruling",
		"perceiver": "player",
		"delay": "none_ruling",
		"failure": "none_ruling",
		"cadence": "live_on_panel_refresh",
		"error": "neither_wrong_nor_lie_ruling"},
	"long_term_resident": {"source": "the unit observed",
		"channel": "inference_from_behaviour",
		"range_occlusion": "fortress_observation",
		"perceiver": "fortress_and_player",
		"delay": "until_observed",
		"failure": "inference_can_be_wrong",
		"cadence": "daily_report",
		"error": "can_be_mistaken_or_self_deceived"},
	"visitor": {"source": "the unit observed",
		"channel": "inference_from_behaviour",
		"range_occlusion": "fortress_observation",
		"perceiver": "fortress_and_player",
		"delay": "until_observed",
		"failure": "inference_can_be_wrong",
		"cadence": "daily_report",
		"error": "can_be_mistaken_or_performed"},
	"prisoner": {"source": "the prisoner speaking",
		"channel": "confession_or_report",
		"range_occlusion": "interrogation_or_report_only",
		"perceiver": "interrogator_then_fortress",
		"delay": "until_confession_or_report",
		"failure": "confession_can_be_a_lie",
		"cadence": "on_confession_or_report_event",
		"error": "can_be_deliberately_misleading"},
	"invader": {"source": "none",
		"channel": "none",
		"range_occlusion": "none",
		"perceiver": "none",
		"delay": "none",
		"failure": "not_applicable_invisible",
		"cadence": "never",
		"error": "not_applicable_invisible"},
	"merchant": {"source": "the merchant speaking",
		"channel": "overheard_speech",
		"range_occlusion": "depot_and_nearby_tiles",
		"perceiver": "nearby_units_then_player",
		"delay": "until_overheard",
		"failure": "speech_can_be_misheard_or_performed",
		"cadence": "on_overheard_event",
		"error": "can_be_misheard_or_performed"},
	"animal": {"source": "none",
		"channel": "none",
		"range_occlusion": "none",
		"perceiver": "none",
		"delay": "none",
		"failure": "not_applicable_invisible",
		"cadence": "never",
		"error": "not_applicable_invisible"},
}
# Alias-leak guard, interim citing false-identity
# presentation and exposure 55.6, never restated:
# thought and memory content renders under alias
# knowledge, so a thought naming the true identity,
# true affiliations, crimes or relationships the
# fortress has not learned does not appear, and its
# absence must not itself signal that something is
# hidden: suppressed rows leave no gap, count, marker
# or ordering trace, and the panel is shaped exactly
# like a panel whose unit genuinely has no such
# thought. Exposure unlocks only the rows its trigger
# covers, never the whole memory at once, and
# historical thought text already displayed keeps its
# mint-time alias form citing 16.8 unless a row
# explicitly rules live rewriting; no row here does.
const ALIAS_LEAK_CATEGORIES: Array[String] = [
	"true_identity", "true_affiliations", "crimes",
	"unlearned_relationships"]
const FIXTURE_LEGS: Array[String] = [
	"aliased_prisoner_true_identity_memories",
	"visitor_surface_only",
	"invader_invisible",
	"citizen_control_full",
	"merchant_overheard_recent",
	"animal_invisible",
	"exposure_unlocks_covered_rows_only",
	"absence_indistinguishable"]


static func thought_panel(unit_class: String,
		thoughts: Array, alias_known: bool = true,
		exposed_categories: Array = []) -> Dictionary:
	# Prompt 6.14 assertable surface. Each thought is
	# {text, category, depth, as_of}; depth is recent
	# or remembered. Rows outside the class depth, and
	# alias-leak categories the fortress has not
	# learned and exposure has not unlocked, are
	# suppressed with no trace in the rendered panel.
	var row: Dictionary = CLASS_ROWS[unit_class]
	var rendered: Array[String] = []
	if str(row["visibility"]) != "invisible":
		for t in thoughts:
			var thought: Dictionary = t
			var category := str(thought.get("category",
				"ordinary"))
			if category in ALIAS_LEAK_CATEGORIES \
					and not alias_known \
					and category not in \
						exposed_categories:
				continue
			if str(row["depth"]) in [
					"recent_surface_only",
					"recent_surface_no_memories"] \
					and str(thought.get("depth",
						"recent")) != "recent":
				continue
			if str(row["depth"]) == \
					"confessed_or_reported_only" \
					and category not in ["confessed",
						"reported"] \
					and category not in \
						exposed_categories:
				continue
			rendered.append(str(thought["text"]))
	return {"unit_class": unit_class,
		"visibility": str(row["visibility"]),
		"depth": str(row["depth"]),
		"staleness": str(row["staleness"]),
		"provenance": str(row["provenance"]),
		"absence_form": str(row["absence_form"]) \
			if rendered.is_empty() else "",
		"rendered": rendered,
		"suppressed_count_shown": false,
		"suppression_marker_shown": false,
		"channel_tuple": CHANNEL_TUPLES[unit_class],
		"ignorance_rows_cited": "16.5",
		"false_identity_cited": "55.6",
		"profile_continuity_cited": "16.8",
		"fact_provenance_cited": "16.7",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func fixture_legs() -> Array:
	# Prompt 6.14 fixture legs for the Check, descriptors
	# only. Negative assertions name the true identity
	# and leak categories that must not appear on any
	# panel, in the gamelog, legends or records.
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"knowledge_state_block": true,
			"negative_assertions": [
				"true name under alias anywhere",
				"true affiliations under alias",
				"unlearned crimes or relationships",
				"suppression gap count or marker",
				"invader or animal thoughts shown",
				"omniscient narration as classic fact"],
			"outside_data_save": true,
			"listed_in_start_playing": false,
			"writes_gamelog_legends_records": false,
			"cleanup": "remove fixture world; play save, " \
				+ "legends, gamelog and RNG unchanged",
			"status": "PARTIAL-until-staged-genuine",
			"verify": [VRF_ID]})
	return legs


static func census() -> Dictionary:
	var visible := 0
	var invisible := 0
	var omniscient := 0
	for unit_class in UNIT_CLASSES:
		var row: Dictionary = CLASS_ROWS[unit_class]
		if str(row["visibility"]) == "invisible":
			invisible += 1
		else:
			visible += 1
		if str(row["provenance"]) == \
				"player_omniscient_narration_ruling":
			omniscient += 1
	return {"unit_classes": UNIT_CLASSES.size(),
		"visible_classes": visible,
		"invisible_classes": invisible,
		"omniscient_ruling_classes": omniscient,
		"channel_tuples": CHANNEL_TUPLES.size(),
		"alias_leak_categories":
			ALIAS_LEAK_CATEGORIES.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size()}


static func _sample_thoughts() -> Array:
	return [
		{"text": "dwelt on a recent meal",
			"category": "ordinary", "depth": "recent"},
		{"text": "remembered an old loss",
			"category": "ordinary", "depth": "remembered"},
		{"text": "is really Hidden True Name",
			"category": "true_identity",
			"depth": "remembered"},
		{"text": "serves a hidden master",
			"category": "true_affiliations",
			"depth": "recent"},
		{"text": "confessed to stealing a gem",
			"category": "confessed", "depth": "recent"},
		{"text": "reported a plot",
			"category": "reported", "depth": "recent"}]


static func validate() -> Array:
	var errs: Array = []
	var c := census()
	if int(c["unit_classes"]) != 7 \
			or int(c["visible_classes"]) != 5 \
			or int(c["invisible_classes"]) != 2 \
			or int(c["omniscient_ruling_classes"]) != 1 \
			or int(c["channel_tuples"]) != 7 \
			or int(c["alias_leak_categories"]) != 4:
		errs.append("census " + str(c))
	# Every class rowed, no citizen inheritance: only
	# the citizen row is full or omniscient.
	for unit_class in UNIT_CLASSES:
		var row: Dictionary = CLASS_ROWS[unit_class]
		for field in ["visibility", "depth", "staleness",
				"provenance", "absence_form"]:
			if str(row.get(field, "")).is_empty():
				errs.append("class row " + unit_class)
		var tuple: Dictionary = \
			CHANNEL_TUPLES[unit_class]
		for field in ["source", "channel",
				"range_occlusion", "perceiver", "delay",
				"failure", "cadence", "error"]:
			if str(tuple.get(field, "")).is_empty():
				errs.append("tuple " + unit_class)
		if unit_class != "citizen" and (
				str(row["visibility"]) == "visible_full"
				or str(row["provenance"]) == \
					"player_omniscient_narration_ruling"):
			errs.append("citizen inheritance " + unit_class)
	var thoughts := _sample_thoughts()
	# Citizen control: full depth, ordinary thoughts
	# recent and remembered both render.
	var citizen := thought_panel("citizen", thoughts)
	if not (citizen["rendered"] as Array).has(
			"dwelt on a recent meal") \
			or not (citizen["rendered"] as Array).has(
				"remembered an old loss"):
		errs.append("citizen full")
	# Visitor and merchant and resident: recent surface
	# only, remembered depth never renders.
	for unit_class in ["visitor", "merchant",
			"long_term_resident"]:
		var panel := thought_panel(unit_class, thoughts)
		if (panel["rendered"] as Array).has(
				"remembered an old loss") \
				or not (panel["rendered"] as Array).has(
					"dwelt on a recent meal"):
			errs.append("surface only " + unit_class)
	# Prisoner: confessed and reported only, ordinary
	# unspoken thoughts never render.
	var prisoner := thought_panel("prisoner", thoughts)
	if (prisoner["rendered"] as Array).has(
			"dwelt on a recent meal") \
			or not (prisoner["rendered"] as Array).has(
				"confessed to stealing a gem") \
			or not (prisoner["rendered"] as Array).has(
				"reported a plot"):
		errs.append("prisoner confessed only")
	# Invader and animal: invisible, printed absence
	# form, nothing renders however rich the thoughts.
	for unit_class in ["invader", "animal"]:
		var panel := thought_panel(unit_class, thoughts)
		if not (panel["rendered"] as Array).is_empty() \
				or str(panel["absence_form"]) != \
					"thoughts_not_readable_line":
			errs.append("invisible " + unit_class)
	# Alias guard: unlearned leak categories suppressed
	# under every visible class, absence leaves no
	# count or marker, and the panel matches a panel
	# whose unit genuinely lacks those thoughts.
	var aliased := thought_panel("citizen", thoughts,
		false)
	var clean := thought_panel("citizen", [
		{"text": "dwelt on a recent meal",
			"category": "ordinary", "depth": "recent"},
		{"text": "remembered an old loss",
			"category": "ordinary", "depth": "remembered"},
		{"text": "confessed to stealing a gem",
			"category": "confessed", "depth": "recent"},
		{"text": "reported a plot",
			"category": "reported", "depth": "recent"}],
		false)
	if aliased["rendered"] != clean["rendered"] \
			or bool(aliased["suppressed_count_shown"]) \
			or bool(aliased["suppression_marker_shown"]):
		errs.append("alias absence indistinguishable")
	for text in aliased["rendered"]:
		if str(text).contains("Hidden True Name") \
				or str(text).contains("hidden master"):
			errs.append("alias leak " + str(text))
	# Exposure unlocks only the covered category, the
	# rest stays suppressed.
	var exposed := thought_panel("citizen", thoughts,
		false, ["true_identity"])
	if not (exposed["rendered"] as Array).has(
			"is really Hidden True Name") \
			or (exposed["rendered"] as Array).has(
				"serves a hidden master"):
		errs.append("exposure covered rows only")
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs
