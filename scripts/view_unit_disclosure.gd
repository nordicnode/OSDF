class_name ViewUnitDisclosure
extends RefCounted

## Prompt 16.5 sole owner: view-unit panels under ignorance --
## the disclosure table only (entitlement, precision and
## staleness per field). Distinct file/class from Prompt 16
## InspectionModes (inspection_modes.gd), Prompt 16.1
## ViewModeActions (view_mode_actions.gd), Prompt 16.2
## nearest-creature selection (also inspection_modes.gd),
## Prompt 16.3 BuildingContents (building_contents.gd) and
## Prompt 16.4 ViewCreatureSubviews
## (view_creature_subviews.gd), whose owners stay untouched and
## are re-validated preserved in the gate; no earlier view-unit
## disclosure owner existed. Panel layout, field list and
## navigation stay Prompt 16.4's, cited never restated.
## Identification cites Prompts 5.6 and 68.11, diagnosis cites
## Prompt 19.4, report naming cites Prompt 13.11, the
## quoted-name tell cites Prompt 69.3, revelation cites Prompts
## 68.10/68.11 and announcement timing cites Prompt 12.31 --
## all by label only, none restated. Rows are contributed in
## Prompt 12.17's knowledge-predicate schema (entity or event,
## knower, surface, timing or trigger, grade, as-of date and
## staleness, naming form) to the canonical table owned by
## Prompt 63.14; no rival table shape is printed. Staged legs
## run only through Prompt 6.14's fixture contract (knowledge
## state, negative assertions, fixture worlds outside data/save,
## never listed in Start Playing, never writing gamelog,
## legends or records, cleanup per Check, leak is Reject); no
## fixture route ships as a player-reachable debug surface.
## PARTIAL naming the 1 open row
## VRF-16.5-view-unit-disclosure (owner Prompt 16.5, type
## verify-decision, knowledge-class, deadline before Prompt 17
## is implemented): every grade below is interim, candidate,
## project-chosen and non-classic, classic field exactness per
## subject class is un-baked, and no interim ships as classic.
## The panel is the investigation, not the answer: tells (no
## eat or sleep thoughts, extreme age, shallow relationships)
## stay visible where the interim rows show them, while no
## field directly labels a secret and no rounding erases every
## tell. Owner not yet wired into the live view-unit panel.

const PROMPT_OWNER := "16.5"
const INTERIM_LABEL := "candidate, interim, project-chosen, non-classic"
const VRF_ID := "VRF-16.5-view-unit-disclosure"
const VRF_IDS: Array[String] = [VRF_ID]
const SURFACE := "view-unit panel"
const KNOWER := "fortress"
const GRADES: Array[String] = ["exact", "rounded", "stale",
	"hidden", "unknown"]
const SUBJECTS: Array[String] = ["citizen", "visitor", "alias",
	"hostile", "dead_or_missing"]
const FIELDS: Array[String] = [
	"thoughts_preferences", "age_birth", "relationships_family",
	"skills_attributes", "inventory_worn", "wounds_health",
	"profession_cover", "personality_values",
	"worship_memberships", "knowledge_tab",
]
# Interim disclosure table, project-chosen, non-classic: one
# grade per field group per subject class. Citizen thoughts and
# age stay exact so vampire tells survive; alias knowledge is
# hidden and alias age/profession are stale claimed values, so
# the panel never certifies the secret or the cover as truth;
# hostile internals are hidden/unknown while visible worn items
# and coarse wounds stay readable; dead subjects freeze stale
# as of death (missing subjects read unknown, see disclosure()).
const TABLE := {
	"thoughts_preferences": {"citizen": "exact",
		"visitor": "exact", "alias": "exact",
		"hostile": "hidden", "dead_or_missing": "stale"},
	"age_birth": {"citizen": "exact", "visitor": "rounded",
		"alias": "stale", "hostile": "unknown",
		"dead_or_missing": "stale"},
	"relationships_family": {"citizen": "exact",
		"visitor": "rounded", "alias": "stale",
		"hostile": "unknown", "dead_or_missing": "stale"},
	"skills_attributes": {"citizen": "exact",
		"visitor": "rounded", "alias": "rounded",
		"hostile": "unknown", "dead_or_missing": "stale"},
	"inventory_worn": {"citizen": "exact", "visitor": "exact",
		"alias": "exact", "hostile": "exact",
		"dead_or_missing": "stale"},
	"wounds_health": {"citizen": "rounded",
		"visitor": "rounded", "alias": "rounded",
		"hostile": "rounded", "dead_or_missing": "exact"},
	"profession_cover": {"citizen": "exact",
		"visitor": "stale", "alias": "stale",
		"hostile": "unknown", "dead_or_missing": "stale"},
	"personality_values": {"citizen": "exact",
		"visitor": "rounded", "alias": "rounded",
		"hostile": "hidden", "dead_or_missing": "stale"},
	"worship_memberships": {"citizen": "exact",
		"visitor": "rounded", "alias": "stale",
		"hostile": "unknown", "dead_or_missing": "stale"},
	"knowledge_tab": {"citizen": "exact", "visitor": "hidden",
		"alias": "hidden", "hostile": "hidden",
		"dead_or_missing": "hidden"},
}
const NAMING_FORMS := {
	"citizen": "exact name",
	"visitor": "claimed name",
	"alias": "assumed name, quoted-name tell cited 69.3",
	"hostile": "descriptive label, no name",
	"dead_or_missing": "stale name as of death or last sighting",
}
# Interim thought window/retention, project-chosen, non-classic:
# a thought displays while its age is within retention; an
# absent hunger/thirst/sleep thought is a tell only inside the
# printed window, never from an unbounded history.
const THOUGHT_WINDOW_TICKS := 100800 # 1 interim season
const THOUGHT_RETENTION_TICKS := 100800
const SECRET_LABELS: Array[String] = ["vampire", "werebeast",
	"necromancer", "agent", "true identity"]
# Revelation flips, interim: interrogation flips the flip set,
# death flips identity fields only, accusation alone flips
# nothing (an accusation is not proof). Never-flip fields keep
# the assumed profile as stale knowledge with as-of dates;
# silently rewriting the whole profile to truth is refused.
const FLIP_FIELDS: Array[String] = ["name", "age_birth",
	"relationships_family", "skills_attributes",
	"profession_cover", "knowledge_tab"]
const DEATH_FLIP_FIELDS: Array[String] = ["name", "age_birth",
	"knowledge_tab"]
const NEVER_FLIP_FIELDS: Array[String] = ["claimed_origin",
	"thoughts_preferences", "worship_memberships",
	"personality_values"]
const REVELATION_EVENTS: Array[String] = ["death",
	"interrogation", "accusation"]
const WOUND_SUBJECTS: Array[String] = ["citizen", "livestock",
	"wildlife", "sealed_patient"]
const DIAGNOSIS_STATES: Array[String] = ["undiagnosed",
	"examined", "diagnosed"]
const SYNDROME_CLASSES: Array[String] = ["none", "vampire_bite",
	"transformation", "other_syndrome"]


static func grade(field: String, subject_class: String) -> String:
	if not TABLE.has(field):
		return "unknown"
	return str(TABLE[field].get(subject_class, "unknown"))


static func disclosure(field: String, subject_class: String,
		opts: Dictionary = {}) -> Dictionary:
	# One Prompt 12.17 schema row contributed to Prompt 63.14.
	var g := grade(field, subject_class)
	if subject_class == "dead_or_missing" \
			and bool(opts.get("missing", false)):
		g = "unknown" # missing is not a frozen corpse profile
	if field == "wounds_health" \
			and subject_class != "dead_or_missing":
		g = str(wound_disclosure(
			str(opts.get("wound_subject", "citizen")),
			str(opts.get("diagnosis", "undiagnosed")),
			str(opts.get("syndrome", "none")))["external_grade"])
	return {
		"entity": str(opts.get("entity", "unit")),
		"field": field, "subject_class": subject_class,
		"knower": KNOWER, "surface": SURFACE,
		"timing": str(opts.get("timing", "panel open")),
		"grade": g,
		"as_of": str(opts.get("as_of", "last observation")),
		"staleness": "stale as of last observation" \
			if g == "stale" else "current at panel open",
		"naming_form": str(NAMING_FORMS.get(subject_class,
			"unknown")),
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "schema_cited": "12.17",
		"canonical_table_cited": "63.14",
		"identification_cited": ["5.6", "68.11"],
		"must_not_appear": negative_assertions(subject_class),
	}


static func negative_assertions(subject_class: String) -> Array:
	# Labels and true-identity fields that must not appear while
	# the subject is unrevealed; citizens keep their tells but
	# still get no secret label printed for them.
	if subject_class in ["alias", "visitor", "hostile"]:
		return SECRET_LABELS.duplicate() + ["exact age",
			"undiagnosed wound cause", "true profession"]
	return SECRET_LABELS.duplicate() + \
		["undiagnosed wound cause"]


static func thought_disclosure(thought_age_ticks: int,
		subject_class: String) -> Dictionary:
	# Timestamps exact for citizen/visitor/alias inside the
	# window, hidden for hostile, stale for dead; thoughts older
	# than retention no longer display.
	var g := grade("thoughts_preferences", subject_class)
	var visible: bool = g != "hidden" \
		and thought_age_ticks <= THOUGHT_RETENTION_TICKS
	return {"visible": visible, "grade": g,
		"timestamp_grade": g,
		"window_ticks": THOUGHT_WINDOW_TICKS,
		"retention_ticks": THOUGHT_RETENTION_TICKS,
		"absence_is_tell": visible or g == "exact",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID]}


static func absence_is_tell(window_observed_ticks: int,
		subject_class: String) -> bool:
	# A missing hunger thought tells only if the panel window
	# was actually observed for the printed window length.
	return grade("thoughts_preferences", subject_class) == "exact" \
		and window_observed_ticks >= THOUGHT_WINDOW_TICKS


static func wound_disclosure(wound_subject: String,
		diagnosis: String, syndrome: String) -> Dictionary:
	# Wounds versus diagnosis asymmetry, interim and printed,
	# citing Prompt 19.4: coarse external wounds read before
	# diagnosis, exact internal state only after examination
	# (rounded) or diagnosis (exact); cause, treatment,
	# prognosis and syndrome class inherit the same gating, so
	# no panel certifies a vampire bite, transformation injury
	# or syndrome the fortress has not diagnosed. Whether
	# classic view-unit is instead omniscient while the health
	# screen is gated is the open hypothesis under VRF_ID; the
	# interim is not harmonised into a classic claim either way.
	var external := "rounded"
	var internal := "hidden"
	var cause := "hidden"
	if diagnosis == "examined":
		external = "exact"
		internal = "rounded"
		cause = "stale"
	elif diagnosis == "diagnosed":
		external = "exact"
		internal = "exact"
		cause = "exact"
	if wound_subject == "wildlife" and diagnosis == "undiagnosed":
		external = "rounded"
		internal = "hidden"
		cause = "hidden"
	var syndrome_grade := cause if syndrome != "none" else "exact"
	return {"wound_subject": wound_subject,
		"diagnosis": diagnosis, "syndrome": syndrome,
		"external_grade": external, "internal_grade": internal,
		"cause_grade": cause, "treatment_grade": cause,
		"prognosis_grade": cause,
		"syndrome_grade": syndrome_grade,
		"asymmetry": "interim gated view-unit wounds; classic " \
			+ "omniscient-versus-gated asymmetry unproven",
		"diagnosis_cited": "19.4", "report_naming_cited": "13.11",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID]}


static func revelation_flip(field: String, event: String,
		witness: bool = true) -> Dictionary:
	# Flip tick is the revelation tick, after the announcement
	# row cited from Prompt 12.31 (interim ordering). Who learns
	# is witness-only interim, cited from Prompt 68.11's join
	# table: a non-witness knower keeps the stale assumed row.
	var flips := false
	if witness and event == "interrogation" \
			and field in FLIP_FIELDS:
		flips = true
	elif witness and event == "death" \
			and field in DEATH_FLIP_FIELDS:
		flips = true
	# Accusation alone never flips; never-flip fields never flip.
	if field in NEVER_FLIP_FIELDS:
		flips = false
	return {"field": field, "event": event, "witness": witness,
		"flips": flips,
		"result_grade": "exact" if flips else "stale",
		"flip_tick": "revelation tick, after announcement row" \
			if flips else "never",
		"who_learns": "witness-only, cited 68.11",
		"announcement_cited": "12.31",
		"revelation_cited": ["68.10", "68.11"],
		"quoted_name_cited": "69.3",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID]}


static func fixture_legs() -> Array:
	# Prompt 6.14 fixture legs for the Check, descriptors only:
	# identity engines send later, so each leg is recorded
	# PARTIAL-until that owner by tag, never staged as proof.
	var legs := []
	for leg in ["vampire_migrant", "alias_visitor",
			"undiagnosed_sealed_patient"]:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"knowledge_state_block": true,
			"negative_assertions": negative_assertions("alias"),
			"outside_data_save": true,
			"listed_in_start_playing": false,
			"writes_gamelog_legends_records": false,
			"cleanup": "remove fixture world; play save, " \
				+ "legends, gamelog and RNG unchanged",
			"status": "PARTIAL-until-identity-engine",
			"verify": [VRF_ID]})
	return legs


static func identifies_secret(label: String,
		subject_class: String) -> bool:
	# Reject guard: a secret label is never panel output for an
	# unrevealed subject, and never printed even for a citizen.
	return label.to_lower() in SECRET_LABELS


static func census() -> Dictionary:
	return {"fields": FIELDS.size(), "subjects": SUBJECTS.size(),
		"cells": FIELDS.size() * SUBJECTS.size(),
		"grades": GRADES.size(), "vrf_rows": VRF_IDS.size(),
		"flip_fields": FLIP_FIELDS.size(),
		"never_flip_fields": NEVER_FLIP_FIELDS.size(),
		"wound_subjects": WOUND_SUBJECTS.size(),
		"diagnosis_states": DIAGNOSIS_STATES.size(),
		"fixture_legs": fixture_legs().size()}


static func validate() -> Array:
	var errs: Array = []
	if FIELDS.size() != 10 or SUBJECTS.size() != 5:
		errs.append("table shape")
	for field in FIELDS:
		if not TABLE.has(field):
			errs.append("missing field " + field)
			continue
		for subject_class in SUBJECTS:
			if grade(field, subject_class) not in GRADES:
				errs.append("grade " + field + "/" \
					+ subject_class)
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	# Tells preserved, secrets uncertified.
	if grade("thoughts_preferences", "citizen") != "exact" \
			or grade("age_birth", "citizen") != "exact":
		errs.append("citizen tells rounded away")
	if grade("knowledge_tab", "alias") != "hidden" \
			or grade("age_birth", "alias") != "stale":
		errs.append("alias certified")
	if grade("thoughts_preferences", "hostile") != "hidden":
		errs.append("hostile thoughts shown")
	# Wound gating: undiagnosed cause/syndrome hidden, diagnosed
	# exact, for every wound subject class.
	for ws in WOUND_SUBJECTS:
		var und: Dictionary = wound_disclosure(ws,
			"undiagnosed", "vampire_bite")
		if str(und["cause_grade"]) != "hidden" \
				or str(und["syndrome_grade"]) != "hidden" \
				or str(und["internal_grade"]) != "hidden":
			errs.append("undiagnosed wound leak " + ws)
		var dia: Dictionary = wound_disclosure(ws,
			"diagnosed", "vampire_bite")
		if str(dia["cause_grade"]) != "exact":
			errs.append("diagnosed wound not exact " + ws)
	# Revelation: accusation flips nothing, never-flip holds,
	# non-witness keeps stale, interrogation flips the flip set.
	for field in FLIP_FIELDS + NEVER_FLIP_FIELDS:
		if bool(revelation_flip(field, "accusation")["flips"]):
			errs.append("accusation flip " + field)
	for field in NEVER_FLIP_FIELDS:
		if bool(revelation_flip(field, "interrogation")["flips"]):
			errs.append("never-flip flipped " + field)
	if bool(revelation_flip("name", "interrogation",
			false)["flips"]):
		errs.append("non-witness learned")
	if not bool(revelation_flip("name", "interrogation")["flips"]):
		errs.append("interrogation name flip")
	if bool(revelation_flip("profession_cover", "death")["flips"]):
		errs.append("death profession flip")
	# Thought staleness boundary.
	if not bool(thought_disclosure(THOUGHT_RETENTION_TICKS,
			"citizen")["visible"]):
		errs.append("thought at retention hidden")
	if bool(thought_disclosure(THOUGHT_RETENTION_TICKS + 1,
			"citizen")["visible"]):
		errs.append("thought past retention shown")
	if absence_is_tell(THOUGHT_WINDOW_TICKS - 1, "citizen"):
		errs.append("absence tell before window")
	return errs
