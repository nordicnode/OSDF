extends RefCounted
## Prompt 19.29 sole owner: animal title and custody --
## pet, livestock, wild, caged, foreign, captured mount,
## orphaned pet and newborn offspring of each class.
## Cites 19.3 animals screen (listed = tame fortress only,
## owner label blue, Available/Unavailable/Uninterested),
## 19.25 order arbitration, 19.26 lifecycle exits, 20.22
## ownership-record fields, 14.36 transfer commit order.
## Restates none of them; mints no per-system owner fields.
## Exact-classic evidence: genuine 0.47.05 interface.txt
## pins PET_BUTCHER, PET_GELD, ANIMAL_SELECT_TRAINER,
## ANIMAL_WAR_TRAINING, ANIMAL_HUNTING_TRAINING,
## UNITVIEW_SLAUGHTER/GELD, ORDERS_SLAUGHTER; ref46 shows
## pet owner named, cats Uninterested. No genuine staging
## of title/rights per class yet, so every cell interim,
## candidate, project-chosen, non-classic behind
## VERIFY-33.13-animal-title-custody; consumers PARTIAL.
## Classic silence prints as silence: no invented marker
## beyond the 19.3 owner label a veteran already knows.
const REGISTER_IDS := ["VERIFY-33.13-animal-title-custody"]
const OPEN_IDS := REGISTER_IDS
const CLASSES := ["pet", "livestock", "wild_liberty",
	"caged_wild", "foreign", "captured_mount",
	"pet_orphaned", "offspring_pet", "offspring_livestock",
	"offspring_wild", "offspring_caged", "offspring_foreign",
	"offspring_captured"]
const RIGHTS := ["slaughter", "butchery_carcass", "gelding",
	"training", "war_hunting_assignment",
	"pasture_cage_assignment", "sale_trade", "release",
	"forbid_reclaim"]
const ACTORS := ["fortress", "owner", "claimant"]
# class -> [owner_kind, dispute_state, animals_screen_marker]
const CLASS_TABLE := {
	"pet": ["citizen_named_dwarf", "none",
		"listed_owner_name_blue_19.3"],
	"livestock": ["fortress", "none",
		"listed_available_or_unavailable_19.3"],
	"wild_liberty": ["none", "none",
		"not_listed_untamed_19.3"],
	"caged_wild": ["none_held_not_owned", "none",
		"not_listed_untamed_19.3"],
	"foreign": ["foreign_party", "none",
		"not_listed_non_fortress_19.3"],
	"captured_mount": ["contested_captor_vs_fortress",
		"open_dispute", "not_listed_until_tamed_19.3"],
	"pet_orphaned": ["contested_heir_vs_fortress",
		"open_dispute", "listed_owner_unavailable_19.3"],
	"offspring_pet": ["fortress", "none",
		"listed_available_or_unavailable_19.3"],
	"offspring_livestock": ["fortress", "none",
		"listed_available_or_unavailable_19.3"],
	"offspring_wild": ["none", "none",
		"not_listed_untamed_19.3"],
	"offspring_caged": ["none_held_not_owned", "none",
		"not_listed_untamed_19.3"],
	"offspring_foreign": ["foreign_party", "none",
		"not_listed_non_fortress_19.3"],
	"offspring_captured": ["contested_captor_vs_fortress",
		"open_dispute", "not_listed_until_tamed_19.3"],
}
# Fortress rights per class, RIGHTS order. Interim repaired:
# pet/foreign/caged/captured never slaughtered, gelded or
# sold under livestock rules; refusal is printed, the order
# never queues and never converts the animal to livestock.
const FORTRESS_RIGHTS := {
	"pet": [false, false, false, false, false, true,
		false, false, true],
	"livestock": [true, true, true, true, true, true,
		true, true, true],
	"wild_liberty": [false, false, false, false, false,
		false, false, false, false],
	"caged_wild": [false, false, false, true, false, true,
		false, true, true],
	"foreign": [false, false, false, false, false, false,
		false, false, false],
	"captured_mount": [false, false, false, true, false,
		true, false, false, true],
	"pet_orphaned": [false, false, false, false, false,
		true, false, false, true],
	"offspring_pet": [true, true, true, true, true, true,
		true, true, true],
	"offspring_livestock": [true, true, true, true, true,
		true, true, true, true],
	"offspring_wild": [false, false, false, false, false,
		false, false, false, false],
	"offspring_caged": [false, false, false, true, false,
		true, false, true, true],
	"offspring_foreign": [false, false, false, false,
		false, false, false, false, false],
	"offspring_captured": [false, false, false, true,
		false, true, false, false, true],
}
const HAZARDS := [
	["pet_slaughtered_or_sold_under_livestock_rules",
		"repaired_refused_owner_consent_required"],
	["foreign_caravan_animal_confiscated_by_presence",
		"repaired_foreign_title_retained_no_rights"],
	["caged_wild_becomes_fortress_property_by_capture",
		"repaired_held_not_owned_until_taming"],
	["offspring_title_follows_cage_or_pasture",
		"repaired_printed_holder_at_birth_mother_custodian_distinct"],
	["pet_owner_death_silent_reversion_to_livestock",
		"repaired_pet_orphaned_dispute_row_successor_printed"],
	["custody_pasture_cage_hauling_changes_title",
		"repaired_never_without_printed_transfer_row"],
]
# event -> [from_class, to_class, trigger, moment, fate of
# existing claims/assignments/training]
const TRANSFERS := {
	"taming_caged": ["caged_wild", "livestock",
		"taming completes", "tame transition 19.3",
		"training state kept, cage assignment clears"],
	"taming_captured": ["captured_mount", "livestock",
		"taming completes and dispute resolves fortress",
		"commit phase 14.36, owner flips once",
		"war assignment clears, retrain required"],
	"capture_wild": ["wild_liberty", "caged_wild",
		"animal caged", "capture transition",
		"title stays none, custody fortress cage"],
	"capture_invader_mount": ["foreign", "captured_mount",
		"invader mount captured and held",
		"capture transition, dispute opens",
		"foreign assignment clears, training kept"],
	"pet_owner_death": ["pet", "pet_orphaned",
		"owner death confirmed",
		"death transition 19.26, before orders re-offer",
		"pet bond ends, heir claim opens, marks clear"],
	"heir_adopts": ["pet_orphaned", "pet",
		"heir or new owner adoption granted",
		"commit phase 14.36, single owner after",
		"new pet bond, training kept"],
	"orphan_to_livestock": ["pet_orphaned", "livestock",
		"heir claim lapses or fortress resolution",
		"commit phase 14.36, marker changes same tick",
		"livestock rights from resolution, never before"],
	"dispute_resolved_fortress": ["captured_mount",
		"livestock", "dispute resolution trigger fires",
		"commit phase 14.36, single owner after",
		"claims end, training kept"],
	"dispute_resolved_foreign": ["captured_mount",
		"foreign", "dispute resolution trigger fires",
		"commit phase 14.36, single owner after",
		"fortress custody ends, animal foreign"],
	"sold_or_gifted": ["livestock", "foreign",
		"trade or gift committed",
		"commit phase 14.36, owner flips once",
		"pasture/training assignments clear"],
	"bought_or_received": ["foreign", "livestock",
		"trade or gift committed",
		"commit phase 14.36, owner flips once",
		"foreign assignment clears"],
	"adoption": ["livestock", "pet",
		"pet adoption granted 19.3",
		"adoption transition, owner named",
		"slaughter/geld marks clear"],
	"escape_caged": ["caged_wild", "wild_liberty",
		"animal escapes cage", "escape transition",
		"custody ends, title was and stays none"],
	"release_caged": ["caged_wild", "wild_liberty",
		"release order completed", "release transition",
		"custody ends, no title to transfer"],
	"release_livestock": ["livestock", "wild_liberty",
		"release order completed", "release transition",
		"fortress title ends, assignments clear"],
}
# Birth: mother class -> offspring class. Title holder at
# birth printed separately from mother's custodian; cage or
# pasture of birth never decides it.
const BIRTH := {
	"pet": "offspring_pet",
	"livestock": "offspring_livestock",
	"wild_liberty": "offspring_wild",
	"caged_wild": "offspring_caged",
	"foreign": "offspring_foreign",
	"captured_mount": "offspring_captured",
}
const CUSTODY_EVENTS := ["caged", "pastured", "hauled",
	"assigned_pasture", "assigned_cage", "trainer_assigned",
	"led_to_pasture"]

static func rights(title_class: String,
		actor: String) -> Dictionary:
	if not CLASSES.has(title_class) or not ACTORS.has(actor):
		return {}
	var out: Dictionary = {}
	for i in RIGHTS.size():
		var granted := false
		if actor == "fortress":
			granted = bool(FORTRESS_RIGHTS[title_class][i])
		elif actor == "owner":
			# Owner consent is the pet/foreign route; a
			# contested or ownerless animal has no owner
			# actor to consent.
			granted = str(CLASS_TABLE[title_class][1]) \
				== "none" and str(
				CLASS_TABLE[title_class][0]) != "none" \
				and not str(CLASS_TABLE[title_class][0]) \
				.begins_with("none")
		out[RIGHTS[i]] = granted
	return out

static func row(title_class: String) -> Dictionary:
	if not CLASSES.has(title_class):
		return {}
	var t: Array = CLASS_TABLE[title_class]
	var bundle: Dictionary = {}
	for a in ACTORS:
		bundle[a] = rights(title_class, a)
	var transfers: Array = []
	for ev in TRANSFERS:
		if str(TRANSFERS[ev][0]) == title_class:
			transfers.append(ev)
	if BIRTH.has(title_class):
		transfers.append("birth_to_" + str(BIRTH[title_class]))
	return {
		"title_class": title_class,
		"asset_class": "animal",
		"owner_before": str(t[0]),
		"owner_after": str(t[0]),
		"possessor": "holder_never_owner_by_possession",
		"custodian": "cage_pasture_or_hauler_never_owner_by_custody",
		"claimants": ["named_claimant"] \
			if str(t[1]) == "open_dispute" else [],
		"rights_bundle": bundle,
		"transfer_triggers": transfers,
		"dispute_state": str(t[1]),
		"dispute_resolution":
			"printed_resolution_trigger_14.36_single_winner" \
			if str(t[1]) == "open_dispute" \
			else "not_applicable",
		"observable": {
			"animals_screen_marker": str(t[2]),
			"refusal": "order_refused_title_" + title_class,
			"stocks_trade_slaughter":
				"only_livestock_classes_presented_as_fortress_stock"},
		"template": "20.22", "commit_order": "14.36",
		"label": "candidate_interim_project_chosen_non_classic",
	}

static func rows() -> Array:
	var out: Array = []
	for c in CLASSES:
		out.append(row(c))
	return out

# Classify a creature dict into its title class. Explicit
# title_class wins; otherwise pet bond, faction, capture,
# cage and tameness decide -- custody fields alone (pasture,
# hauling) never do.
static func classify(a: Dictionary) -> String:
	var explicit := str(a.get("title_class", ""))
	if CLASSES.has(explicit):
		return explicit
	if bool(a.get("newborn", false)):
		var mother := str(a.get("mother_title_class", ""))
		if BIRTH.has(mother):
			return str(BIRTH[mother])
	if int(a.get("owner_id", 0)) > 0:
		return "pet"
	if bool(a.get("captured_mount", false)):
		return "captured_mount"
	if str(a.get("faction", "fortress")) != "fortress":
		return "foreign"
	if not bool(a.get("tame", false)):
		return "caged_wild" if bool(a.get("caged", false)) \
			else "wild_liberty"
	return "livestock"

# Attempt a management right. Refusal is printed and final:
# never queued, never converted to livestock.
static func attempt(a: Dictionary, right: String,
		actor: String = "fortress") -> Dictionary:
	var c := classify(a)
	var r := rights(c, actor)
	if r.is_empty() or not r.has(right):
		return {"ok": false, "reason": "unknown_class_actor_right",
			"title_class": c}
	if not bool(r[right]):
		return {"ok": false, "title_class": c,
			"reason": "refused_title_" + c + "_" + right}
	return {"ok": true, "title_class": c, "right": right}

# Custody change alone never moves title; only a printed
# transfer (or birth) does, exactly once, 14.36 commit.
static func apply_event(a: Dictionary,
		event: String) -> Dictionary:
	var c := classify(a)
	if event in CUSTODY_EVENTS:
		return {"ok": true, "title_class": c,
			"title_moved": false}
	if event == "birth":
		if not BIRTH.has(c):
			return {"ok": false, "reason": "birth_from_mismatch",
				"title_class": c}
		return {"ok": true, "title_class": str(BIRTH[c]),
			"title_moved": true,
			"trigger": "birth, holder printed at birth",
			"moment": "birth transition, mother custodian distinct"}
	if not TRANSFERS.has(event):
		return {"ok": false, "reason": "unknown_event",
			"title_class": c}
	var tr: Array = TRANSFERS[event]
	if str(tr[0]) != c:
		return {"ok": false, "reason": "transfer_from_mismatch",
			"title_class": c}
	return {"ok": true, "title_class": str(tr[1]),
		"title_moved": true, "trigger": str(tr[2]),
		"moment": str(tr[3]), "claims_fate": str(tr[4])}

static func validate() -> Array:
	var errs: Array = []
	var rs := rows()
	if rs.size() != 13:
		errs.append("rows_%d" % rs.size())
	for r in rs:
		for k in ["owner_before", "owner_after", "possessor",
				"custodian", "claimants", "rights_bundle",
				"transfer_triggers", "dispute_state",
				"dispute_resolution", "observable"]:
			if not r.has(k):
				errs.append("missing_" + k)
		for a in ACTORS:
			for right in RIGHTS:
				if not r["rights_bundle"][a].has(right):
					errs.append("right_" + a + "_" + right)
	for mother in BIRTH:
		if not CLASSES.has(str(BIRTH[mother])):
			errs.append("birth_" + mother)
	if HAZARDS.size() != 6:
		errs.append("hazards")
	return errs
