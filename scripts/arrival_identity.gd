class_name ArrivalIdentity
extends RefCounted

## Prompt 17.15 sole owner: the identity and continuity layer
## for migrant, visitor and caravan arrivals against
## pre-existing historical figures. Prompt 17.5 owns who is
## listed and is cited, restated none; identity-record fields
## are cited from the Prompt 70.29 template and never
## redefined here, promotion cites Prompt 62.1 and duplicate
## repair cites Prompt 62.93. The host is not edited.
##
## Genuine evidence first (DF2014 wiki, older-version pages):
## Historical figure -- most population numbers are treated
## abstractly and only a small percentage is tracked
## explicitly as historical figures; all fortress citizens
## become historical figures as they appear, and the game
## will keep track of them if they leave the site, or you
## retire or abandon your fortress; the game attempts to
## pull subsequent migrants from actual histfig populations,
## but it will continue to generate void dwarves as
## necessary; caravans and invasions can instantiate
## non-historical populations, though those generated
## creatures may become historical figures during their time
## on site; nobles, workers requested from holdings, and
## visitors will generally only be selected from existing
## historical figures; if a creature's hist_figure_id is not
## equal to -1, then by definition it is a historical
## figure. Immigration -- migrants come from all walks of
## life, from historical figures and skilled craftsdwarves
## to unwashed refugees; some immigrants are historical
## figures and come with skills representing their history,
## or wounds suffered during world generation. So classic
## itself pulls arrivals from pre-existing records where it
## can and mints fresh figures where it cannot, and identity
## is carried by the record, never by a name.
##
## PARTIAL: the exact classic matching key, evidence
## threshold and field-merge rule on promotion are not
## staged in genuine 0.47.05, so those rows are interim and
## project-chosen, non-classic, behind the 1 open row
## VERIFY-37.24-identity. Owner not yet wired live into the
## fortress loop; no FULL claim, FULL remains 0.

const PROMPT_OWNER := "17.15"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-37.24-identity"
const VRF_IDS: Array[String] = [VRF_ID]
const TEMPLATE_CITED := "70.29"
const HOST_CITED := "17.5"
const PROMOTION_CITED := "62.1"
const DUPLICATE_CITED := "62.93"

const ARRIVAL_CLASSES: Array[String] = [
	"migrant_wave", "visitor", "caravan",
	"returning_citizen", "refugee",
]
const RECORD_STATES: Array[String] = [
	"live_historical_figure", "culled_record",
	"former_fortress_member", "dead_figure", "no_record",
]
## Rows that cannot occur: a returning citizen by definition
## has a tracked record (genuine: citizens are kept track of
## if they leave the site), so returning crosses neither
## no record nor a culled record. Printed as impossible,
## never omitted.
const IMPOSSIBLE_ROWS: Array[String] = [
	"returning_citizen|no_record",
	"returning_citizen|culled_record",
]
## Name-only matching is explicitly refused: a name alone
## never promotes and never inherits relationships or
## grudges. Promotion requires identity carried by the
## travelling record; name plus kin, or a known alias
## without the carried identity, earns only an uncertain
## possible-match link with no inheritance.
const NAME_ONLY_MATCHING_ALLOWED := false

const HAZARDS := {
	"one_figure_live_under_two_identities":
		"repaired_duplicate_refused_and_merged",
	"same_name_stranger_inherits_relationships_grudges":
		"repaired_name_only_refused",
	"promotion_discards_fortress_era_fields":
		"repaired_merge_union_never_discards",
}

var records: Dictionary = {}
var next_id := 1
var arrival_tokens: Array[String] = []


static func _verdict_for(record_state: String) -> String:
	match record_state:
		"live_historical_figure", "former_fortress_member":
			return "promote_existing_identity"
		"culled_record", "dead_figure":
			return "mint_with_possible_match_link"
		_:
			return "mint_fresh"


## Census row for 1 arrival class crossed with 1 pre-existing
## record state, with the full Prompt 70.29 tuple: entity
## class, identity key form, transition, heir or successor
## rule, reference class, fate, ID reuse and epoch rule,
## stale-reference presentation, plus verdict, matching
## evidence, field merge rule and feedback surface.
static func row(arrival_class: String,
		record_state: String) -> Dictionary:
	if arrival_class not in ARRIVAL_CLASSES \
			or record_state not in RECORD_STATES:
		return {}
	var possible := not (arrival_class + "|" + record_state) \
		in IMPOSSIBLE_ROWS
	var verdict := _verdict_for(record_state) if possible \
		else "impossible"
	var presentation := "stranger"
	if verdict == "promote_existing_identity":
		presentation = "returning_citizen" \
			if record_state == "former_fortress_member" \
				or arrival_class == "returning_citizen" \
			else "known_historical_figure"
	elif verdict == "mint_with_possible_match_link":
		presentation = "possible_match_uncertain"
	return {
		"arrival_class": arrival_class,
		"record_state": record_state,
		"possible": possible,
		"verdict": verdict,
		"entity_class": "historical_figure",
		"identity_key_form":
			"identity_carried_by_travelling_record",
		"transition": "arrival_promotion_or_mint_once",
		"heir_or_successor_rule":
			"none_identity_continues_no_heir",
		"reference_class": "legends_and_fortress_lists",
		"fate": "follow_promoted_or_tombstone_duplicate",
		"id_reuse_epoch_rule": "ids_never_reused",
		"stale_reference_presentation":
			"possible_match_uncertain_never_established",
		"matching_evidence":
			"carried_identity_promotes_name_plus_kin_or_alias_links_name_only_refused",
		"name_only_matching_allowed":
			NAME_ONLY_MATCHING_ALLOWED,
		"merge_relationships": "union_no_duplicates",
		"merge_skills": "maximum_per_skill",
		"merge_possessions": "union_by_item_identity",
		"merge_grudges": "union_no_duplicates",
		"fortress_era_fields": "retained_never_discarded",
		"promotion_moment": "once_at_arrival_never_remerged",
		"feedback_surface": presentation,
		"lists_reconcile": "one_row_per_identity_never_twice",
		"template_cited": TEMPLATE_CITED,
		"host_cited": HOST_CITED,
		"promotion_cited": PROMOTION_CITED,
		"duplicate_cited": DUPLICATE_CITED,
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID],
	}


static func census() -> Dictionary:
	var rows := 0
	var possible := 0
	var promote := 0
	var link := 0
	var fresh := 0
	for a in ARRIVAL_CLASSES:
		for s in RECORD_STATES:
			rows += 1
			var r := row(a, s)
			if bool(r["possible"]):
				possible += 1
				match str(r["verdict"]):
					"promote_existing_identity":
						promote += 1
					"mint_with_possible_match_link":
						link += 1
					"mint_fresh":
						fresh += 1
	return {
		"arrival_classes": ARRIVAL_CLASSES.size(),
		"record_states": RECORD_STATES.size(),
		"rows": rows, "possible_rows": possible,
		"impossible_rows": rows - possible,
		"promote_rows": promote, "link_rows": link,
		"fresh_rows": fresh,
		"hazards": HAZARDS.size(), "vrf_rows": 1,
		"fixture_legs": 6,
	}


## Seed a pre-existing record (world generation, a former
## fortress member, a culled or dead figure). Returns its id.
func seed_record(data: Dictionary) -> int:
	var id := next_id
	next_id += 1
	records[id] = {
		"id": id,
		"name": str(data.get("name", "")),
		"aliases": (data.get("aliases", []) as Array).duplicate(),
		"kin": (data.get("kin", []) as Array).duplicate(),
		"state": str(data.get("state",
			"live_historical_figure")),
		"relationships":
			(data.get("relationships", []) as Array).duplicate(),
		"skills": (data.get("skills", {}) as Dictionary).duplicate(),
		"possessions":
			(data.get("possessions", []) as Array).duplicate(),
		"grudges": (data.get("grudges", []) as Array).duplicate(),
		"fortress_fields":
			(data.get("fortress_fields", {}) as Dictionary).duplicate(),
		"live_on_map": bool(data.get("live_on_map", false)),
		"possible_match_of": -1,
		"tombstoned": false,
	}
	return id


func _mint(arrival: Dictionary, possible_match_of: int) -> int:
	var id := seed_record({
		"name": arrival.get("name", ""),
		"aliases": arrival.get("aliases", []),
		"kin": arrival.get("kin", []),
		"state": "live_historical_figure",
		"relationships": arrival.get("relationships", []),
		"skills": arrival.get("skills", {}),
		"possessions": arrival.get("possessions", []),
		"grudges": arrival.get("grudges", []),
		"fortress_fields": arrival.get("fortress_fields", {}),
		"live_on_map": true,
	})
	records[id]["possible_match_of"] = possible_match_of
	return id


static func _union(a: Array, b: Array) -> Array:
	var out := a.duplicate()
	for v in b:
		if v not in out:
			out.append(v)
	return out


## Merge arrival fields into a promoted record: union for
## relationships, possessions and grudges, maximum per
## skill, fortress-era fields retained and overlaid, never
## discarded and never duplicated.
func _merge_into(id: int, arrival: Dictionary) -> void:
	var r: Dictionary = records[id]
	r["relationships"] = _union(r["relationships"],
		arrival.get("relationships", []))
	r["possessions"] = _union(r["possessions"],
		arrival.get("possessions", []))
	r["grudges"] = _union(r["grudges"],
		arrival.get("grudges", []))
	r["kin"] = _union(r["kin"], arrival.get("kin", []))
	r["aliases"] = _union(r["aliases"],
		arrival.get("aliases", []))
	var skills: Dictionary = r["skills"]
	for k in (arrival.get("skills", {}) as Dictionary):
		skills[k] = maxi(int(skills.get(k, 0)),
			int(arrival["skills"][k]))
	var ff: Dictionary = r["fortress_fields"]
	for k in (arrival.get("fortress_fields", {}) as Dictionary):
		ff[k] = arrival["fortress_fields"][k]


## Resolve 1 arrival. Promotion happens once, at arrival:
## the same arrival token re-presented (a re-listing) is a
## no-op, never a re-merge. A carried identity that is
## already live on the map is a duplicate and is refused,
## so 1 figure is never live under 2 identities.
func arrive(arrival: Dictionary) -> Dictionary:
	var arrival_class := str(arrival.get("arrival_class", ""))
	if arrival_class not in ARRIVAL_CLASSES:
		return {"standing": "rejected_unknown_arrival_class"}
	var token := str(arrival.get("token", ""))
	if token.is_empty():
		return {"standing": "rejected_no_arrival_token"}
	if token in arrival_tokens:
		return {"standing": "already_resolved_no_remerge",
			"token": token}
	arrival_tokens.append(token)
	var carried := int(arrival.get("carried_identity_id", -1))
	if carried >= 0 and records.has(carried) \
			and not bool(records[carried]["tombstoned"]):
		var state := str(records[carried]["state"])
		if bool(records[carried]["live_on_map"]):
			return {"standing": "duplicate_refused",
				"identity_id": carried,
				"duplicate_cited": DUPLICATE_CITED}
		if state in ["live_historical_figure",
				"former_fortress_member"]:
			_merge_into(carried, arrival)
			records[carried]["state"] = \
				"live_historical_figure"
			records[carried]["live_on_map"] = true
			return {"standing": "promoted",
				"identity_id": carried,
				"presentation": "returning_citizen"
					if state == "former_fortress_member"
						or arrival_class
							== "returning_citizen"
					else "known_historical_figure",
				"inherited": true}
		# Culled or dead: partly materialised or gone. Mint
		# fresh with an uncertain possible-match link and
		# inherit nothing; the dead are never resurrected
		# by an arrival claiming their identity.
		var linked := _mint(arrival, carried)
		return {"standing": "minted_with_possible_match_link",
			"identity_id": linked,
			"possible_match_of": carried,
			"presentation": "possible_match_uncertain",
			"inherited": false}
	# No carried identity: name plus kin, or a known alias,
	# earns only an uncertain link; name alone is refused
	# outright and mints a stranger who inherits nothing.
	var name := str(arrival.get("name", ""))
	var kin: Array = arrival.get("kin", [])
	var aliases: Array = arrival.get("aliases", [])
	for id in records:
		var r: Dictionary = records[id]
		if bool(r["tombstoned"]) \
				or str(r["state"]) == "dead_figure":
			continue
		var name_kin := name == str(r["name"]) \
			and not kin.is_empty() \
			and _union(r["kin"], kin).size() \
				< (r["kin"] as Array).size() + kin.size()
		var alias_hit := false
		for a in aliases:
			if a in (r["aliases"] as Array) \
					or a == str(r["name"]):
				alias_hit = true
		if name_kin or alias_hit:
			var linked2 := _mint(arrival, int(id))
			return {
				"standing": "minted_with_possible_match_link",
				"identity_id": linked2,
				"possible_match_of": int(id),
				"presentation": "possible_match_uncertain",
				"inherited": false}
	var fresh := _mint(arrival, -1)
	return {"standing": "minted_fresh", "identity_id": fresh,
		"presentation": "stranger", "inherited": false,
		"name_only_matching_allowed":
			NAME_ONLY_MATCHING_ALLOWED}


## Departure is rowed symmetrically with arrival: the
## record is kept, fields intact, as a former fortress
## member, so a later return promotes the same identity.
func depart(id: int) -> Dictionary:
	if not records.has(id) \
			or not bool(records[id]["live_on_map"]):
		return {"standing": "rejected_not_live"}
	records[id]["live_on_map"] = false
	records[id]["state"] = "former_fortress_member"
	return {"standing": "departed_record_kept",
		"identity_id": id}


## Duplicate repair, citing Prompt 62.93: if a minted record
## and the original both materialised and the match is later
## proven, merge the minted fields into the original,
## tombstone the minted id (never reused) and re-point its
## possible-match link. No reference is stranded.
func repair_duplicate(original_id: int,
		minted_id: int) -> Dictionary:
	if not records.has(original_id) \
			or not records.has(minted_id) \
			or original_id == minted_id:
		return {"standing": "rejected_repair"}
	var minted: Dictionary = records[minted_id]
	_merge_into(original_id, minted)
	records[original_id]["live_on_map"] = \
		bool(records[original_id]["live_on_map"]) \
		or bool(minted["live_on_map"])
	minted["live_on_map"] = false
	minted["tombstoned"] = true
	minted["possible_match_of"] = original_id
	return {"standing": "duplicate_merged_tombstoned",
		"identity_id": original_id,
		"tombstoned_id": minted_id,
		"duplicate_cited": DUPLICATE_CITED}


## Legends and fortress lists reconcile to 1 row per live
## identity; tombstones and possible-match links never list
## a figure twice or as established identity.
func listed_identity_ids() -> Array:
	var out: Array = []
	for id in records:
		if bool(records[id]["live_on_map"]) \
				and not bool(records[id]["tombstoned"]):
			out.append(int(id))
	out.sort()
	return out


func save_state() -> Dictionary:
	return {"records": records.duplicate(true),
		"next_id": next_id,
		"arrival_tokens": arrival_tokens.duplicate()}


func load_state(data: Dictionary) -> void:
	records = (data.get("records", {}) as Dictionary).duplicate(true)
	next_id = int(data.get("next_id", 1))
	arrival_tokens.clear()
	for t in data.get("arrival_tokens", []):
		arrival_tokens.append(str(t))


static func fixture_legs() -> Array:
	var legs: Array = []
	for leg in ["returning_citizen_promotion",
			"culled_figure_possible_match",
			"alias_returner", "same_name_stranger",
			"visitor_and_caravan_routes",
			"duplicate_detection_repair"]:
		legs.append({
			"leg": leg, "fixture_cited": "6.14",
			"outside_data_save": true,
			"listed_in_start_playing": false,
			"writes_gamelog_legends_records": false,
			"status": "PARTIAL-until-staged-genuine",
			"negative_assertions": [
				"one figure never live under two identities",
				"same-name stranger never inherits relationships or grudges",
				"promotion never discards fortress-era fields",
				"name-only matching never promotes",
				"possible-match link never presents as established identity",
				"promotion never re-merges on re-listing",
			],
		})
	return legs


static func validate() -> Array[String]:
	var errs: Array[String] = []
	for a in ARRIVAL_CLASSES:
		for s in RECORD_STATES:
			var r := row(a, s)
			if r.is_empty():
				errs.append("missing %s|%s" % [a, s])
				continue
			for field in ["entity_class", "identity_key_form",
					"transition", "heir_or_successor_rule",
					"reference_class", "fate",
					"id_reuse_epoch_rule",
					"stale_reference_presentation",
					"matching_evidence", "merge_relationships",
					"merge_skills", "merge_possessions",
					"merge_grudges", "feedback_surface"]:
				if str(r.get(field, "")).is_empty():
					errs.append("%s|%s missing %s"
						% [a, s, field])
			if bool(r["name_only_matching_allowed"]):
				errs.append("%s|%s name-only allowed" % [a, s])
	var c := census()
	if int(c["rows"]) != 25 or int(c["possible_rows"]) != 23 \
			or int(c["impossible_rows"]) != 2 \
			or int(c["promote_rows"]) != 10 \
			or int(c["link_rows"]) != 9 \
			or int(c["fresh_rows"]) != 4:
		errs.append("census split %s" % str(c))
	return errs
