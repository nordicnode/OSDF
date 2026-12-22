class_name PanelSymmetryForms
extends RefCounted

## Prompt 16.24 sole owner: panel symmetry
## forms -- owner/owned and assignment
## reciprocity, unassign inverse asymmetry,
## the symmetry layer only. Distinct
## file/class from Prompt 16 InspectionModes
## (inspection_modes.gd), Prompt 16.1
## ViewModeActions (view_mode_actions.gd),
## Prompt 16.2 nearest-creature selection
## (inspection_modes.gd), Prompt 16.3
## BuildingContents (building_contents.gd),
## Prompt 16.4 ViewCreatureSubviews
## (view_creature_subviews.gd), Prompt 16.5
## ViewUnitDisclosure
## (view_unit_disclosure.gd), Prompt 16.6
## PanelSubjectInvalidation
## (panel_subject_invalidation.gd), Prompt
## 16.7 PanelFactProvenance
## (panel_fact_provenance.gd), Prompt 16.8
## ProfileIdentityContinuity
## (profile_identity_continuity.gd), Prompt
## 16.9 ThoughtPanelProvenance
## (thought_panel_provenance.gd), Prompt
## 16.10 BuildingMaterialPartitions
## (building_material_partitions.gd), Prompt
## 16.11 ObservableIntent
## (observable_intent.gd), Prompt 16.12
## PanelSubReferenceCleanup
## (panel_sub_reference_cleanup.gd), Prompt
## 16.13 BuildingExitFates
## (building_exit_fates.gd), Prompt 16.14
## BuildingPropertyPartitions
## (building_property_partitions.gd), Prompt
## 16.15 UnitPropertyPanel
## (unit_property_panel.gd), Prompt 16.16
## UnitPanelScaleTier
## (unit_panel_scale_tier.gd), Prompt 16.17
## BuildingContentsScale
## (building_contents_scale.gd), Prompt
## 16.18 PanelInvalidationPrecedence
## (panel_invalidation_precedence.gd), Prompt
## 16.19 RelationshipEdgeIdentity
## (relationship_edge_identity.gd), Prompt
## 16.20 ViewScreenKnowledgeCeilings
## (view_screen_knowledge_ceilings.gd),
## Prompt 16.21 BuildingLifecycleTransitions
## (building_lifecycle_transitions.gd),
## Prompt 16.22 UnitRecordAttribution
## (unit_record_attribution.gd) and Prompt
## 16.23 PanelAbsenceForms
## (panel_absence_forms.gd), whose owners
## stay untouched and are re-validated
## preserved in the gate; no earlier panel
## symmetry-form owner existed.
## Cited never restated: host Prompt 16.23,
## the single symmetry record template
## 70.39 (a-N36: subject/surface class,
## direction form (reciprocal/two-way,
## one-way, asymmetric
## cost/visibility/access, mirrored/rotated
## equivalent, sign/orientation
## convention), forward rule/effect,
## reverse rule/effect, back-reference and
## rendering per side, reciprocal
## obligation, persistence and
## save/load/retire/mode-transfer survival,
## VERIFY ID and interim label),
## subordinate registers 140.24 and 444.21
## by label only, and fixture contract 6.14.
## This insert mints no rival symmetry
## vocabulary and prints only its own rows
## instantiating the 70.39 template; built
## before 70.39 lands, its rows print
## labelled interim and the build reports
## PARTIAL naming 70.39. No faithful quirk
## -- a one-way assignment rendering as
## mutual, unassign restoring a prior state
## no row preserved, or a spouse or noble
## link showing a back-reference it does
## not carry -- is silently preserved or
## fixed; each is ruled repaired interim
## below. PARTIAL naming the 1 open row
## VERIFY-44.22-16-24-symmetry (owner
## Prompt 16.24, type EVIDENCE, deadline
## before consumers rely on this insert):
## classic 0.47.05 direction form,
## reciprocity, asymmetric
## cost/visibility/access, mirrored/rotated
## form and sign/orientation convention
## for every row below are unpinned, no
## remembered classic behaviour is baked
## in, every interim row is interim,
## project-chosen and non-classic, and
## while the row is open this prompt and
## its consumers report PARTIAL naming it,
## never pass. Owner not yet wired into
## any live panel system.

const PROMPT_OWNER := "16.24"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-44.22-16-24-symmetry"
const VRF_IDS: Array[String] = [VRF_ID]
# Surfaces crossed with direction forms
# interim. Rows are aspects of 1 relation,
# not exclusive classes: a relation may
# carry a back-reference, one-way
# obligation, asymmetric visibility and an
# asymmetric inverse at once, and no row
# inherits another row's fields.
const SURFACES: Array[String] = [
	"owner_owned", "room_building_assignment",
	"noble_subject", "spouse"]
const FORMS: Array[String] = [
	"reciprocal", "one_way",
	"asymmetric_visibility",
	"assign_unassign_inverse"]
# Standing per surface and form interim.
# Impossible combinations print as
# impossible: noble authority is never a
# mutual reciprocal obligation, a spouse
# link is never one-way, and spouse has
# no assign/unassign inverse pair.
const MATRIX := {
	"owner_owned": {
		"reciprocal": "reciprocal_back_reference",
		"one_way": "one_way",
		"asymmetric_visibility": "asymmetric_visibility",
		"assign_unassign_inverse": "inverse_pair"},
	"room_building_assignment": {
		"reciprocal": "reciprocal_back_reference",
		"one_way": "one_way",
		"asymmetric_visibility": "asymmetric_visibility",
		"assign_unassign_inverse": "inverse_pair"},
	"noble_subject": {
		"reciprocal": "impossible",
		"one_way": "one_way",
		"asymmetric_visibility": "asymmetric_visibility",
		"assign_unassign_inverse": "inverse_pair"},
	"spouse": {
		"reciprocal": "reciprocal_back_reference",
		"one_way": "impossible",
		"asymmetric_visibility": "asymmetric_visibility",
		"assign_unassign_inverse": "impossible"}}
const SURFACE_ROWS := {
	"owner_owned": {
		"subject": "the owner and owned relation as read in panels interim, owner side and owned side named separately",
		"parties": "both parties interim: the owner on the forward side and the owned unit or item on the reverse side; neither side is absent while the relation stands",
		"forward": "forward interim: the owner's panel lists the owned, and ownership effects run owner to owned exactly as their own rows state",
		"reverse": "reverse interim: the owned side shows its owner as a back-reference only; the owned does not own the owner, and no reverse ownership effect exists in words",
		"rendering": "owner side interim lists owned by name; owned side interim prints owned by with the owner name; the 2 lines are back-references, never mutual ownership wording",
		"obligation": "no reciprocal obligation interim in words: the back-reference carries no duty, access or control back to the owned side beyond its own rowed lines"},
	"room_building_assignment": {
		"subject": "the room and building assignment relation as read in panels interim, room side and assignee side named separately",
		"parties": "both sides interim: the room or building on the forward side and the assignee on the reverse side; an unassigned side is the host prompt's row, cited and not restated here",
		"forward": "forward interim: the room or building panel shows its assignee, and assignment effects run room to assignee exactly as their own rows state",
		"reverse": "reverse interim: the assignee's panel shows the assigned room or building as a back-reference only; the assignee does not assign the room, and no reverse assignment effect exists in words",
		"rendering": "room side interim prints assigned to with the assignee name; assignee side interim prints assigned room or building with its name; neither line renders the assignment as mutual",
		"obligation": "no reciprocal obligation interim in words: assignment back-reference alone grants the assignee no assignment control over the room or building"},
	"noble_subject": {
		"subject": "the noble and subject link as read in panels interim, noble side and subject side named separately",
		"parties": "both parties interim: the noble position holder on the forward side and the subject on the reverse side",
		"forward": "forward interim: the noble side carries the authority and demand effects exactly as their own rows state, running noble to subject",
		"reverse": "reverse interim: the subject side may print the noble as a back-reference where rowed; the subject holds no authority over the noble, and no reverse authority effect exists in words",
		"rendering": "noble side interim prints the position and its subject-facing lines; subject side interim prints the noble back-reference only where carried, never a mutual-authority line and never a back-reference the link does not carry",
		"obligation": "no reciprocal obligation interim in words: subject back-reference creates no command, demand or appointment power over the noble"},
	"spouse": {
		"subject": "the spouse link as read in panels interim, each spouse a named side",
		"parties": "both parties interim: spouse on the forward side and spouse on the reverse side, interchangeable as parties and never as a one-way pair",
		"forward": "forward interim: the first spouse's panel prints the second as spouse, with effects exactly as their own rows state",
		"reverse": "reverse interim: the second spouse's panel prints the first as spouse with the same standing; the reverse direction is a real row, never a refusal and never assumed from the forward line alone",
		"rendering": "each side interim prints spouse of with the other name; both lines carry the back-reference, and neither side prints a holder, owner or assignee line for the other",
		"obligation": "reciprocal obligation interim only as its own rows state it: reciprocity of the link itself invents no duty, access or control in either direction"}}
const FORM_ROWS := {
	"reciprocal": {
		"template_form": "reciprocal/two-way interim in 70.39 terms: the back-reference runs both ways while obligation stays exactly as the surface row states",
		"forward_effect": "forward direction interim prints and acts exactly as the surface forward rule states, no stronger for being reciprocated",
		"reverse_effect": "reverse direction interim prints the back-reference exactly as the surface reverse rule states; reciprocal rendering never upgrades a one-way obligation into a mutual one",
		"persistence": "reciprocal back-reference persists interim as of the saved moment; load never invents the missing half of a half-carried link"},
	"one_way": {
		"template_form": "one-way interim in 70.39 terms: effect, cost, access and obligation run in the forward direction only",
		"forward_effect": "forward direction interim carries the whole effect and any rowed cost or access; the forward panel may display, select and act exactly as rowed",
		"reverse_effect": "no reverse effect interim in words: the reverse panel displays the back-reference only where carried and refuses or omits reverse actions exactly as rowed, never rendering the relation as mutual",
		"persistence": "one-way direction persists interim across save, load, retire and mode transfer without symmetrising into a two-way relation on reload"},
	"asymmetric_visibility": {
		"template_form": "asymmetric visibility interim in 70.39 terms, rowed apart from asymmetric existence: the relation may exist both ways while only 1 panel may show it",
		"forward_effect": "forward panel interim shows the relation where its knowledge and access rows allow; visibility grants no extra effect",
		"reverse_effect": "reverse panel interim may withhold, omit or refuse the line exactly as rowed while the relation still exists; withheld visibility never deletes the link and never proves it one-way",
		"persistence": "visibility asymmetry persists interim as of the saved moment; load, retire and mode transfer neither symmetrise visibility nor convert withheld into absent"},
	"assign_unassign_inverse": {
		"template_form": "assign and unassign inverse pair interim in 70.39 terms: an asymmetric inverse, never an exact undo unless a row proves the prior state survives to be restored, which no row here does",
		"forward_effect": "assigning interim names what it displaces: a prior assignee, owner or holder displaced by assignment is ended by that assignment, and the displaced state is not preserved for restoration",
		"reverse_effect": "unassigning interim leaves the relation empty and restores nothing: it does not restore a displaced prior assignee, owner or holder, does not rewind effects already run, and refuses exactly where its own row refuses",
		"persistence": "assignment residue persists interim as of the saved moment: an unassigned relation stays unassigned and a displaced prior party stays displaced across save, load, retire and mode transfer"}}
const HAZARDS := {
	"one_way_assignment_rendering_as_mutual": "repaired",
	"unassign_restoring_unpreserved_prior_state": "repaired",
	"spouse_or_noble_back_reference_not_carried": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"owner_owned_read_from_both_sides",
	"room_assignment_read_from_both_sides",
	"noble_subject_read_from_both_sides",
	"spouse_read_from_both_sides",
	"assign_unassign_round_trip"]
const SAVE_LOAD := "save, load, retire and mode transfer preserve every direction form and assignment residue as of the saved moment interim: reciprocal stays reciprocal, one-way stays one-way, asymmetric visibility stays asymmetric and displaced prior parties stay displaced, without symmetrising panel relations on reload"
const CORRECTION := "contradicting evidence reopens the row and re-runs its Check interim; corrections supersede in the printed form and reach every consumer the original reached, never by silent edit of 1 consumer"
const MIRRORED_SIGN := "no mirrored or rotated equivalence and no sign or orientation convention is assumed interim: panel relations carry no mirrored form, the forward direction is the rowed positive direction, and the reverse direction is its own row, never a sign-flipped equivalent of the forward row"


static func symmetry_row(surface: String,
		form: String) -> Dictionary:
	# Prompt 6.14 assertable surface: the full
	# 70.39 symmetry tuple for 1 surface
	# crossed with 1 direction form. Host
	# Prompt 16.23 cited, restated none.
	if surface not in SURFACES:
		return {"standing": "rejected_unknown_surface",
			"interim": true, "verify": [VRF_ID]}
	if form not in FORMS:
		return {"standing": "rejected_unknown_form",
			"interim": true, "verify": [VRF_ID]}
	var s: Dictionary = SURFACE_ROWS[surface]
	var f: Dictionary = FORM_ROWS[form]
	var standing := str(MATRIX[surface][form])
	var impossible: bool = standing == "impossible"
	var forward := str(s["forward"]) + "; " \
		+ str(f["forward_effect"])
	var reverse := str(s["reverse"]) + "; " \
		+ str(f["reverse_effect"])
	var rendering := str(s["rendering"])
	var obligation := str(s["obligation"])
	if impossible:
		forward = "impossible combination, printed as impossible interim: " \
			+ _impossible_reason(surface, form) \
			+ "; no forward rule is printed for an impossible row and no other row's rule is borrowed"
		reverse = "no reverse rule interim in words: an impossible row runs in neither direction and its impossible marking persists"
		rendering = "no rendering interim in words on either side: an impossible row prints no line and no back-reference"
		obligation = "no reciprocal obligation interim in words: an impossible row obliges neither party"
	return {"surface": surface, "form": form,
		"subject_surface_class": str(s["subject"]) \
			+ (" (impossible combination, printed as impossible)" if impossible else ""),
		"standing": standing,
		"parties_or_sides": str(s["parties"]),
		"direction_form": str(f["template_form"]),
		"forward_rule_effect": forward,
		"reverse_rule_effect": reverse,
		"back_reference_and_rendering_per_side": rendering,
		"reciprocal_obligation": obligation,
		"mirrored_rotated_sign_orientation": MIRRORED_SIGN,
		"persistence": str(f["persistence"]),
		"correction": CORRECTION,
		"feedback_surface": "surface shows the " + surface \
			+ " relation in the " + form + " form interim, rendered per side exactly as rowed; identical symmetry rows present identical surfaces from the same side and no surface presents interim as classic",
		"save_load_retire_mode_fate": SAVE_LOAD,
		"template_cited": "70.39",
		"host_cited": "16.23",
		"parallel_registers_cited": "140.24 and 444.21 by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func _impossible_reason(surface: String,
		form: String) -> String:
	if surface == "noble_subject":
		return "noble authority is one-way and never a mutual reciprocal obligation, so the " \
			+ form + " form cannot arise on the noble and subject link"
	return "a spouse link is reciprocal by its own row and has no assign or unassign action, so the " \
		+ form + " form cannot arise on the spouse link"


static func fixture_legs() -> Array:
	# Prompt 6.14 fixture legs for the Check:
	# owner, room, noble and spouse relations
	# read from both sides through assign and
	# unassign, with reciprocal, one-way,
	# asymmetric, mirrored or rotated and
	# sign-flipped forms as negative controls,
	# never a single undisturbed happy path
	# alone.
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked staged panels with owner and owned, room and assignee, noble and subject and spouse relations read from both sides, plus an assign then unassign round trip over a displaced prior assignee",
			"negative_assertions": [
				"a one-way assignment renders as mutual on either panel",
				"unassign restores a prior assignee, owner or holder that no row preserved",
				"a spouse or noble link shows a back-reference it does not carry",
				"reciprocal collapses with one-way, or an asymmetric inverse collapses with an exact undo without a row",
				"mirrored or rotated equivalence or a sign or orientation convention is assumed without a row",
				"a reverse direction has no rule, or asymmetric visibility collapses into asymmetric existence",
				"an interim symmetry rule is presented as classic"],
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
			var standing := str(symmetry_row(
				surface, form)["standing"])
			counts[standing] = int(counts.get(standing, 0)) + 1
	return {"surfaces": SURFACES.size(),
		"forms": FORMS.size(),
		"rows": SURFACES.size() * FORMS.size(),
		"reciprocal_back_reference_rows": int(counts.get("reciprocal_back_reference", 0)),
		"one_way_rows": int(counts.get("one_way", 0)),
		"asymmetric_visibility_rows": int(counts.get("asymmetric_visibility", 0)),
		"inverse_pair_rows": int(counts.get("inverse_pair", 0)),
		"impossible_rows": int(counts.get("impossible", 0)),
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size()}


static func validate() -> Array:
	var errs: Array = []
	var c := census()
	if int(c["surfaces"]) != 4 \
			or int(c["forms"]) != 4 \
			or int(c["rows"]) != 16 \
			or int(c["reciprocal_back_reference_rows"]) != 3 \
			or int(c["one_way_rows"]) != 3 \
			or int(c["asymmetric_visibility_rows"]) != 4 \
			or int(c["inverse_pair_rows"]) != 3 \
			or int(c["impossible_rows"]) != 3 \
			or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 5:
		errs.append("census " + str(c))
	# Every row prints the full 70.39 tuple:
	# subject, parties, direction form,
	# forward and reverse rules, rendering
	# per side, obligation, mirrored/sign,
	# persistence, citations exact.
	for surface in SURFACES:
		for form in FORMS:
			var r := symmetry_row(surface, form)
			if str(r["subject_surface_class"]).is_empty() \
					or str(r["parties_or_sides"]).is_empty() \
					or str(r["direction_form"]).is_empty() \
					or str(r["forward_rule_effect"]).is_empty() \
					or str(r["reverse_rule_effect"]).is_empty() \
					or str(r["back_reference_and_rendering_per_side"]).is_empty() \
					or str(r["reciprocal_obligation"]).is_empty() \
					or not str(r["mirrored_rotated_sign_orientation"]).contains("no mirrored") \
					or str(r["persistence"]).is_empty() \
					or not str(r["correction"]).contains("supersede") \
					or str(r["feedback_surface"]).is_empty() \
					or not str(r["save_load_retire_mode_fate"]).contains("without symmetrising") \
					or str(r["template_cited"]) != "70.39" \
					or str(r["host_cited"]) != "16.23" \
					or r["verify"] != [VRF_ID] \
					or not bool(r["interim"]):
				errs.append("tuple " + surface + form)
	# Samples: one-way never renders mutual,
	# unassign restores nothing, spouse is
	# reciprocal and never one-way, noble
	# authority is never mutual, asymmetric
	# visibility is not asymmetric existence,
	# and impossible rows print impossible.
	var room_one := symmetry_row("room_building_assignment", "one_way")
	if str(room_one["standing"]) != "one_way" \
			or not str(room_one["reverse_rule_effect"]).contains("never rendering the relation as mutual") \
			or not str(room_one["back_reference_and_rendering_per_side"]).contains("neither line renders the assignment as mutual"):
		errs.append("one way room")
	var inverse := symmetry_row("room_building_assignment", "assign_unassign_inverse")
	if str(inverse["standing"]) != "inverse_pair" \
			or not str(inverse["forward_rule_effect"]).contains("names what it displaces") \
			or not str(inverse["reverse_rule_effect"]).contains("restores nothing") \
			or not str(inverse["direction_form"]).contains("never an exact undo"):
		errs.append("inverse pair")
	var spouse := symmetry_row("spouse", "reciprocal")
	if str(spouse["standing"]) != "reciprocal_back_reference" \
			or not str(spouse["reverse_rule_effect"]).contains("same standing"):
		errs.append("spouse reciprocal")
	var asym := symmetry_row("owner_owned", "asymmetric_visibility")
	if str(asym["standing"]) != "asymmetric_visibility" \
			or not str(asym["direction_form"]).contains("apart from asymmetric existence") \
			or not str(asym["reverse_rule_effect"]).contains("never deletes the link"):
		errs.append("asymmetric visibility")
	if str(symmetry_row("noble_subject", "reciprocal")["standing"]) != "impossible" \
			or str(symmetry_row("spouse", "one_way")["standing"]) != "impossible" \
			or str(symmetry_row("spouse", "assign_unassign_inverse")["standing"]) != "impossible":
		errs.append("impossible rows")
	if str(symmetry_row("nope", "one_way")["standing"]) \
			!= "rejected_unknown_surface" \
			or str(symmetry_row("spouse", "nope")["standing"]) \
			!= "rejected_unknown_form":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs
