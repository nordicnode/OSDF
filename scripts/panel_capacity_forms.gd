class_name PanelCapacityForms
extends RefCounted

## Prompt 16.36 sole owner: panel capacity
## forms -- room and zone occupancy
## capacity, bed, seat and table
## allocation, stockpile and workshop
## quota and resizing, the capacity layer
## only. Distinct file and class
## PanelCapacityForms from Prompt 16.35
## PanelCostForms (panel_cost_forms.gd)
## and every earlier panel owner 16 to
## 16.34 named in that file and its
## predecessors, whose owners stay
## untouched and are re-validated
## preserved in the gate; no earlier panel
## designated-area capacity-form owner
## existed.
##
## Cited never restated: host Prompt 16.35
## exactly as the spec states for 16.36,
## the single capacity record template
## 70.51 (capacity holder and container,
## capacity basis and unit with round 36
## measurement cited for what a number
## means and no invented classic capacity
## numbers, quota and limit, current use
## and occupancy, headroom remaining,
## allocation and reservation, overflow
## and full behaviour, queueing and
## waiting when full, sharing and
## contention, expansion and contraction
## of capacity, capacity recording,
## boundary persistence, unknown and
## unmapped capacity representation,
## VERIFY status per row), subordinate
## registers 140.36 and 444.33 by label
## only, and fixture contract 6.14. This
## insert mints no rival capacity
## vocabulary and prints only its own rows
## instantiating the 70.51 template; built
## before 70.51 lands, its rows print
## labelled interim and the build reports
## PARTIAL naming 70.51.
##
## No faithful quirk -- a room resized
## smaller while its occupants keep places
## beyond the new quota unrecorded, an
## owner reserved bed allocated to another
## occupant while the reservation stands,
## overlapping zones double-counting the
## same tiles toward 2 capacities, or
## stored goods overflowing a full
## stockpile panel with no queueing or
## refusal record -- is silently preserved
## or fixed; each of the exactly 4 hazards
## is ruled repaired interim below,
## labelled interim, project-chosen and
## non-classic, and no 5th hazard is
## invented. PARTIAL naming the 1 open row
## VERIFY-56.22-16-36-capacity (owner
## Prompt 16.36, type EVIDENCE, deadline
## before consumers rely on this insert):
## classic 0.47.05 room and zone basis and
## quota, owner, noble, patient and goods
## reserve, shared-space contention and
## resize, merge and split expansion and
## contraction rules for every row below
## are unpinned, no remembered classic
## behaviour and no invented classic
## capacity, quota or limit numbers are
## baked in, every interim row is interim,
## project-chosen and non-classic, and
## while the row is open this prompt and
## its consumers report PARTIAL naming it,
## never pass. Owner not yet wired into
## any live panel system.

const PROMPT_OWNER := "16.36"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-56.22-16-36-capacity"
const VRF_IDS: Array[String] = [VRF_ID]
const SURFACES: Array[String] = [
	"rooms_zones", "beds_tables_seats_offices",
	"stockpile_workshop_panels",
	"assignment_resizing", "zone_designation"]
const FORMS: Array[String] = [
	"capacity_holder", "capacity_basis",
	"quota_limit", "occupancy", "headroom",
	"allocation_reservation", "overflow_full",
	"queueing_waiting", "sharing_contention",
	"expansion_contraction", "capacity_recording"]
const STEPS: Array[String] = [
	"standing", "on_change",
	"across_boundary"]
const MATRIX := {
	"rooms_zones": {
		"capacity_holder": "holder_rooms",
		"capacity_basis": "basis_rooms",
		"quota_limit": "quota_rooms",
		"occupancy": "occupancy_rooms",
		"headroom": "headroom_rooms",
		"allocation_reservation": "allocation_rooms",
		"overflow_full": "overflow_rooms",
		"queueing_waiting": "queueing_rooms",
		"sharing_contention": "sharing_rooms",
		"expansion_contraction": "expansion_rooms",
		"capacity_recording": "recording_rooms"},
	"beds_tables_seats_offices": {
		"capacity_holder": "holder_furniture",
		"capacity_basis": "basis_furniture",
		"quota_limit": "quota_furniture",
		"occupancy": "occupancy_furniture",
		"headroom": "headroom_furniture",
		"allocation_reservation": "allocation_furniture",
		"overflow_full": "overflow_furniture",
		"queueing_waiting": "queueing_furniture",
		"sharing_contention": "sharing_furniture",
		"expansion_contraction": "expansion_furniture",
		"capacity_recording": "recording_furniture"},
	"stockpile_workshop_panels": {
		"capacity_holder": "holder_panels",
		"capacity_basis": "basis_panels",
		"quota_limit": "quota_panels",
		"occupancy": "occupancy_panels",
		"headroom": "headroom_panels",
		"allocation_reservation": "allocation_panels",
		"overflow_full": "overflow_panels",
		"queueing_waiting": "queueing_panels",
		"sharing_contention": "sharing_panels",
		"expansion_contraction": "expansion_panels",
		"capacity_recording": "recording_panels"},
	"assignment_resizing": {
		"capacity_holder": "holder_assignment",
		"capacity_basis": "basis_assignment",
		"quota_limit": "quota_assignment",
		"occupancy": "occupancy_assignment",
		"headroom": "headroom_assignment",
		"allocation_reservation": "allocation_assignment",
		"overflow_full": "overflow_assignment",
		"queueing_waiting": "queueing_assignment",
		"sharing_contention": "sharing_assignment",
		"expansion_contraction": "expansion_assignment",
		"capacity_recording": "recording_assignment"},
	"zone_designation": {
		"capacity_holder": "holder_zones",
		"capacity_basis": "basis_zones",
		"quota_limit": "quota_zones",
		"occupancy": "occupancy_zones",
		"headroom": "headroom_zones",
		"allocation_reservation": "allocation_zones",
		"overflow_full": "overflow_zones",
		"queueing_waiting": "queueing_zones",
		"sharing_contention": "sharing_zones",
		"expansion_contraction": "expansion_zones",
		"capacity_recording": "recording_zones"}}
const SURFACE_ROWS := {
	"rooms_zones": {
		"identity": "capacity identity interim: 1 room or zone by room, zone, owner and designated-tile identity, with its purpose named",
		"holder": "holder interim: the room or zone is the capacity holder and container, named with its bounds; no holder in words where no capacity is rowed",
		"basis": "basis interim: capacity basis prints area, furniture or designation as rowed with its unit, or no basis in words; no invented classic capacity numbers",
		"quota": "quota interim: quota and limit print as rowed or no quota in words; a no-capacity room carries no quota, occupancy or headroom, distinct from a zero quota",
		"occupancy": "occupancy interim: current occupancy prints occupants against quota on the rowed basis; under-capacity distinct from at-capacity and over-capacity",
		"headroom": "headroom interim: headroom remaining prints only from rowed quota minus occupancy, never assumed from empty-looking tiles",
		"allocation": "allocation interim: places allocated or reserved for an owner, noble or patient print the reserver; reserved is never available or unreserved while the reservation stands",
		"overflow": "overflow interim: a full room or zone refuses, waitlists or overflows only as rowed, with the outcome recorded; overflow never silently exceeds quota",
		"queueing": "queueing interim: waitlisted occupants print their wait place; waitlisted distinct from refused and never admitted without rowed headroom or reservation",
		"sharing": "sharing interim: overlapping uses contend as rowed; the same tiles are never double-counted toward 2 capacities",
		"expansion": "expansion interim: resizing, merging or splitting recomputes capacity; expanded distinct from merely unfilled, contracted distinct from emptied, displaced occupants recorded",
		"recording": "recording interim: holder, basis, quota, occupancy, headroom, allocation, overflow and waitlist state record with each change",
		"display": "capacity display interim: the panel states holder, basis, quota, occupancy, headroom and under-capacity, at-capacity, over-capacity, reserved, waitlisted, expanded, contracted and no-capacity state"},
	"beds_tables_seats_offices": {
		"identity": "capacity identity interim: 1 bed, table, seat or office by furniture, room and owner identity",
		"holder": "holder interim: the bed, table, seat or office is the capacity holder, named with its room; no holder in words where unrowed",
		"basis": "basis interim: basis prints furniture or designation as rowed, or no basis in words; no invented classic capacity numbers",
		"quota": "quota interim: quota prints places as rowed or no quota in words; no-capacity furniture carries no quota, occupancy or headroom",
		"occupancy": "occupancy interim: current occupant or user prints against quota; under-capacity distinct from at-capacity and over-capacity",
		"headroom": "headroom interim: free places print only where quota and occupancy leave rowed headroom; a reserved bed is not headroom for another occupant",
		"allocation": "allocation interim: an owner, noble or patient reserved bed, seat, table or office stays allocated to that reservation; allocating a reserved bed to another occupant while the reservation stands is rejected, and release prints on unassignment",
		"overflow": "overflow interim: a full bed, table, seat or office refuses or waitlists as rowed, recorded, never double-allocated",
		"queueing": "queueing interim: waiters for a bed, seat, table or office print wait places; waitlisted distinct from refused, admitted only with rowed headroom or reservation",
		"sharing": "sharing interim: shared tables and seats contend as rowed; 1 place is never counted toward 2 capacities or 2 allocations at once",
		"expansion": "expansion interim: adding or removing furniture expands or contracts capacity as rowed, expanded distinct from unfilled, contracted distinct from emptied, reservations carried or released in words",
		"recording": "recording interim: allocation, reservation, release and waitlist changes record with holder and occupant",
		"display": "capacity display interim: the panel states holder, basis, quota, occupancy, headroom and under-capacity, at-capacity, over-capacity, reserved, waitlisted, expanded, contracted and no-capacity state"},
	"stockpile_workshop_panels": {
		"identity": "capacity identity interim: 1 stockpile or workshop panel by pile, workshop and designated-tile identity, with accepted goods or work named",
		"holder": "holder interim: the stockpile or workshop panel is the capacity holder and container, named with its bounds",
		"basis": "basis interim: basis prints area, container or designation as rowed with unit, or no basis in words; no invented classic quota numbers",
		"quota": "quota interim: stored-goods or work quota prints as rowed or no quota in words; a no-capacity panel carries no quota, occupancy or headroom",
		"occupancy": "occupancy interim: stored goods or queued work print against quota; under-capacity distinct from at-capacity and over-capacity",
		"headroom": "headroom interim: remaining storage or work headroom prints only from rowed quota minus occupancy",
		"allocation": "allocation interim: space reserved for chosen goods prints the reservation; reserved space is never treated as unreserved",
		"overflow": "overflow interim: stored goods overflowing a full stockpile panel always carry a queueing or refusal record; overflow with no queueing or refusal record is rejected",
		"queueing": "queueing interim: goods or jobs waiting on a full panel print wait places; waitlisted distinct from refused",
		"sharing": "sharing interim: overlapping piles and workshops contend as rowed; the same tiles are never double-counted toward 2 capacities",
		"expansion": "expansion interim: resizing the pile or workshop recomputes quota; expanded distinct from unfilled, contracted distinct from emptied, displaced goods recorded",
		"recording": "recording interim: quota, occupancy, headroom, reservation, overflow, queueing and refusal record with each change",
		"display": "capacity display interim: the panel states holder, basis, quota, occupancy, headroom and under-capacity, at-capacity, over-capacity, reserved, waitlisted, expanded, contracted and no-capacity state"},
	"assignment_resizing": {
		"identity": "capacity identity interim: 1 assignment or resizing act by room, occupant, owner and bounds identity, before and after",
		"holder": "holder interim: the room being assigned or resized is the capacity holder, named before and after the change",
		"basis": "basis interim: basis prints area, furniture or designation as rowed before and after; no invented classic capacity numbers",
		"quota": "quota interim: quota prints before and after resizing; admission at quota is waitlisting or refusal as rowed, never silent over-admission",
		"occupancy": "occupancy interim: occupancy prints before and after; occupants kept, displaced or waitlisted on contraction are named",
		"headroom": "headroom interim: headroom prints before and after from rowed quota minus occupancy",
		"allocation": "allocation interim: reserved places and reservations carried or released on resizing print in words; a standing reservation is never allocated away and reserved never prints as unreserved",
		"overflow": "overflow interim: assignment beyond quota overflows, waitlists or refuses only as rowed and recorded",
		"queueing": "queueing interim: displaced or unadmitted occupants waitlist with wait places or refuse in words; waitlisted distinct from refused",
		"sharing": "sharing interim: overlapping assignments contend as rowed; shared tiles counted once, never toward 2 capacities",
		"expansion": "expansion interim: a room resized smaller recomputes quota and records every occupant beyond the new quota as displaced or waitlisted; occupants keeping places beyond the new quota unrecorded is rejected, expanded distinct from unfilled, contracted distinct from emptied, and merging or splitting recomputes capacity row-by-row",
		"recording": "recording interim: resizing, admission, displacement, waitlisting and refusal record with bounds, quota and occupants",
		"display": "capacity display interim: the panel states holder, basis, quota, occupancy, headroom and under-capacity, at-capacity, over-capacity, reserved, waitlisted, expanded, contracted and no-capacity state"},
	"zone_designation": {
		"identity": "capacity identity interim: 1 zone designation by zone, purpose and designated-tile identity",
		"holder": "holder interim: the designated zone is the capacity holder, named with its tiles; no holder in words where no capacity is rowed",
		"basis": "basis interim: basis prints area or designation as rowed, or no basis in words; no invented classic capacity numbers",
		"quota": "quota interim: zone quota prints as rowed or no quota in words; a no-capacity zone carries no quota, occupancy or headroom, distinct from zero quota",
		"occupancy": "occupancy interim: gathered occupants, animals or goods print against quota; under-capacity distinct from at-capacity and over-capacity",
		"headroom": "headroom interim: headroom prints only from rowed quota minus occupancy, never from undesignated neighbouring tiles",
		"allocation": "allocation interim: zone places reserved for an owner, noble, patient or chosen goods print the reservation; reserved never unreserved",
		"overflow": "overflow interim: a full zone refuses, waitlists or overflows only as rowed and recorded",
		"queueing": "queueing interim: waitlisted zone users print wait places; admitted only with rowed headroom or reservation",
		"sharing": "sharing interim: overlapping zones share and contend as rowed; overlapping zones double-counting the same tiles toward 2 capacities is rejected, each shared tile counted once",
		"expansion": "expansion interim: redrawing, merging or splitting zones recomputes capacity; expanded distinct from unfilled, contracted distinct from emptied",
		"recording": "recording interim: designation, quota, occupancy, overlap contention and resize outcomes record with tiles",
		"display": "capacity display interim: the panel states holder, basis, quota, occupancy, headroom and under-capacity, at-capacity, over-capacity, reserved, waitlisted, expanded, contracted and no-capacity state"}
}
const FORM_ROWS := {
	"capacity_holder": {
		"template_form": "capacity holder and container interim in 70.51 terms: what holds the capacity, distinct from basis",
		"behaviour": "behaviour interim: every row names its holder or no holder in words; under-capacity, at-capacity, over-capacity, reserved, waitlisted, expanded, contracted and no-capacity each print as themselves"},
	"capacity_basis": {
		"template_form": "capacity basis and unit interim in 70.51 terms: area, furniture or designation basis with unit, round 36 measurement cited, distinct from quota",
		"behaviour": "behaviour interim: basis prints as rowed with no invented classic capacity numbers; under-capacity, at-capacity, over-capacity, reserved, waitlisted, expanded, contracted and no-capacity each print as themselves"},
	"quota_limit": {
		"template_form": "quota and limit interim in 70.51 terms: the rowed limit, distinct from occupancy",
		"behaviour": "behaviour interim: quota prints as rowed or no quota in words; no-capacity carrying quota, occupancy or headroom is rejected and no-capacity distinct from zero quota; under-capacity, at-capacity, over-capacity, reserved, waitlisted, expanded, contracted and no-capacity each print as themselves"},
	"occupancy": {
		"template_form": "current use and occupancy interim in 70.51 terms: present use against quota, distinct from headroom",
		"behaviour": "behaviour interim: occupancy prints on the rowed basis; at-capacity distinct from over-capacity and under-capacity distinct from reserved; under-capacity, at-capacity, over-capacity, reserved, waitlisted, expanded, contracted and no-capacity each print as themselves"},
	"headroom": {
		"template_form": "headroom remaining interim in 70.51 terms: quota minus occupancy, distinct from expanded capacity",
		"behaviour": "behaviour interim: headroom prints only from rowed quota and occupancy; expanded distinct from merely unfilled; under-capacity, at-capacity, over-capacity, reserved, waitlisted, expanded, contracted and no-capacity each print as themselves"},
	"allocation_reservation": {
		"template_form": "allocation and reservation interim in 70.51 terms: who a place is allocated or reserved for, distinct from occupancy",
		"behaviour": "behaviour interim: reserved prints its reserver and is never treated as unreserved or available; allocating a reserved bed to another occupant while the reservation stands is rejected; under-capacity, at-capacity, over-capacity, reserved, waitlisted, expanded, contracted and no-capacity each print as themselves"},
	"overflow_full": {
		"template_form": "overflow and full behaviour interim in 70.51 terms: what happens when full, distinct from queueing",
		"behaviour": "behaviour interim: overflow prints its queueing or refusal record; stored goods overflowing a full stockpile with no queueing or refusal record is rejected; under-capacity, at-capacity, over-capacity, reserved, waitlisted, expanded, contracted and no-capacity each print as themselves"},
	"queueing_waiting": {
		"template_form": "queueing and waiting when full interim in 70.51 terms: wait places and admission order, distinct from refusal",
		"behaviour": "behaviour interim: waitlisted distinct from refused and admitted only with rowed headroom or reservation; under-capacity, at-capacity, over-capacity, reserved, waitlisted, expanded, contracted and no-capacity each print as themselves"},
	"sharing_contention": {
		"template_form": "sharing and contention interim in 70.51 terms: overlapping uses of 1 space, distinct from allocation",
		"behaviour": "behaviour interim: shared tiles are counted once; overlapping zones double-counting the same tiles toward 2 capacities is rejected; under-capacity, at-capacity, over-capacity, reserved, waitlisted, expanded, contracted and no-capacity each print as themselves"},
	"expansion_contraction": {
		"template_form": "expansion and contraction of capacity interim in 70.51 terms: resizing, merging and splitting, distinct from occupancy change",
		"behaviour": "behaviour interim: contraction recomputes quota and records displaced or waitlisted occupants; occupants keeping places beyond the new quota unrecorded is rejected, contracted distinct from emptied; under-capacity, at-capacity, over-capacity, reserved, waitlisted, expanded, contracted and no-capacity each print as themselves"},
	"capacity_recording": {
		"template_form": "capacity recording interim in 70.51 terms: the surviving record of holder, quota, occupancy and allocation, distinct from display",
		"behaviour": "behaviour interim: every allocation, reservation, overflow, queueing, expansion and contraction records holder, quota, occupancy and outcome; under-capacity, at-capacity, over-capacity, reserved, waitlisted, expanded, contracted and no-capacity each print as themselves"}
}
const UNKNOWN := "unknown and unmapped interim: a holder, basis, quota, occupancy, headroom, allocation, overflow, queueing, contention or expansion fact that is unmapped prints unknown capacity with the missing fact named, distinct from no-capacity, where no capacity is rowed, and from zero quota; unknown capacity is never shown as unlimited or no-capacity and gets no invented quota, headroom or allocation"
const BOUNDARY := "boundary persistence interim: save, load, retire, transform, transfer and mode transfer preserve holder, basis, quota, occupancy, headroom, allocation, reservation, overflow, queueing, contention, expansion, contraction and recording state exactly as rowed, or print the recomputation point; no boundary silently creates, ends, allocates, reserves, releases, admits, waitlists, displaces or expands capacity"
const JOINT := "joint capacity interim: joint changes compose row-by-row per surface, form and step, and overlapping rooms, zones, piles and workshops each print their own holder, quota, occupancy and contention ruling with shared tiles counted once, never ordering accident, and no designation silently allocates, reserves or expands another designation capacity"
const CORRECTION := "contradicting evidence reopens the row and re-runs its Check interim; corrections supersede in the printed form and reach every consumer the original reached, never by silent edit of 1 side of a quota, occupancy, allocation, reservation or waitlist claim only"
const COMPUTER := "decision and audit record interim: the designated-area owner decides capacity state at designation, allocation, reservation, admission, refusal, queueing, waitlisting, displacement, overflow, expansion and contraction commit, before any act it gates; the surviving record names the holder, basis, quota, occupancy, headroom, allocation, reservation, overflow outcome, wait place, contention ruling, expansion or contraction outcome, observers and boundary outcome, so a disputed place is audited from the record, never reconstructed from its result alone"
const HAZARDS := {
	"room_resized_smaller_occupants_beyond_quota_unrecorded": "repaired",
	"owner_reserved_bed_allocated_another_reservation_stands": "repaired",
	"overlapping_zones_double_count_tiles_two_capacities": "repaired",
	"stored_goods_overflow_full_stockpile_no_queue_refusal": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"under_capacity", "at_capacity",
	"over_capacity", "reserved",
	"waitlisted", "expanded", "contracted",
	"no_capacity"]

static func capacity_row(surface: String,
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
		behaviour += "; step standing interim: holder, basis, quota, occupancy, headroom, allocation, reservation, overflow, queueing, contention, expansion and contraction state prints as rowed"
	elif step == "on_change":
		behaviour += "; step on change interim: allocating, reserving, releasing, admitting, refusing, queueing, waitlisting, displacing, overflowing, expanding, contracting and recording are rowed change events decided before any act they gate"
	else:
		behaviour += "; step across boundary interim: save, load, retire, transform, transfer and mode transfer preserve capacity state exactly as rowed or print the recomputation point, and never silently create, end, allocate, reserve, release, admit, waitlist, displace or expand capacity at the boundary"
	return {"surface": surface, "form": form,
		"step": step,
		"designated_area_identity": str(s["identity"]),
		"standing": standing,
		"capacity_form": str(f["template_form"]),
		"capacity_holder": str(s["holder"]),
		"capacity_basis": str(s["basis"]),
		"quota_limit": str(s["quota"]),
		"occupancy": str(s["occupancy"]),
		"headroom": str(s["headroom"]),
		"allocation_reservation": str(s["allocation"]),
		"overflow_full": str(s["overflow"]),
		"queueing_waiting": str(s["queueing"]),
		"sharing_contention": str(s["sharing"]),
		"expansion_contraction": str(s["expansion"]),
		"capacity_recording": str(s["recording"]),
		"computer_timing_record": COMPUTER,
		"boundary_persistence": BOUNDARY,
		"unknown_unmapped": UNKNOWN,
		"joint_capacity": JOINT,
		"behaviour": behaviour,
		"correction": CORRECTION,
		"feedback_surface": str(s["display"]) \
			+ "; identical rows present identical surfaces interim, unrowed capacity shows no invented quota, headroom or allocation, where a row grants no surface no surface prints in words, and no surface presents interim as classic, reserved as available or waitlisted as admitted",
		"template_cited": "70.51",
		"host_cited": "16.35",
		"parallel_registers_cited": "140.36 and 444.33 by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}

static func fixture_legs() -> Array:
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked staged under-capacity, at-capacity, over-capacity, reserved, waitlisted, expanded, contracted and no-capacity rooms, zones, beds, tables, seats, offices, stockpiles and workshops taken through allocation, reservation, overflow, queueing, resizing and boundary steps as negative controls for each other",
			"negative_assertions": [
				"a room resized smaller keeps occupants in places beyond the new quota, unrecorded",
				"an owner reserved bed is allocated to another occupant while the reservation stands",
				"overlapping zones double-count the same tiles toward 2 capacities",
				"stored goods overflow a full stockpile panel with no queueing or refusal record",
				"under-capacity collapses with reserved, at-capacity with over-capacity, waitlisted with refused, expanded with unfilled, contracted with emptied, or no-capacity with zero quota without a row",
				"a waitlisted occupant is admitted without rowed headroom or reservation, or reserved prints as available or unreserved",
				"a no-capacity row carries quota, occupancy or headroom",
				"occupancy or headroom prints on an unrowed basis, or a place is double-allocated",
				"unknown capacity prints as unlimited or no-capacity, or an invented classic capacity number is printed",
				"rival vocabulary against 70.51, host 16.35 restated, a row lacks 70.51 fields, or an interim capacity rule is presented as classic"],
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
				var standing := str(capacity_row(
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
		"holder_rows": int(by_prefix.get("holder", 0)),
		"basis_rows": int(by_prefix.get("basis", 0)),
		"quota_rows": int(by_prefix.get("quota", 0)),
		"occupancy_rows": int(by_prefix.get("occupancy", 0)),
		"headroom_rows": int(by_prefix.get("headroom", 0)),
		"allocation_rows": int(by_prefix.get("allocation", 0)),
		"overflow_rows": int(by_prefix.get("overflow", 0)),
		"queueing_rows": int(by_prefix.get("queueing", 0)),
		"sharing_rows": int(by_prefix.get("sharing", 0)),
		"expansion_rows": int(by_prefix.get("expansion", 0)),
		"recording_rows": int(by_prefix.get("recording", 0)),
		"impossible_rows": int(counts.get("impossible", 0)),
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size()}

static func validate() -> Array:
	var errs: Array = []
	var c := census()
	if int(c["surfaces"]) != 5 or int(c["forms"]) != 11 \
			or int(c["steps"]) != 3 or int(c["rows"]) != 165 \
			or int(c["holder_rows"]) != 15 \
			or int(c["basis_rows"]) != 15 \
			or int(c["quota_rows"]) != 15 \
			or int(c["occupancy_rows"]) != 15 \
			or int(c["headroom_rows"]) != 15 \
			or int(c["allocation_rows"]) != 15 \
			or int(c["overflow_rows"]) != 15 \
			or int(c["queueing_rows"]) != 15 \
			or int(c["queueing_rows"]) != 15 \
			or int(c["sharing_rows"]) != 15 \
			or int(c["expansion_rows"]) != 15 \
			or int(c["recording_rows"]) != 15 \
			or int(c["impossible_rows"]) != 0 \
			or int(c["hazards"]) != 4 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 8:
		errs.append("census " + str(c))
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var r := capacity_row(surface, form, step)
				if str(r["designated_area_identity"]).is_empty() \
						or str(r["capacity_form"]).is_empty() \
						or not str(r["capacity_holder"]).contains("holder") \
						or not str(r["capacity_basis"]).contains("basis") \
						or not str(r["quota_limit"]).contains("quota") \
						or not str(r["occupancy"]).contains("occupancy") \
						or not str(r["headroom"]).contains("headroom") \
						or not str(r["allocation_reservation"]).contains("reserved") \
						or not str(r["overflow_full"]).contains("overflow") \
						or not str(r["queueing_waiting"]).contains("waitlisted") \
						or not str(r["sharing_contention"]).contains("2 capacities") \
						or not str(r["expansion_contraction"]).contains("expanded") \
						or not str(r["capacity_recording"]).contains("recording") \
						or not str(r["computer_timing_record"]).contains("audited from the record") \
						or not str(r["boundary_persistence"]).contains("exactly as rowed") \
						or not str(r["unknown_unmapped"]).contains("never shown as unlimited") \
						or not str(r["joint_capacity"]).contains("row-by-row") \
						or str(r["behaviour"]).is_empty() \
						or not str(r["correction"]).contains("supersede") \
						or not str(r["feedback_surface"]).contains("no invented quota, headroom or allocation") \
						or str(r["template_cited"]) != "70.51" \
						or str(r["host_cited"]) != "16.35" \
						or str(r["parallel_registers_cited"]) != "140.36 and 444.33 by label only" \
						or r["verify"] != [VRF_ID] \
						or not bool(r["interim"]):
					errs.append("tuple " + surface + form + step)
	var assign := capacity_row("assignment_resizing", "expansion_contraction", "standing")
	if not str(assign["expansion_contraction"]).contains("occupants keeping places beyond the new quota unrecorded is rejected") \
			or not str(assign["occupancy"]).contains("displaced or waitlisted"):
		errs.append("resize contraction")
	var bed := capacity_row("beds_tables_seats_offices", "allocation_reservation", "standing")
	if not str(bed["allocation_reservation"]).contains("allocating a reserved bed to another occupant while the reservation stands is rejected"):
		errs.append("reserved bed")
	var zone := capacity_row("zone_designation", "sharing_contention", "standing")
	if not str(zone["sharing_contention"]).contains("double-counting the same tiles toward 2 capacities is rejected"):
		errs.append("overlap double count")
	var pile := capacity_row("stockpile_workshop_panels", "overflow_full", "standing")
	if not str(pile["overflow_full"]).contains("overflow with no queueing or refusal record is rejected"):
		errs.append("stockpile overflow")
	var boundary := capacity_row("rooms_zones", "quota_limit", "across_boundary")
	if not str(boundary["behaviour"]).contains("never silently create, end, allocate, reserve, release, admit, waitlist, displace or expand"):
		errs.append("boundary capacity")
	if str(capacity_row("nope", "capacity_holder", "standing")["standing"]) != "rejected_unknown_surface" \
			or str(capacity_row("rooms_zones", "nope", "standing")["standing"]) != "rejected_unknown_form" \
			or str(capacity_row("rooms_zones", "capacity_holder", "nope")["standing"]) != "rejected_unknown_step":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if HAZARDS.size() != 4:
		errs.append("hazard count")
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs
