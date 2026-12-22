class_name PanelIdentityForms
extends RefCounted

## Prompt 16.38 sole owner: panel
## identity forms -- room, zone and
## assignment bearer, overlapping
## duplicates and mistaken assignment
## targets, the identity layer only.
## Distinct file and class
## PanelIdentityForms from Prompt 16.37
## PanelReversibilityForms
## (panel_reversibility_forms.gd) and
## every earlier panel owner 16 to 16.36
## named in that file and its
## predecessors, whose owners stay
## untouched and are re-validated
## preserved in the gate; no earlier
## panel designated-area identity-form
## owner existed.
##
## Cited never restated: host Prompt 16.37
## exactly as the spec states for 16.38,
## the single identity record template
## 70.53 (identity bearer, identifying
## marks, continuity through change,
## duplicates and copies, mistaken
## identity, recognition, identity loss
## and transfer, identity recording,
## boundary persistence, unknown and
## unmapped identity representation,
## VERIFY status per row), Prompt 70.29
## by label only, subordinate registers
## 140.38 and 444.35 by label only, and
## fixture contract 6.14. This insert
## mints no rival identity vocabulary and
## prints only its own rows instantiating
## the 70.53 template; built before 70.53
## lands, its rows print labelled interim
## and the build reports PARTIAL naming
## 70.53.
##
## No faithful quirk -- overlapping zones
## double-counting one bearer, an
## assignment moving to an identical bed
## or room, a resized zone minting a
## duplicate that retains the owner, or a
## removed room assignment surviving onto
## its successor -- is silently preserved
## or fixed; each of the exactly 4
## hazards is ruled repaired interim
## below, labelled interim, project-chosen
## and non-classic, and no 5th hazard is
## invented. PARTIAL naming the 1 open row
## VERIFY-58-01-F22-16-38-identity
## (owner Prompt 16.38, type EVIDENCE,
## deadline before consumers rely on this
## insert): classic 0.47.05 bearer,
## marks, continuity, duplicate, mistaken,
## recognition, loss and transfer rules
## for every row below are unpinned, no
## remembered classic behaviour and no
## invented classic identity behaviour are
## baked in, every interim row is
## interim, project-chosen and non-classic,
## and while the row is open
## this prompt and its consumers report
## PARTIAL naming it, never pass. Owner
## not yet wired into any live panel
## system.


const PROMPT_OWNER := "16.38"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-58-01-F22-16-38-identity"
const VRF_IDS: Array[String] = [VRF_ID]
const SURFACES: Array[String] = [
	"room_zone_designation_removal",
	"stockpile_workshop_settings",
	"bed_seat_table_assignment",
	"panel_resizing_redesignation"]
const FORMS: Array[String] = [
	"identity_bearer",
	"identifying_marks",
	"continuity_through_change",
	"duplicates_copies",
	"mistaken_identity",
	"recognition",
	"identity_loss_transfer",
	"identity_recording"]
const STEPS: Array[String] = [
	"standing", "on_change",
	"across_boundary"]
const MATRIX := {
	"room_zone_designation_removal": {
		"identity_bearer": "bearer_designation", "identifying_marks": "marks_designation",
		"continuity_through_change": "continuity_designation", "duplicates_copies": "duplicates_designation",
		"mistaken_identity": "mistaken_designation", "recognition": "recognition_designation",
		"identity_loss_transfer": "loss_designation", "identity_recording": "recording_designation"
	},
	"stockpile_workshop_settings": {
		"identity_bearer": "bearer_settings", "identifying_marks": "marks_settings",
		"continuity_through_change": "continuity_settings", "duplicates_copies": "duplicates_settings",
		"mistaken_identity": "mistaken_settings", "recognition": "recognition_settings",
		"identity_loss_transfer": "loss_settings", "identity_recording": "recording_settings"
	},
	"bed_seat_table_assignment": {
		"identity_bearer": "bearer_assignment", "identifying_marks": "marks_assignment",
		"continuity_through_change": "continuity_assignment", "duplicates_copies": "duplicates_assignment",
		"mistaken_identity": "mistaken_assignment", "recognition": "recognition_assignment",
		"identity_loss_transfer": "loss_assignment", "identity_recording": "recording_assignment"
	},
	"panel_resizing_redesignation": {
		"identity_bearer": "bearer_resizing", "identifying_marks": "marks_resizing",
		"continuity_through_change": "continuity_resizing", "duplicates_copies": "duplicates_resizing",
		"mistaken_identity": "mistaken_resizing", "recognition": "recognition_resizing",
		"identity_loss_transfer": "loss_resizing", "identity_recording": "recording_resizing"
	}}
const SURFACE_ROWS := {
	"room_zone_designation_removal": {
		"identity": "identity interim: 1 room or zone designation or removal by room, zone, area, owner and overlapping designation identity, before and after",
		"bearer": "bearer interim: designation mints the room or zone bearer as rowed, or no bearer in words; removal ends identity or leaves a recognisable predecessor only as rowed, never assumed",
		"marks": "marks interim: area, furnishing, owner and designation marks distinguish overlapping and adjacent zones and 2 identical rooms as rowed, or no marks in words; identical marks never merge 2 bearers",
		"continuity": "continuity interim: the same bearer continues through designation change only as rowed; a resized or re-designated zone prints same bearer or a copy as rowed, and overlapping zones double-counting one bearer is rejected",
		"duplicates": "duplicates interim: duplicate and copy designations print distinct from same, with their own bearer or no duplicate ruling in words; duplicate designations never double-count 1 bearer",
		"mistaken": "mistaken interim: an assignment mistaking 1 room or zone for another is marked mistaken, never silently rebound; an assignment moving to an identical bed or room is rejected, or no mistaken marking in words",
		"recognition": "recognition interim: what recognises a space as this room or zone and its owner prints as rowed, or no recognition in words; recognised distinct from unrecognised and from mistaken",
		"loss": "loss interim: identity lost on removal or transferred to a successor designation prints as rowed, or no loss ruling in words; a removed room assignment surviving onto its successor is rejected, and lost distinct from transferred",
		"recording": "recording interim: minting, continuing, splitting, merging, duplicating, copying, mistaking, recognising, losing and transferring record with bearer, marks, owner and overlap state",
		"display": "identity display interim: the panel states the room or zone, area and furnishing marks, owner and overlap or duplicate warning and same, duplicate, copy, mistaken, recognised, unrecognised, transferred, lost and no-identity state"
	},
	"stockpile_workshop_settings": {
		"identity": "identity interim: 1 stockpile or workshop setting by pile, workshop, area, settings and overlapping designation identity",
		"bearer": "bearer interim: settings bind to the designation bearer or its area only as rowed, or no bearer in words; copied settings print whether they duplicate the bearer, never assumed",
		"marks": "marks interim: area, settings and designation marks tell identical stockpiles apart as rowed, or no marks in words; identical settings never merge 2 bearers",
		"continuity": "continuity interim: the settings bearer continues through area and setting change only as rowed; overlapping zones double-counting one bearer is rejected for overlapping piles",
		"duplicates": "duplicates interim: copied settings and duplicate piles print duplicate or copy distinct from same, or no duplicate ruling in words; duplicates never double-count 1 bearer",
		"mistaken": "mistaken interim: settings applied to an identical neighbouring pile or workshop are marked mistaken, never silently rebound, or no mistaken marking in words",
		"recognition": "recognition interim: what recognises this stockpile or workshop and its settings prints as rowed, or no recognition in words; recognised distinct from unrecognised and mistaken",
		"loss": "loss interim: settings identity lost on removal or transferred to a successor pile prints as rowed, or no loss ruling in words; lost distinct from transferred and no settings survive unrowed",
		"recording": "recording interim: binding, copying, duplicating, mistaking, recognising, losing and transferring settings record with bearer, marks, area and settings",
		"display": "identity display interim: the panel states the stockpile or workshop, area marks, settings and overlap or duplicate warning and same, duplicate, copy, mistaken, recognised, unrecognised, transferred, lost and no-identity state"
	},
	"bed_seat_table_assignment": {
		"identity": "identity interim: 1 bed, seat or table assignment by furnishing, room, owner or assignee and overlapping designation identity",
		"bearer": "bearer interim: an assignment binds to 1 furnishing bearer and 1 assignee as rowed, or no bearer in words; removal of the assigned bearer prints its ruling, never a silent move",
		"marks": "marks interim: furnishing, room and assignee marks exclude a look-alike furnishing as rowed, or no marks in words; 2 identical beds or rooms stay 2 bearers",
		"continuity": "continuity interim: the assignment bearer continues through furnishing and room change only as rowed; an assignment moving to an identical bed or room is rejected",
		"duplicates": "duplicates interim: duplicate assignments to 1 furnishing print duplicate distinct from same, or no duplicate ruling in words; duplicates never double-count 1 bearer",
		"mistaken": "mistaken interim: an assignment mistaking 1 bed, seat, table or room for another is marked mistaken, never silently rebound; an assignment moving to an identical bed or room is rejected, or no mistaken marking in words",
		"recognition": "recognition interim: what recognises this furnishing, room and assignee prints as rowed, or no recognition in words; recognised distinct from unrecognised and mistaken",
		"loss": "loss interim: assignment identity lost when the bearer is removed or transferred to a successor prints as rowed, or no loss ruling in words; a removed room assignment surviving onto its successor is rejected",
		"recording": "recording interim: binding, duplicating, mistaking, recognising, losing and transferring assignments record with furnishing, room, assignee and marks",
		"display": "identity display interim: the panel states the assignment, furnishing and room marks, assignee and overlap or duplicate warning and same, duplicate, copy, mistaken, recognised, unrecognised, transferred, lost and no-identity state"
	},
	"panel_resizing_redesignation": {
		"identity": "identity interim: 1 panel-driven resizing or re-designation by room, zone, area before and after, owner and overlapping designation identity",
		"bearer": "bearer interim: resizing continues the same bearer or mints a new 1 only as rowed, or no bearer in words; a resized zone minting a duplicate that retains the owner is rejected",
		"marks": "marks interim: area before and after, owner, settings and designation marks distinguish the resized bearer from neighbours as rowed, or no marks in words",
		"continuity": "continuity interim: continuity through resizing and re-designation prints same, duplicate, copy or revived only as rowed; re-designating the same area never silently revives or duplicates the bearer",
		"duplicates": "duplicates interim: a resized or re-designated duplicate prints duplicate or copy distinct from same, or no duplicate ruling in words; a resized zone minting a duplicate that retains the owner is rejected",
		"mistaken": "mistaken interim: resizing or re-designating an identical neighbouring room or zone is marked mistaken, never silently rebound, or no mistaken marking in words",
		"recognition": "recognition interim: what recognises the resized space as this room or zone and which owner and settings survive prints as rowed, or no recognition in words",
		"loss": "loss interim: identity lost on removal or transferred to a successor designation after resizing prints as rowed, or no loss ruling in words; a removed room assignment surviving onto its successor is rejected",
		"recording": "recording interim: resizing, re-designating, duplicating, copying, mistaking, recognising, losing and transferring record with bearer, marks, area, owner and settings",
		"display": "identity display interim: the panel states the resized room or zone, area marks, owner and overlap or duplicate warning and same, duplicate, copy, mistaken, recognised, unrecognised, transferred, lost and no-identity state"
	}
}
const FORM_ROWS := {
	"identity_bearer": {
		"template_form": "identity bearer interim in 70.53 terms: what bears room, zone, stockpile and assignment identity, distinct from marks",
		"behaviour": "behaviour interim: every row names its bearer or no bearer in words; no-identity carries no bearer, marks, recognition or transfer; same, duplicate, copy, mistaken, recognised, unrecognised, transferred, lost and no-identity each print as themselves"},
	"identifying_marks": {
		"template_form": "identifying marks interim in 70.53 terms: area, furnishing, owner and designation marks, distinct from bearer",
		"behaviour": "behaviour interim: marks print as rowed or no marks in words; identical marks never merge 2 bearers and overlapping or adjacent zones stay distinguishable; same, duplicate, copy, mistaken, recognised, unrecognised, transferred, lost and no-identity each print as themselves"},
	"continuity_through_change": {
		"template_form": "continuity through change interim in 70.53 terms: same bearer through designation, resizing, removal and re-designation, distinct from duplicates",
		"behaviour": "behaviour interim: continuity prints as rowed; same treated as new is rejected and a resized bearer prints same or copy only as rowed; same, duplicate, copy, mistaken, recognised, unrecognised, transferred, lost and no-identity each print as themselves"},
	"duplicates_copies": {
		"template_form": "duplicates and copies interim in 70.53 terms: duplicate designation and copied settings counting, distinct from same",
		"behaviour": "behaviour interim: duplicate and copy print distinct from same; overlapping zones double-counting one bearer is rejected and a resized zone minting a duplicate that retains the owner is rejected; same, duplicate, copy, mistaken, recognised, unrecognised, transferred, lost and no-identity each print as themselves"},
	"mistaken_identity": {
		"template_form": "mistaken identity interim in 70.53 terms: assignment to the wrong room, bed or zone, distinct from recognition",
		"behaviour": "behaviour interim: mistaken identity is marked, never silently rebound; an assignment moving to an identical bed or room is rejected and mistaken distinct from recognised; same, duplicate, copy, mistaken, recognised, unrecognised, transferred, lost and no-identity each print as themselves"},
	"recognition": {
		"template_form": "recognition interim in 70.53 terms: recognising this room, zone, owner or assignee, distinct from mistaken identity",
		"behaviour": "behaviour interim: recognition prints as rowed or no recognition in words; recognised distinct from unrecognised and the reverse is rejected; same, duplicate, copy, mistaken, recognised, unrecognised, transferred, lost and no-identity each print as themselves"},
	"identity_loss_transfer": {
		"template_form": "identity loss and transfer interim in 70.53 terms: loss on removal and transfer to a successor, distinct from continuity",
		"behaviour": "behaviour interim: lost distinct from transferred; transferred no longer bound to the prior bearer, lost denotes no live bearer, and a removed room assignment surviving onto its successor is rejected; same, duplicate, copy, mistaken, recognised, unrecognised, transferred, lost and no-identity each print as themselves"},
	"identity_recording": {
		"template_form": "identity recording interim in 70.53 terms: the surviving record of bearer, marks, continuity, duplicates, mistaken identity, recognition and loss, distinct from display",
		"behaviour": "behaviour interim: minting, continuing, splitting, merging, duplicating, copying, mistaking, recognising, losing and transferring all record bearer, marks and recognition state; same, duplicate, copy, mistaken, recognised, unrecognised, transferred, lost and no-identity each print as themselves"}
}

const UNKNOWN := "unknown and unmapped interim: a bearer, marks, continuity, duplicate, mistaken-identity, recognition or loss fact that is unmapped prints unknown identity with the missing fact named, distinct from no-identity, where no identity is rowed, and from lost; unknown identity is never shown as the same bearer or freely transferable and gets no invented bearer, marks or recognition"
const BOUNDARY := "boundary persistence interim: save, load, retire, transform, transfer and mode transfer preserve bearer, marks, continuity, duplicate and copy ruling, mistaken marking, recognition, loss and transfer and recording state exactly as rowed, or print the recomputation point; no boundary silently duplicates, copies, mistakes, recognises, loses, transfers or invents a bearer"
const JOINT := "joint identity interim: joint changes compose row-by-row per surface, form and step, and overlapping rooms, zones, piles, workshops and assignments each print their own bearer, marks, duplicate and recognition ruling, never ordering accident, and no designation silently duplicates, merges or rebinds another bearer"
const CORRECTION := "contradicting evidence reopens the row and re-runs its Check interim; corrections supersede in the printed form and reach every consumer the original reached, never by silent edit of 1 side of a bearer, marks, continuity, duplicate, mistaken or recognition claim only"
const COMPUTER := "decision and audit record interim: the designated-area owner decides identity state at designation, removal, setting change, assignment, resizing, re-designation, duplication, copying, mistaking, recognising, losing and transferring commit, before any act it gates; the surviving record names the bearer, marks, continuity, duplicate ruling, mistaken marking, recognition, loss ruling, owner, assignee, overlap state, observers and boundary outcome, so a disputed assignment target is audited from the record, never reconstructed from its result alone"
const HAZARDS := {
	"overlapping_zones_double_counting_one_bearer": "repaired",
	"assignment_moving_identical_bed_room": "repaired",
	"resized_zone_duplicate_retains_owner": "repaired",
	"removed_room_assignment_surviving_successor": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"same", "duplicate", "copy",
	"mistaken", "recognised",
	"unrecognised", "transferred",
	"lost", "no_identity"]


static func identity_row(surface: String,
		form: String, step: String) -> Dictionary:
	if surface not in SURFACES:
		return {"standing": "rejected_unknown_surface",
			"interim": true, "verify": [VRF_ID]}
	if form not in FORMS:
		return {"standing": "rejected_unknown_form",
			"interim": true, "verify": [VRF_ID]}
	if step not in STEPS:
		return {"standing": "rejected_unknown_step",
			"interim": true, "verify": [VRF_ID]}
	var s: Dictionary = SURFACE_ROWS[surface]
	var f: Dictionary = FORM_ROWS[form]
	var standing := str(MATRIX[surface][form])
	var behaviour := str(f["behaviour"])
	if step == "standing":
		behaviour += "; step standing interim: bearer, marks, continuity, duplicate ruling, mistaken marking, recognition and loss state prints as rowed"
	elif step == "on_change":
		behaviour += "; step on change interim: minting, continuing, splitting, merging, duplicating, copying, mistaking, recognising, losing, transferring and recording are rowed change events decided before any act they gate"
	else:
		behaviour += "; step across boundary interim: save, load, retire, transform, transfer and mode transfer preserve identity state exactly as rowed or print the recomputation point, and never silently duplicate, copy, mistake, recognise, lose, transfer or invent a bearer at the boundary"
	return {"surface": surface, "form": form,
		"step": step,
		"designated_area_identity": str(s["identity"]),
		"standing": standing,
		"identity_form": str(f["template_form"]),
		"identity_bearer": str(s["bearer"]),
		"identifying_marks": str(s["marks"]),
		"continuity_through_change": str(s["continuity"]),
		"duplicates_copies": str(s["duplicates"]),
		"mistaken_identity": str(s["mistaken"]),
		"recognition": str(s["recognition"]),
		"identity_loss_transfer": str(s["loss"]),
		"identity_recording": str(s["recording"]),
		"computer_timing_record": COMPUTER,
		"boundary_persistence": BOUNDARY,
		"unknown_unmapped": UNKNOWN,
		"joint_identity": JOINT,
		"behaviour": behaviour,
		"correction": CORRECTION,
		"feedback_surface": str(s["display"]) \
			+ "; identical rows present identical surfaces interim, unrowed identity shows no invented bearer, marks or recognition, where a row grants no surface no surface prints in words, and no surface presents interim as classic, a duplicate or copy as the same bearer, a mistaken bearer as recognised, or unmapped identity as freely transferable",
		"template_cited": "70.53",
		"host_cited": "16.37",
		"parallel_registers_cited": "140.38 and 444.35 by label only",
		"neighbour_cited": "70.29 by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}

static func fixture_legs() -> Array:
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked staged same, duplicate, copy, mistaken, recognised, unrecognised, transferred, lost and no-identity designations, settings, assignments and resizings taken through minting, continuing, splitting, merging, duplicating, copying, mistaking, recognising, losing, transferring and boundary steps as negative controls for each other",
			"negative_assertions": [
				"overlapping zones double-count one bearer",
				"an assignment moves to an identical bed or room",
				"a resized zone mints a duplicate that retains the owner",
				"a removed room assignment survives onto its successor",
				"same collapses with duplicate or copy, mistaken with recognised, recognised with unrecognised, or transferred with lost without a row",
				"same is treated as new, duplicate or copy as same, or mistaken as recognised",
				"a no-identity row carries a bearer, marks, recognition or transfer",
				"transferred identity stays bound to the prior bearer, or lost identity denotes a live bearer",
				"unknown identity prints as the same bearer or freely transferable, or invented classic identity behaviour is printed",
				"rival vocabulary against 70.53, host 16.37 restated, a row lacks 70.53 fields, or an interim identity rule is presented as classic"],
			"outside_data_save": true,
			"listed_in_start_playing": false,
			"writes_gamelog_legends_records": false,
			"cleanup": "remove fixture world; play save, "
				+ "legends, gamelog and RNG unchanged",
			"status": "PARTIAL-until-staged-genuine",
			"verify": [VRF_ID]})
	return legs

static func census() -> Dictionary:
	var counts := {}
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var standing := str(identity_row(
					surface, form, step)["standing"])
				counts[standing] = int(counts.get(standing, 0)) + 1
	var by_prefix := {}
	for standing in counts:
		var prefix := str(standing).split("_")[0]
		by_prefix[prefix] = int(by_prefix.get(prefix, 0)) + int(counts[standing])
	return {"surfaces": SURFACES.size(),
		"forms": FORMS.size(),
		"steps": STEPS.size(),
		"rows": SURFACES.size() * FORMS.size() * STEPS.size(),
		"bearer_rows": int(by_prefix.get("bearer", 0)),
		"marks_rows": int(by_prefix.get("marks", 0)),
		"continuity_rows": int(by_prefix.get("continuity", 0)),
		"duplicates_rows": int(by_prefix.get("duplicates", 0)),
		"mistaken_rows": int(by_prefix.get("mistaken", 0)),
		"recognition_rows": int(by_prefix.get("recognition", 0)),
		"loss_rows": int(by_prefix.get("loss", 0)),
		"recording_rows": int(by_prefix.get("recording", 0)),
		"impossible_rows": int(counts.get("impossible", 0)),
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size()}

static func validate() -> Array:
	var errs: Array = []
	var c := census()
	if int(c["surfaces"]) != 4 or int(c["forms"]) != 8 \
			or int(c["steps"]) != 3 or int(c["rows"]) != 96 \
			or int(c["bearer_rows"]) != 12 \
			or int(c["marks_rows"]) != 12 \
			or int(c["continuity_rows"]) != 12 \
			or int(c["duplicates_rows"]) != 12 \
			or int(c["mistaken_rows"]) != 12 \
			or int(c["recognition_rows"]) != 12 \
			or int(c["loss_rows"]) != 12 \
			or int(c["recording_rows"]) != 12 \
			or int(c["impossible_rows"]) != 0 \
			or int(c["hazards"]) != 4 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 9:
		errs.append("census " + str(c))
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var r := identity_row(surface, form, step)
				if str(r["designated_area_identity"]).is_empty() \
						or str(r["identity_form"]).is_empty() \
						or not str(r["identity_bearer"]).contains("bearer") \
						or not str(r["identifying_marks"]).contains("marks") \
						or not str(r["continuity_through_change"]).contains("continuity") \
						or not str(r["duplicates_copies"]).contains("duplicate") \
						or not str(r["mistaken_identity"]).contains("mistaken") \
						or not str(r["recognition"]).contains("recognition") \
						or not str(r["identity_loss_transfer"]).contains("loss") \
						or not str(r["identity_recording"]).contains("recording") \
						or not str(r["computer_timing_record"]).contains("audited from the record") \
						or not str(r["boundary_persistence"]).contains("exactly as rowed") \
						or not str(r["unknown_unmapped"]).contains("never shown as the same bearer") \
						or not str(r["joint_identity"]).contains("row-by-row") \
						or str(r["behaviour"]).is_empty() \
						or not str(r["correction"]).contains("supersede") \
						or not str(r["feedback_surface"]).contains("no invented bearer, marks or recognition") \
						or str(r["template_cited"]) != "70.53" \
						or str(r["host_cited"]) != "16.37" \
						or str(r["parallel_registers_cited"]) != "140.38 and 444.35 by label only" \
						or str(r["neighbour_cited"]) != "70.29 by label only" \
						or r["verify"] != [VRF_ID] \
						or not bool(r["interim"]):
					errs.append("tuple " + surface + form + step)
	var zone := identity_row("room_zone_designation_removal", "duplicates_copies", "standing")
	if not str(zone["continuity_through_change"]).contains("overlapping zones double-counting one bearer is rejected"):
		errs.append("overlap double count")
	var bed := identity_row("bed_seat_table_assignment", "mistaken_identity", "standing")
	if not str(bed["mistaken_identity"]).contains("an assignment moving to an identical bed or room is rejected"):
		errs.append("identical bed")
	var resize := identity_row("panel_resizing_redesignation", "duplicates_copies", "standing")
	if not str(resize["duplicates_copies"]).contains("a resized zone minting a duplicate that retains the owner is rejected"):
		errs.append("resized duplicate owner")
	var removed := identity_row("room_zone_designation_removal", "identity_loss_transfer", "standing")
	if not str(removed["identity_loss_transfer"]).contains("a removed room assignment surviving onto its successor is rejected"):
		errs.append("successor assignment")
	var boundary := identity_row("room_zone_designation_removal", "identity_bearer", "across_boundary")
	if not str(boundary["behaviour"]).contains("never silently duplicate, copy, mistake, recognise, lose, transfer or invent"):
		errs.append("boundary identity")
	if str(identity_row("nope", "identity_bearer", "standing")["standing"]) != "rejected_unknown_surface" \
			or str(identity_row("room_zone_designation_removal", "nope", "standing")["standing"]) != "rejected_unknown_form" \
			or str(identity_row("room_zone_designation_removal", "identity_bearer", "nope")["standing"]) != "rejected_unknown_step":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if HAZARDS.size() != 4:
		errs.append("hazard count")
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs

