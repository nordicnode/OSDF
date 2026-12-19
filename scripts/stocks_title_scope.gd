extends RefCounted
## Prompt 19.28 sole owner: stocks by title -- communal,
## personal, foreign, estate, mood-gathered and contested
## counts, wealth scope and stocks-row rights.
## Cites 19.16 stocks scope/live counts, 19.23 material
## equivalence, 20.22 ownership template (owner kind/identity,
## possessor, custodian, claimants, rights bundle, dispute
## state, transfer history -- instantiated here, never
## redefined, no per-system owner fields), 14.36 transfer
## commit order. Restates none of them.
## Exact-classic evidence: 19.7 genuine stocks capture --
## others' property counts in the red unusable column, never
## white; 19.16 appraisal excludes merchant/visitor goods.
## No title marker exists on the captured stocks surface, so
## none is invented (a veteran would spot it); distinction is
## the red column. All title/rights cells interim, candidate,
## project-chosen, non-classic behind
## VERIFY-33.12-stocks-title-scope; consumers report PARTIAL.
const REGISTER_IDS := ["VERIFY-33.12-stocks-title-scope"]
const OPEN_IDS := REGISTER_IDS
const CLASSES := ["communal", "personal", "foreign", "estate",
	"mood_gathered", "contested"]
const LOCATIONS := ["on_map", "at_depot", "carried",
	"containerised"]
const EVENTS := ["counting", "wealth_computation",
	"transfer_between_title_classes", "acting_from_stocks_row"]
const RIGHTS := ["zoom", "forbid", "melt", "dump"]
const ACTORS := ["fortress", "owner", "claimant"]
# class -> [owner_kind, counted, in_wealth, dispute_state]
const CLASS_TABLE := {
	"communal": ["fortress", "white", true, "none"],
	"personal": ["citizen", "red", false, "none"],
	"foreign": ["foreign_party", "red", false, "none"],
	"estate": ["estate_of_dead_citizen", "red", false, "none"],
	"mood_gathered": ["fortress_claimed_by_mood", "red", false,
		"none"],
	"contested": ["contested", "red", false, "open_dispute"],
}
# fortress rights per class; owner keeps all rights over own
# goods, claimant none until resolution. Interim repaired:
# row actions on goods the fortress does not own are refused.
const FORTRESS_RIGHTS := {
	"communal": [true, true, true, true],
	"personal": [true, false, false, false],
	"foreign": [false, false, false, false],
	"estate": [true, false, false, false],
	"mood_gathered": [true, false, false, false],
	"contested": [true, false, false, false],
}
const HAZARDS := [
	["foreign_personal_estate_contested_counted_as_fortress_stock",
		"repaired_red_column_never_white_19.7"],
	["foreign_personal_estate_contested_in_fortress_wealth",
		"repaired_excluded_from_appraisal_19.16"],
	["row_actions_on_goods_fortress_does_not_own",
		"repaired_refused_per_rights_bundle"],
	["custody_or_claim_alone_changes_title",
		"repaired_never_without_printed_transfer_row"],
	["possession_read_as_ownership",
		"repaired_possessor_custodian_claimant_distinct_20.22"],
]
# event -> [from_class, to_class, trigger, moment]
const TRANSFERS := {
	"trade_completes": ["foreign", "communal",
		"trade agreement committed at depot",
		"commit phase 14.36, owner flips once"],
	"owner_dies": ["personal", "estate",
		"owner death confirmed",
		"death transition, before stocks recount"],
	"estate_claimed_by_fortress": ["estate", "communal",
		"estate claim resolution trigger fires",
		"commit phase 14.36, marker clears same tick"],
	"mood_completes": ["mood_gathered", "communal",
		"mood artifact/failure resolves",
		"mood end transition, claim released"],
	"dispute_resolved_fortress": ["contested", "communal",
		"dispute resolution trigger fires",
		"commit phase 14.36, single owner after"],
	"dispute_resolved_claimant": ["contested", "foreign",
		"dispute resolution trigger fires",
		"commit phase 14.36, single owner after"],
	"citizen_claims_personal": ["communal", "personal",
		"citizen ownership claim granted",
		"claim transition, red from next recount"],
}

static func rights(title_class: String, actor: String) -> Dictionary:
	if not CLASSES.has(title_class) or not ACTORS.has(actor):
		return {}
	var out: Dictionary = {}
	for i in RIGHTS.size():
		var granted := false
		if actor == "fortress":
			granted = bool(FORTRESS_RIGHTS[title_class][i])
		elif actor == "owner":
			granted = title_class != "contested"
		out[RIGHTS[i]] = granted
	return out

static func row(title_class: String, location: String,
		event: String) -> Dictionary:
	if not CLASSES.has(title_class) \
			or not LOCATIONS.has(location) \
			or not EVENTS.has(event):
		return {}
	var t: Array = CLASS_TABLE[title_class]
	var owner := str(t[0])
	# Transfer rows name successor; other events never move title.
	var after := owner
	var trigger := "none_title_does_not_move"
	for ev in TRANSFERS:
		var tr: Array = TRANSFERS[ev]
		if event == "transfer_between_title_classes" \
				and str(tr[0]) == title_class:
			after = str(CLASS_TABLE[str(tr[1])][0])
			trigger = str(ev) + ": " + str(tr[2]) \
				+ " @ " + str(tr[3])
			break
	var bundle: Dictionary = {}
	for a in ACTORS:
		bundle[a] = rights(title_class, a)
	return {
		"title_class": title_class, "location": location,
		"event": event,
		"owner_before": owner, "owner_after": after,
		"possessor": "hauler_or_holder_never_owner_by_possession",
		"custodian": location + "_custodian_never_owner_by_custody",
		"claimants": ["named_claimant"] \
			if title_class == "contested" else [],
		"rights_bundle": bundle,
		"transfer_trigger_moment": trigger,
		"dispute_state": str(t[3]),
		"dispute_resolution": "printed_resolution_trigger_ends_dispute_never_container_order" \
			if title_class == "contested" else "not_applicable",
		"observable": {
			"counted": str(t[1]), "in_wealth": bool(t[2]),
			"marker": "red_column_no_invented_title_marker",
			"count_update": "live_recount_19.16_on_transfer_tick"},
		"template": "20.22", "commit_order": "14.36",
		"label": "candidate_interim_project_chosen_non_classic",
	}

static func rows() -> Array:
	var out: Array = []
	for c in CLASSES:
		for l in LOCATIONS:
			for e in EVENTS:
				out.append(row(c, l, e))
	return out

# Mechanical count: marked goods, owner != possessor.
# item: {id, title_class, qty, value, forbidden, owner_id,
# possessor_id}. Forbidden communal moves white->red (19.7).
static func count_by_title(items: Array) -> Dictionary:
	var out: Dictionary = {}
	for c in CLASSES:
		out[c] = {"white": 0, "red": 0, "wealth": 0}
	for it in items:
		var c := str(it.get("title_class", "communal"))
		if not CLASSES.has(c):
			continue
		var qty := int(it.get("qty", 1))
		var t: Array = CLASS_TABLE[c]
		if str(t[1]) == "white" \
				and not bool(it.get("forbidden", false)):
			out[c]["white"] = int(out[c]["white"]) + qty
		else:
			out[c]["red"] = int(out[c]["red"]) + qty
		if bool(t[2]):
			out[c]["wealth"] = int(out[c]["wealth"]) \
				+ qty * int(it.get("value", 0))
	return out

static func row_action(item: Dictionary, right: String,
		actor: String = "fortress") -> Dictionary:
	var c := str(item.get("title_class", "communal"))
	var r := rights(c, actor)
	if r.is_empty() or not r.has(right):
		return {"ok": false, "reason": "unknown_class_actor_right"}
	if not bool(r[right]):
		return {"ok": false,
			"reason": "refused_title_" + c + "_" + right}
	return {"ok": true, "right": right, "title_class": c}

# Custody/possession change alone never moves title; only a
# printed transfer event does, exactly once.
static func apply_event(item: Dictionary, event: String) -> Dictionary:
	var c := str(item.get("title_class", "communal"))
	if event in ["hauled", "containerised", "carried",
			"depot_moved", "claimed"]:
		return {"ok": true, "title_class": c,
			"title_moved": false}
	if not TRANSFERS.has(event):
		return {"ok": false, "reason": "unknown_event"}
	var tr: Array = TRANSFERS[event]
	if str(tr[0]) != c:
		return {"ok": false, "reason": "transfer_from_mismatch"}
	return {"ok": true, "title_class": str(tr[1]),
		"title_moved": true, "trigger": str(tr[2]),
		"moment": str(tr[3])}

static func validate() -> Array:
	var errs: Array = []
	var rs := rows()
	if rs.size() != 96:
		errs.append("rows_%d" % rs.size())
	for r in rs:
		for k in ["owner_before", "owner_after", "possessor",
				"custodian", "claimants", "rights_bundle",
				"transfer_trigger_moment", "dispute_state",
				"dispute_resolution", "observable"]:
			if not r.has(k):
				errs.append("missing_" + k)
		for a in ACTORS:
			for right in RIGHTS:
				if not r["rights_bundle"][a].has(right):
					errs.append("right_" + a + "_" + right)
	if HAZARDS.size() != 5:
		errs.append("hazards")
	return errs
