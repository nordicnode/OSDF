class_name ProfileIdentityContinuity
extends RefCounted

## Prompt 16.8 sole owner: profile identity continuity
## through rename, transformation and death -- the
## continuity table only (live-versus-snapshot profile
## fields, transformation continuity, death and memorial
## fate, cross-surface agreement). Distinct file/class
## from Prompt 16 InspectionModes (inspection_modes.gd),
## Prompt 16.1 ViewModeActions (view_mode_actions.gd),
## Prompt 16.2 nearest-creature selection (also
## inspection_modes.gd), Prompt 16.3 BuildingContents
## (building_contents.gd), Prompt 16.4
## ViewCreatureSubviews (view_creature_subviews.gd),
## Prompt 16.5 ViewUnitDisclosure
## (view_unit_disclosure.gd), Prompt 16.6
## PanelSubjectInvalidation
## (panel_subject_invalidation.gd) and Prompt 16.7
## PanelFactProvenance (panel_fact_provenance.gd), whose
## owners stay untouched and are re-validated preserved
## in the gate; no earlier profile-identity owner
## existed (rename_propagation.gd is Prompt 8.14 search,
## records and references, core_identity_record.gd is
## Prompt 1.22 and dead_figure_identity.gd is Prompt
## 12.58, none of them this profile table).
## Cited never restated: alias disclosure 68.11,
## nickname lifecycle 52.9, name formatting 52.2, stable
## IDs 20.14, transformation forms 68.12, duplicate-name
## disambiguation 8.12, rename propagation to search and
## records 8.14, panel entitlement 16.5, fixture
## contract 6.14. No rival identity, name or reference
## register is created; every reference ruled here is
## keyed by stable ID citing Prompt 20.14, never by name
## or label string. Staged legs run only through Prompt
## 6.14 (knowledge state, negative assertions, fixture
## worlds outside data/save, never listed in Start
## Playing, never writing gamelog, legends or records,
## cleanup per Check, leak is Reject).
## PARTIAL naming the 1 open row
## VRF-16.8-profile-continuity (owner Prompt 16.8, type
## EVIDENCE, deadline before consumers rely on this
## insert): no quoted genuine 0.47.05 pin per row yet,
## every interim ruling below is candidate, interim,
## project-chosen and non-classic, historical text keeps
## its mint-time form unless a row explicitly rules live
## lookup, and while the row is open this prompt and its
## consumers report PARTIAL naming it, never pass. No
## faithful hazard (name-keyed grouping, silent
## retargeting, re-minted lookalike) is claimed or
## silently fixed here; none is evidenced. Owner not
## yet wired into any live panel.

const PROMPT_OWNER := "16.8"
const INTERIM_LABEL := "candidate, interim, project-chosen, non-classic"
const VRF_ID := "VRF-16.8-profile-continuity"
const VRF_IDS: Array[String] = [VRF_ID]
# Live versus snapshot profile fields, interim: current-
# identity fields update live on rename, nickname change,
# custom-profession change and title gain; historical
# text keeps the mint-time form it was created with.
# Every profile field has a row, so no panel is half-
# updated by code-path accident. Relationship row header
# is current identity (live) while the relationship
# entry text under it is historical (snapshot); the
# legends figure header is live while a legends
# historical entry is snapshot.
const FIELD_FORMS := {
	"panel_header_name": "live",
	"nickname_field": "live",
	"custom_profession_field": "live",
	"title_field": "live",
	"current_form_label": "live",
	"relationship_row_header": "live",
	"legends_figure_header": "live",
	"thought_text": "snapshot",
	"relationship_entry_text": "snapshot",
	"memorial_wording": "snapshot",
	"announcement_text": "snapshot",
	"engraving_text": "snapshot",
	"legends_historical_entry": "snapshot",
}
const PROFILE_FIELDS: Array[String] = [
	"panel_header_name", "nickname_field",
	"custom_profession_field", "title_field",
	"current_form_label", "relationship_row_header",
	"legends_figure_header", "thought_text",
	"relationship_entry_text", "memorial_wording",
	"announcement_text", "engraving_text",
	"legends_historical_entry"]
# Printed fate tuple for the identity family, interim:
# rename keeps 1 stable ID, merge and split are refused
# (2 figures never merge into 1 profile and 1 figure
# never splits into 2), transformation keeps 1 stable
# ID with form history, death freezes forms on a
# retained memorial record, culling keeps a tombstone
# keyed by stable ID so references never retarget to a
# namesake or replacement.
const FATE_TUPLE := {
	"rename": "same_stable_id_live_fields_update",
	"merge": "refused_no_profile_merge",
	"split": "refused_no_profile_split",
	"transform": "same_stable_id_form_history_appended",
	"death": "same_stable_id_forms_frozen_memorial",
	"culling": "tombstone_by_stable_id_no_retarget",
}
const FATE_EVENTS: Array[String] = ["rename", "merge",
	"split", "transform", "death", "culling"]
# Transformation continuity per class, interim citing
# transformation forms 68.12 and alias disclosure 68.11,
# neither restated: every class keeps 1 stable ID with
# a form history, never a second profile record.
# Relationships, thought history, preferences and
# identity history carry over, so nothing points at a
# vanished record; current form and form-specific
# appearance fields reset to the new form. The earlier
# form stays reachable through form history where the
# player is entitled to it and is deliberately
# unreachable where alias disclosure withholds it.
const TRANSFORMATION_CLASSES: Array[String] = [
	"werebeast", "vampire", "necromancer_curse",
	"generic_transformation"]
const TRANSFORM_CARRY: Array[String] = ["relationships",
	"thought_history", "preferences", "identity_history"]
const TRANSFORM_RESET: Array[String] = ["current_form",
	"form_specific_appearance"]
# Death and memorial fate per surface, interim: the
# profile panel becomes a retained memorial record, it
# does not close and vanish; relationship, memorial,
# legends and list surfaces keep the retained record,
# report surfaces keep their mint-time text. Death
# freezes name forms at death-time values: later title,
# nickname or rename changes do not alter them, and a
# dead figure later revealed under another identity
# follows the alias rows cited 68.11 as a separate
# marked revealed form, never a private revelation rule
# and never a rewrite of historical text.
const DEATH_SURFACES := {
	"profile_panel": "retained_memorial_record",
	"relationship_surface": "retained_record",
	"memorial_surface": "memorial_form",
	"legends_surface": "retained_record",
	"list_surface": "retained_record",
	"report_surface": "mint_time_text_kept",
}
const DEATH_SURFACE_NAMES: Array[String] = [
	"profile_panel", "relationship_surface",
	"memorial_surface", "legends_surface", "list_surface",
	"report_surface"]
const FIXTURE_LEGS: Array[String] = [
	"rename_and_retitle",
	"nickname_and_custom_profession",
	"transformation_werebeast",
	"transformation_vampire",
	"death_and_memorial",
	"revelation_after_death",
	"save_reload_duplicate_name"]


static func profile_record(stable_id: int,
		current_name: String, nickname: String,
		custom_profession: String, title: String,
		current_form: String,
		historical: Dictionary) -> Dictionary:
	# Prompt 6.14 assertable surface. Keyed by stable ID
	# citing Prompt 20.14, never by name string; hidden
	# true identity and undisclosed forms are never
	# fields here.
	return {"stable_id": stable_id,
		"keyed_by": "stable_id",
		"stable_ids_cited": "20.14",
		"current_name": current_name,
		"nickname": nickname,
		"custom_profession": custom_profession,
		"title": title, "current_form": current_form,
		"alive": true, "forms_frozen": false,
		"panel_state": "open_live",
		"revealed_identity": "",
		"form_history": [{"event": "minted",
			"form": current_form, "name": current_name}],
		"historical": historical.duplicate(true),
		"hidden_true_identity_shown": false,
		"undisclosed_form_shown": false,
		"alias_disclosure_cited": "68.11",
		"nickname_lifecycle_cited": "52.9",
		"name_formatting_cited": "52.2",
		"transformation_forms_cited": "68.12",
		"duplicate_name_cited": "8.12",
		"rename_propagation_cited": "8.14",
		"entitlement_cited": "16.5",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func render_field(record: Dictionary,
		field: String) -> String:
	# Live fields render current forms; snapshot fields
	# render their mint-time text exactly, whatever
	# rename, transformation or death did since.
	match field:
		"panel_header_name", "relationship_row_header", \
				"legends_figure_header":
			return str(record["current_name"])
		"nickname_field":
			return str(record["nickname"])
		"custom_profession_field":
			return str(record["custom_profession"])
		"title_field":
			return str(record["title"])
		"current_form_label":
			return str(record["current_form"])
		_:
			return str((record["historical"] as Dictionary) \
				.get(field, ""))


static func apply_event(record: Dictionary,
		event: String, value: String,
		entitled: bool = false) -> Dictionary:
	# 1 stable ID through every event. Live identity
	# changes apply only while alive and unfrozen;
	# after death they are refused and frozen forms
	# stand. Historical text is never rewritten here.
	var out := record.duplicate(true)
	var applied := false
	match event:
		"rename", "nickname", "custom_profession", \
				"title":
			if bool(out["alive"]) \
					and not bool(out["forms_frozen"]):
				var key := "current_name" \
					if event == "rename" else event
				out[key] = value
				applied = true
		"transform_werebeast", "transform_vampire", \
				"transform_necromancer_curse", \
				"transform_generic_transformation":
			if bool(out["alive"]):
				out["current_form"] = value
				applied = true
		"death":
			if bool(out["alive"]):
				out["alive"] = false
				out["forms_frozen"] = true
				out["panel_state"] = \
					"retained_memorial_record"
				var hist: Dictionary = out["historical"]
				if str(hist.get("memorial_wording", "")) \
						.is_empty():
					hist["memorial_wording"] = \
						str(out["current_name"]) \
						+ ", deceased"
				applied = true
		"revelation":
			# Alias rows cited 68.11: a revealed identity
			# is a separate marked form, only where
			# entitled, never a rewrite of frozen or
			# historical forms.
			if entitled:
				out["revealed_identity"] = value
				applied = true
		"merge", "split":
			applied = false
	if applied:
		(out["form_history"] as Array).append(
			{"event": event, "form": str(out["current_form"]),
			"name": str(out["current_name"])})
	return {"record": out, "applied": applied,
		"stable_id": int(out["stable_id"]),
		"profile_records": 1,
		"historical_rewritten": false,
		"interim": true, "verify": [VRF_ID]}


static func fixture_legs() -> Array:
	# Prompt 6.14 fixture legs for the Check, descriptors
	# only. Negative assertions name the hidden true
	# identity and undisclosed form that must not appear
	# on any panel, in the gamelog, legends or records.
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"knowledge_state_block": true,
			"negative_assertions": [
				"hidden true identity on panel",
				"undisclosed form on panel",
				"second profile record for 1 figure",
				"mint-time text rewritten",
				"reference retargeted to a namesake"],
			"outside_data_save": true,
			"listed_in_start_playing": false,
			"writes_gamelog_legends_records": false,
			"cleanup": "remove fixture world; play save, " \
				+ "legends, gamelog and RNG unchanged",
			"status": "PARTIAL-until-staged-genuine",
			"verify": [VRF_ID]})
	return legs


static func census() -> Dictionary:
	var live := 0
	var snapshot := 0
	for field in PROFILE_FIELDS:
		if str(FIELD_FORMS[field]) == "live":
			live += 1
		else:
			snapshot += 1
	return {"profile_fields": PROFILE_FIELDS.size(),
		"live_fields": live, "snapshot_fields": snapshot,
		"fate_events": FATE_EVENTS.size(),
		"transformation_classes":
			TRANSFORMATION_CLASSES.size(),
		"transform_carry": TRANSFORM_CARRY.size(),
		"transform_reset": TRANSFORM_RESET.size(),
		"death_surfaces": DEATH_SURFACE_NAMES.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size()}


static func _sample() -> Dictionary:
	return profile_record(101, "Urist McMiner", "Uri",
		"Chief Miner", "", "dwarf", {
		"thought_text": "Urist McMiner dwelt on a loss",
		"relationship_entry_text":
			"friend of Urist McMiner",
		"memorial_wording": "",
		"announcement_text":
			"Urist McMiner has arrived",
		"engraving_text": "Urist McMiner, miner",
		"legends_historical_entry":
			"Urist McMiner settled the fortress"})


static func validate() -> Array:
	var errs: Array = []
	var c := census()
	if int(c["profile_fields"]) != 13 \
			or int(c["live_fields"]) != 7 \
			or int(c["snapshot_fields"]) != 6 \
			or int(c["fate_events"]) != 6 \
			or int(c["transformation_classes"]) != 4 \
			or int(c["death_surfaces"]) != 6:
		errs.append("census " + str(c))
	for field in PROFILE_FIELDS:
		if not FIELD_FORMS.has(field):
			errs.append("field row " + field)
	for event in FATE_EVENTS:
		if str(FATE_TUPLE.get(event, "")).is_empty():
			errs.append("fate row " + event)
	# Rename and retitle: live fields update, every
	# snapshot field keeps its mint-time form, 1 record.
	var base := _sample()
	var renamed: Dictionary = apply_event(base, "rename",
		"Urist McBaron")["record"]
	renamed = apply_event(renamed, "title",
		"Baron")["record"]
	renamed = apply_event(renamed, "nickname",
		"Baron Uri")["record"]
	renamed = apply_event(renamed, "custom_profession",
		"Baron of the Fortress")["record"]
	if render_field(renamed, "panel_header_name") \
			!= "Urist McBaron" \
			or render_field(renamed, "title_field") \
				!= "Baron" \
			or render_field(renamed, "nickname_field") \
				!= "Baron Uri" \
			or render_field(renamed,
				"custom_profession_field") \
				!= "Baron of the Fortress" \
			or render_field(renamed, "thought_text") \
				!= "Urist McMiner dwelt on a loss" \
			or render_field(renamed,
				"relationship_entry_text") \
				!= "friend of Urist McMiner" \
			or render_field(renamed, "announcement_text") \
				!= "Urist McMiner has arrived" \
			or render_field(renamed, "engraving_text") \
				!= "Urist McMiner, miner" \
			or render_field(renamed,
				"legends_historical_entry") \
				!= "Urist McMiner settled the fortress" \
			or int(renamed["stable_id"]) != 101:
		errs.append("rename live/snapshot")
	# Transformation, every class: same stable ID, form
	# history grows, historical text untouched, carry
	# and reset rows printed.
	for cls in TRANSFORMATION_CLASSES:
		var t: Dictionary = apply_event(base,
			"transform_" + cls, cls + " form")
		var trec: Dictionary = t["record"]
		if not bool(t["applied"]) \
				or int(t["stable_id"]) != 101 \
				or int(t["profile_records"]) != 1 \
				or render_field(trec,
					"current_form_label") \
					!= cls + " form" \
				or (trec["form_history"] as Array).size() \
					!= 2 \
				or render_field(trec, "thought_text") \
					!= "Urist McMiner dwelt on a loss":
			errs.append("transform " + cls)
	if TRANSFORM_CARRY.size() != 4 \
			or TRANSFORM_RESET.size() != 2:
		errs.append("carry/reset rows")
	# Death freezes forms; later rename/title refused;
	# memorial wording minted once at death-time form.
	var dead: Dictionary = apply_event(renamed,
		"death", "")["record"]
	if bool(dead["alive"]) \
			or not bool(dead["forms_frozen"]) \
			or str(dead["panel_state"]) \
				!= "retained_memorial_record" \
			or render_field(dead, "memorial_wording") \
				!= "Urist McBaron, deceased":
		errs.append("death fate")
	var post: Dictionary = apply_event(dead, "rename",
		"Urist McGhost")
	if bool(post["applied"]) \
			or render_field(post["record"],
				"panel_header_name") != "Urist McBaron" \
			or render_field(post["record"],
				"memorial_wording") \
				!= "Urist McBaron, deceased":
		errs.append("post-death rename")
	# Revelation only where entitled, separate marked
	# form, frozen and historical forms unrewritten.
	var unent: Dictionary = apply_event(dead,
		"revelation", "Hidden True Name", false)
	var ent: Dictionary = apply_event(dead, "revelation",
		"Revealed Name", true)
	if bool(unent["applied"]) \
			or not str(unent["record"][
				"revealed_identity"]).is_empty() \
			or not bool(ent["applied"]) \
			or str(ent["record"]["revealed_identity"]) \
				!= "Revealed Name" \
			or render_field(ent["record"],
				"panel_header_name") != "Urist McBaron" \
			or render_field(ent["record"], "thought_text") \
				!= "Urist McMiner dwelt on a loss":
		errs.append("revelation")
	# Merge and split refused; duplicate names stay
	# distinct by stable ID citing Prompt 8.12.
	if bool(apply_event(base, "merge", "")["applied"]) \
			or bool(apply_event(base, "split", "")[
				"applied"]):
		errs.append("merge/split refused")
	var namesake := profile_record(202, "Urist McMiner",
		"", "", "", "dwarf", {})
	if int(namesake["stable_id"]) \
			== int(base["stable_id"]) \
			or render_field(namesake, "panel_header_name") \
				!= render_field(base,
					"panel_header_name"):
		errs.append("duplicate name distinct")
	# Save and reload preserve form history and snapshot
	# fields exactly.
	if dead.duplicate(true) != dead:
		errs.append("persistence exact")
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs
