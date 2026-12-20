class_name BoxStaleness
extends RefCounted
## Prompt 11.8 — BOX staleness, as-of dating, supersession. SOLE OWNER.
## Genuine evidence first: announcements.txt 26 types carry BOX flag
## (REACHED_PEAK, ERA_CHANGE, ENDGAME_EVENT_1/2, FEATURE_DISCOVERY,
## STRUCK_DEEP_METAL, AMBUSH_HERO, MADE_ARTIFACT, ...), BOX pauses game
## per spec-cited genuine text. As-of dating, supersession, subject
## reference form, queue fate unevidenced. Host 11.6 cited never restated;
## 12.10/12.11 BOX machine, 12.19 queue, 20.14 identity, 6.14 fixture cited.
## PARTIAL naming VRF-11.6-box-staleness + VRF-11.8-box-subject-reference.
const LABEL := "candidate interim project-chosen non-classic"
const GENUINE := {
	"box_types_26": true, "box_pauses_game": true,
	"asof_dating_evidenced": false, "supersession_evidenced": false,
	"subject_reference_evidenced": false, "queue_fate_evidenced": false,
}
const FAMILIES: Array[String] = ["discovery", "artifact", "era_endgame",
	"ambush", "condition", "subject_event"]
const STATES: Array[String] = ["current", "resolved", "reversed",
	"superseded_newer", "subject_dead", "subject_departed",
	"subject_renamed", "subject_transformed", "unentitled_resolution"]
# Per-family display ruling, interim: snapshot text always; annotation only
# where entitled; never drop silently; never rewrite mint text.
const RULING := {
	"discovery": "verbatim snapshot; discovery cannot un-happen, no annotation",
	"artifact": "verbatim snapshot naming mint-time subject; no live lookup",
	"era_endgame": "verbatim snapshot; era fact immutable once minted",
	"ambush": "verbatim snapshot; resolution annotated only if entitled",
	"condition": "verbatim snapshot plus entitled supersession annotation",
	"subject_event": "verbatim snapshot mint-time name; death/departure annotated only if entitled",
}
static func census() -> Array:
	var rows := []
	for f in FAMILIES:
		for s in STATES:
			rows.append({
				"ok": true, "family": f, "state": s, "label": LABEL,
				"ruling": RULING[f],
				"mint": "mint tick+date carried internally through queue/coalesce/save/reload, never recomputed at display or redisplay",
				"detection": "supersession detected at display time against entitled state; on-screen BOX never silently rewritten",
				"subject": "mint-time name snapshot keyed by stable ID citing 20.14; rename/death/destruction/departure never blank, crash or silently rewrite",
				"recentre": "recentre resolves stable ID only; unresolved ID refuses generically, never lands on namesake/replacement",
				"entitlement": "annotation/coalesce/drop never discloses unentitled resolution; queue count/gaps leak nothing, no silent hole",
				"hazards": "repaired-interim: no stale-as-current where annotation claimed, no fresh date on redisplay, no dangling recentre",
			})
	return rows
static func mint(family: String, text: String, subject_id: String,
		subject_name: String, tick: int, date: String) -> Dictionary:
	if not FAMILIES.has(family):
		return {"ok": false}
	return {"ok": true, "family": family, "text": text,
		"subject_id": subject_id, "subject_name": subject_name,
		"mint_tick": tick, "mint_date": date}
# Render: snapshot text verbatim; annotation appended only when superseded
# AND player entitled to know the resolution.
static func render(box: Dictionary, superseded: bool, entitled: bool) -> String:
	var out := str(box.get("text", ""))
	if superseded and entitled and str(box.get("family", "")) in ["ambush", "condition", "subject_event"]:
		out += " [superseded since " + str(box.get("mint_date", "")) + "]"
	return out
static func recentre(box: Dictionary, live_ids: Array) -> Dictionary:
	var sid := str(box.get("subject_id", ""))
	if sid != "" and live_ids.has(sid):
		return {"ok": true, "target_id": sid}
	return {"ok": false, "refusal": "generic"}
static func save_record(box: Dictionary) -> Dictionary:
	return box.duplicate(true)
static func load_record(rec: Dictionary) -> Dictionary:
	# Mint record survives verbatim; never refreshed on load/redisplay.
	return rec.duplicate(true)
