extends RefCounted

## Prompt 2.12 sole owner: reveal partition. Tile
## revealed (Prompt 2.3 flag, cited, restated none),
## contents known and knower set are separate states.
## Neighbours 2.5 freshness and 2.6 precedence cited,
## not re-audited. Knowledge rows use the single
## template owned by Prompt 70.34, cited, never
## redefined; registers 140.20 and 444.17 inherit
## that schema, cited by label only. No rival knower,
## ceiling, leakage or belief vocabulary is minted.
## Genuine 0.47.05 init/interface text checked
## 2026-12-19 names only ANIMAL_TRAINING_KNOWLEDGE
## and RUMOR_SPREAD / SERVICE_ORDER_RUMOR_RECEIVED /
## RETURNING_RUMOR_RECEIVED announcement tokens and
## REVEAL_ALL_HISTORY in world_gen, and no knowledge
## ceiling, knower set, leakage verdict, belief,
## propagation, forgetting or correction rule in
## announcements/d_init/init/interface/world_gen
## text, so no classic epistemics rule is claimed
## and those tokens are not generalised. All rows
## candidate, interim, project-chosen, non-classic
## while VERIFY-40.15-2-12-knowledge is open, so
## consumers report PARTIAL naming it and Prompt
## 70.34, never pass.
## Printed interim rulings: geometry, contents and
## occupants are learned separately per knower, so
## learning shape grants no contents or occupants;
## the player on a Prompt 2.3 revealed tile reads
## live current contents per Prompt 2.5, while every
## in-world knower holds a snapshot stamped as-of
## its observation and later unseen change leaves a
## stale-as-of belief, never silent updating and
## never silent erasure; a dwarf's sight becomes
## fortress, civilisation or another dwarf's
## knowledge only through the rowed report or rumour
## channel with its printed delay, hops, distortion
## and carrier, never by seeing alone; concealment
## is mere non-rendering for the player and
## stale-as-of retention in-world, never forgetting,
## and there is no decay or forgetting row; re-reveal
## refreshes only the component its channel observes.
## Hazards repaired, labelled interim: one knower's
## reveal silently granting another's is refused;
## concealment erasing or retaining knowledge
## contrary to rows is refused; contents updating
## unseen behind a revealed tile for an in-world
## knower is refused. No surface computes from live
## truth where its row assigns a ceiling or stale or
## false belief; the player live surface is entitled
## per Prompt 2.5, labelled as such, not a leak.

const VERIFY_ROW := "VERIFY-40.15-2-12-knowledge"
const LABEL := "candidate interim project-chosen non-classic"
const COMPONENTS := ["geometry", "contents", "occupants"]
const KNOWERS := ["player", "individual_dwarf", "fortress",
	"civilisation"]
const CHANNELS := ["direct_sight", "report", "legends", "rumour"]
const STATES := ["unknown", "believed_true", "believed_false",
	"known", "stale_as_of"]
const REPORT_DELAY := {"player": 10, "individual_dwarf": 5,
	"fortress": 10, "civilisation": 100}
const RUMOUR_DELAY_PER_HOP := 50
const MAX_RUMOUR_HOPS := 3
const ABSENT := "absent"
const UNDISCOVERED_TEXT := "undiscovered"

const REQUIRED_FIELDS := ["id", "component", "knower", "channel",
	"possible", "impossible_reason", "subject_fact", "host",
	"knower_set", "per_knower_state", "learning_channel",
	"discovery_moment", "display_ceiling", "action_ceiling",
	"leakage_verdict", "propagation", "persistence",
	"correction_channel", "stale_false_action",
	"save_load_mode_fate", "verify_id", "interim_label",
	"conceal_forget_semantics", "sharing_rule"]

var records := {}
var pending: Array = []
var delivered_ids := {}
var next_report_id := 1


static func impossible_reason(component: String, knower: String,
		channel: String) -> String:
	if not COMPONENTS.has(component):
		return "unrowed component inherits nothing by analogy"
	if not KNOWERS.has(knower):
		return "unrowed knower inherits nothing by analogy"
	if not CHANNELS.has(channel):
		return "unrowed channel inherits nothing by analogy"
	if knower == "player" and channel == "rumour":
		return "player is not an in-world rumour carrier; announcements are the report channel"
	if knower == "player" and channel == "legends" \
			and component == "occupants":
		return "legends gives historical record, never current tile occupants"
	if knower == "individual_dwarf" and channel == "legends":
		return "no legends surface grants a dwarf a tile fact in fortress play"
	if knower == "fortress" and channel == "direct_sight":
		return "fortress collective has no eyes; member sight is individual until reported"
	if knower == "fortress" and channel == "legends":
		return "fortress learns in-world by report or rumour, never by legends"
	if knower == "civilisation" and channel == "direct_sight":
		return "civilisation has no direct sight of a tile"
	if knower == "civilisation" and channel == "legends" \
			and component == "occupants":
		return "legends gives historical record, never current tile occupants"
	return ""


static func row_state(component: String, knower: String,
		channel: String) -> String:
	if impossible_reason(component, knower, channel) != "":
		return "unknown"
	if channel == "direct_sight":
		return "known"
	if channel == "report":
		return "stale_as_of"
	if channel == "legends":
		return "believed_true"
	if channel == "rumour" and component == "occupants":
		return "believed_false"
	return "believed_true"


static func propagation_text(component: String, knower: String,
		channel: String) -> String:
	if channel == "direct_sight":
		return "no propagation: hops 0, delay 0, carrier none; sharing only by a separate report or rumour row"
	if channel == "report":
		return "hops 1, delay %d ticks to %s, carrier reporter, distortion none; snapshot as-of source observation" % [
			int(REPORT_DELAY[knower]), knower]
	if channel == "legends":
		return "no in-world propagation: historical record, carrier legends, delay none, distortion none stated"
	if component == "occupants":
		return "hops up to 3, delay 50 ticks per hop, carrier rumour carrier, distortion occupant identity or presence unreliable, believed_false until corrected"
	return "hops up to 3, delay 50 ticks per hop, carrier rumour carrier, distortion none for %s, believed_true" % component


static func census() -> Dictionary:
	var rows: Array = []
	for component in COMPONENTS:
		for knower in KNOWERS:
			for channel in CHANNELS:
				var reason := impossible_reason(component,
					knower, channel)
				var possible := reason == ""
				var reason_text := reason
				if possible:
					reason_text = "none: row is possible"
				rows.append({
					"id": "know-%s-%s-%s" % [component,
						knower, channel],
					"component": component,
					"knower": knower,
					"channel": channel,
					"possible": possible,
					"impossible_reason": reason_text,

					"subject_fact": "tile %s fact" % component,
					"host": "tile, Prompt 2.3 revealed flag cited",
					"knower_set": "player, individual dwarf or histfig, fortress, civilisation, external reader; this row %s" % knower,
					"per_knower_state": row_state(component,
						knower, channel),
					"learning_channel": channel,
					"discovery_moment": "tick of %s observation or delivery, stamped as-of" % channel,
					"display_ceiling": "player revealed tile live current per Prompt 2.5; otherwise snapshot ceiling, unknown presents undiscovered neither-confirm-nor-deny" if knower == "player" else "snapshot ceiling: shown value is as-of observation, never live truth",
					"action_ceiling": "act only on entitled state for this component and knower; stale or false belief permitted until corrected",
					"leakage_verdict": "closed: undiscovered, withheld and absent-undiscovered present identically; no faithful leak row minted here",
					"propagation": propagation_text(component,
						knower, channel),
					"persistence": "record persists; no decay and no forgetting; concealment retains stale-as-of in-world and is mere non-rendering for player",
					"correction_channel": "direct sight re-observation or later report delivery for this component only",
					"stale_false_action": "stale or false belief may be acted on until its correction channel delivers; correction replaces this component only",
					"save_load_mode_fate": "records and pending reports saved verbatim; load neither refreshes stale belief nor resurrects undiscovered contents; mode transfer carries records as saved",
					"verify_id": VERIFY_ROW,
					"interim_label": LABEL,
					"conceal_forget_semantics": "concealment is mere non-rendering for player, stale-as-of retention in-world, never forgetting",
					"sharing_rule": "no silent sharing: another knower learns only through its own rowed channel",
				})
	return {"rows": rows, "verify_row": VERIFY_ROW,
		"label": LABEL, "template": "70.34",
		"registers": "140.20/444.17"}


static func validate_census() -> Dictionary:
	var errors: Array[String] = []
	var data := census()
	var rows: Array = data["rows"]
	var seen := {}
	var impossible := 0
	if rows.size() != 48:
		errors.append("census size %d" % rows.size())
	for row in rows:
		if seen.has(row["id"]):
			errors.append("duplicate row " + String(row["id"]))
		seen[row["id"]] = true
		for field in REQUIRED_FIELDS:
			if not row.has(field):
				errors.append("row missing %s %s" % [field,
					String(row["id"])])
			elif field != "possible" \
					and String(row[field]) == "":
				errors.append("row empty %s %s" % [field,
					String(row["id"])])
		if not bool(row["possible"]):
			impossible += 1
			if String(row["impossible_reason"]).begins_with(
					"none"):
				errors.append("impossible without reason "
					+ String(row["id"]))
		if String(row["verify_id"]) != VERIFY_ROW:
			errors.append("verify row " + String(row["id"]))
	if impossible != 17:
		errors.append("impossible count %d" % impossible)
	return {"ok": errors.is_empty(), "errors": errors,
		"rows": rows.size(), "impossible": impossible}


static func row_for(component: String, knower: String,
		channel: String) -> Dictionary:
	for row in census()["rows"]:
		if row["component"] == component \
				and row["knower"] == knower \
				and row["channel"] == channel:
			return row
	return {}


func _key(tile: String, component: String, knower: String,
		knower_id: String) -> String:
	return "%s|%s|%s:%s" % [tile, component, knower, knower_id]


func _refused(reason: String) -> Dictionary:
	return {"ok": false, "reason": reason, "state": "unknown"}


func learn_direct(tile: String, component: String,
		knower: String, knower_id: String, value: String,
		tick: int, sight_or_revealed: bool) -> Dictionary:
	var reason := impossible_reason(component, knower,
		"direct_sight")
	if reason != "":
		return _refused(reason)
	if not sight_or_revealed:
		return _refused("no sight or Prompt 2.3 revealed gate: direct learning refused")
	records[_key(tile, component, knower, knower_id)] = {
		"tile": tile, "component": component,
		"knower": knower, "knower_id": knower_id,
		"state": "known", "value": value, "as_of": tick,
		"channel": "direct_sight",
		"live": knower == "player",
		"correction_channel": "direct sight re-observation or later report delivery",
	}
	return {"ok": true, "reason": "none", "state": "known"}


func learn_legends(tile: String, component: String,
		knower: String, knower_id: String, value: String,
		historical_tick: int) -> Dictionary:
	var reason := impossible_reason(component, knower, "legends")
	if reason != "":
		return _refused(reason)
	records[_key(tile, component, knower, knower_id)] = {
		"tile": tile, "component": component,
		"knower": knower, "knower_id": knower_id,
		"state": "believed_true", "value": value,
		"as_of": historical_tick, "channel": "legends",
		"live": false,
		"correction_channel": "direct sight re-observation or later report delivery",
	}
	return {"ok": true, "reason": "none",
		"state": "believed_true"}


func enqueue_report(source_knower: String, source_id: String,
		dest_knower: String, dest_id: String, tile: String,
		component: String, tick: int, channel: String = "report",
		withheld: bool = false, hops: int = 1) -> Dictionary:
	if channel != "report" and channel != "rumour":
		return _refused("propagation channel must be report or rumour")
	var reason := impossible_reason(component, dest_knower,
		channel)
	if reason != "":
		return _refused(reason)
	if channel == "report" and hops != 1:
		return _refused("report hops rowed exactly 1")
	if channel == "rumour" and (hops < 1 \
			or hops > MAX_RUMOUR_HOPS):
		return _refused("rumour hops beyond rowed bound 3")
	var src_key := _key(tile, component, source_knower,
		source_id)
	if not records.has(src_key):
		return _refused("source knower has no record to report: private sight absent, nothing shared")
	var src: Dictionary = records[src_key]
	if String(src["state"]) == "unknown":
		return _refused("source state unknown: nothing to report")
	var delay := RUMOUR_DELAY_PER_HOP * hops
	if channel == "report":
		delay = int(REPORT_DELAY[dest_knower])
	var report_id := next_report_id
	next_report_id += 1
	pending.append({
		"id": report_id, "tile": tile,
		"component": component,
		"source_knower": source_knower,
		"source_id": source_id,
		"dest_knower": dest_knower, "dest_id": dest_id,
		"channel": channel, "hops": hops, "delay": delay,
		"value": String(src["value"]),
		"as_of": int(src["as_of"]),
		"enqueued_tick": tick,
		"due_tick": -1 if withheld else tick + delay,
		"withheld": withheld,
	})
	return {"ok": true, "reason": "none", "id": report_id,
		"due_tick": -1 if withheld else tick + delay,
		"state": "withheld" if withheld else "pending"}


func grant_report(report_id: int, tick: int) -> Dictionary:
	for item in pending:
		if int(item["id"]) == report_id:
			if not bool(item["withheld"]):
				return _refused("report not withheld")
			item["withheld"] = false
			item["due_tick"] = tick + int(item["delay"])
			return {"ok": true, "reason": "none",
				"id": report_id,
				"due_tick": int(item["due_tick"])}
	return _refused("no such pending report")


func advance(tick: int) -> Array:
	var delivered: Array = []
	var remaining: Array = []
	for item in pending:
		if bool(item["withheld"]) \
				or int(item["due_tick"]) > tick:
			remaining.append(item)
			continue
		if delivered_ids.has(int(item["id"])):
			continue
		delivered_ids[int(item["id"])] = true
		var state := row_state(String(item["component"]),
			String(item["dest_knower"]),
			String(item["channel"]))
		var value := String(item["value"])
		if String(item["channel"]) == "rumour" \
				and String(item["component"]) == "occupants":
			value = "rumoured:" + value
		records[_key(String(item["tile"]),
			String(item["component"]),
			String(item["dest_knower"]),
			String(item["dest_id"]))] = {
			"tile": String(item["tile"]),
			"component": String(item["component"]),
			"knower": String(item["dest_knower"]),
			"knower_id": String(item["dest_id"]),
			"state": state, "value": value,
			"as_of": int(item["as_of"]),
			"channel": String(item["channel"]),
			"live": false,
			"correction_channel": "direct sight re-observation or later report delivery",
		}
		delivered.append(item.duplicate(true))
	pending = remaining
	return delivered


func record_for(tile: String, component: String,
		knower: String, knower_id: String,
		now_tick: int) -> Dictionary:
	var key := _key(tile, component, knower, knower_id)
	if not records.has(key):
		return {"state": "unknown",
			"effective_state": "unknown", "value": "",
			"as_of": -1, "channel": "none", "live": false}
	var rec: Dictionary = records[key].duplicate(true)
	var effective := String(rec["state"])
	if effective == "known" and knower != "player" \
			and now_tick > int(rec["as_of"]):
		effective = "stale_as_of"
	rec["effective_state"] = effective
	return rec


func surface(tile: String, component: String, knower: String,
		knower_id: String, now_tick: int, live_value: String,
		revealed_flag: bool) -> Dictionary:
	if knower == "player":
		if revealed_flag:
			return {"presentation": "live",
				"text": live_value, "state": "known",
				"as_of": now_tick,
				"leakage": "entitled live per Prompt 2.5, not a leak"}
		return {"presentation": "undiscovered",
			"text": UNDISCOVERED_TEXT, "state": "unknown",
			"as_of": -1,
			"leakage": "closed neither-confirm-nor-deny"}
	var rec := record_for(tile, component, knower, knower_id,
		now_tick)
	var state := String(rec["effective_state"])
	if state == "unknown":
		return {"presentation": "undiscovered",
			"text": UNDISCOVERED_TEXT, "state": state,
			"as_of": -1,
			"leakage": "closed neither-confirm-nor-deny"}
	var value := String(rec["value"])
	if state == "stale_as_of":
		var stale_presentation := "stale_value"
		if value == ABSENT:
			stale_presentation = "stale_absent"
		return {"presentation": stale_presentation,
			"text": "%s (as of tick %d)" % [value,
				int(rec["as_of"])],
			"state": state, "as_of": int(rec["as_of"]),
			"leakage": "closed snapshot ceiling"}
	if value == ABSENT and state == "known":
		return {"presentation": "absent", "text": ABSENT,
			"state": state, "as_of": int(rec["as_of"]),
			"leakage": "closed snapshot ceiling"}
	var presentation := "value"
	if state.begins_with("believed"):
		presentation = "believed"
	return {"presentation": presentation,
		"text": value, "state": state,
		"as_of": int(rec["as_of"]),
		"leakage": "closed snapshot ceiling"}


func conceal(tile: String, component: String, knower: String,
		knower_id: String, mode: String) -> Dictionary:
	if mode == "forget" or mode == "erase":
		return _refused("concealment erasing knowledge contrary to rows refused: no forgetting row")
	if mode != "non_rendering" and mode != "stale_retention":
		return _refused("unrowed concealment mode refused")
	if knower == "player" and mode != "non_rendering":
		return _refused("player concealment is mere non-rendering only")
	return {"ok": true, "reason": "none",
		"semantics": "mere non-rendering for player, stale-as-of retention in-world, never forgetting",
		"record": record_for(tile, component, knower,
			knower_id, 0)}


static func silent_sharing_refused() -> bool:
	return true


static func unseen_update_refused(knower: String) -> bool:
	# Player live surface is entitled per Prompt 2.5;
	# every in-world knower keeps its snapshot.
	return knower != "player"


func serialize() -> Dictionary:
	return {"records": records.duplicate(true),
		"pending": pending.duplicate(true),
		"delivered_ids": delivered_ids.keys(),
		"next_report_id": next_report_id}


func load_from(data: Dictionary) -> Dictionary:
	var new_records: Dictionary = data.get("records", {})
	var new_pending: Array = data.get("pending", [])
	for key in new_records:
		var rec: Dictionary = new_records[key]
		if not STATES.has(String(rec.get("state", ""))):
			return _refused("forged state vocabulary refused")
		if String(rec["state"]) == "unknown" \
				and String(rec.get("value", "")) != "":
			return _refused("forged unknown carrying a value refused")
		if String(rec["state"]) != "unknown" \
				and int(rec.get("as_of", -1)) < 0:
			return _refused("forged stale or believed record without as-of refused")
		if String(rec.get("correction_channel", "")) == "":
			return _refused("forged record without correction channel refused")
		if impossible_reason(String(rec.get("component", "")),
				String(rec.get("knower", "")),
				String(rec.get("channel", ""))) != "":
			return _refused("forged impossible knowledge row refused")
	var seen_ids := {}
	for item in new_pending:
		if seen_ids.has(int(item.get("id", -1))):
			return _refused("forged duplicate pending report refused")
		seen_ids[int(item["id"])] = true
		if impossible_reason(String(item.get("component", "")),
				String(item.get("dest_knower", "")),
				String(item.get("channel", ""))) != "":
			return _refused("forged impossible pending report refused")
	records = new_records.duplicate(true)
	pending = new_pending.duplicate(true)
	delivered_ids = {}
	for report_id in data.get("delivered_ids", []):
		delivered_ids[int(report_id)] = true
	next_report_id = int(data.get("next_report_id", 1))
	return {"ok": true, "reason": "none", "state": "loaded"}
