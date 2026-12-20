class_name ReportUniqueProtection
extends RefCounted
## Prompt 13.14 sole owner: communication-class protection and eviction
## tombstones for unique genuine reports, and flood protection for
## announcement-log speech acts on that surface. Cites 13.10 retention
## survival arithmetic/report identity and 13.12 unread aggregation;
## neither restated. No live consumers rewired.
## Genuine evidence first: announcements.txt 339 tokens, header :6 UCR
## unit combat/hunting/sparring reports, :7 UCR_A appends/creates none,
## :91 DIPLOMAT_ARRIVAL A_D:D_D:P:R, :98 STRANGE_MOOD A_D:D_D:P:R,
## :104 MOOD_BUILDING_CLAIMED A_D:D_D:P:R, :281 NEW_DEMAND A_D:D_D,
## :282 NEW_MANDATE A_D:D_D, :325 PETITION_IGNORED A_D:D_D,
## :339-342 CRIME_WITNESS family A_D:D_D:BOX:P:R (all announcement-log
## entries, D_D no UCR: speech acts are not report rows);
## interface.txt :1097 D_ANNOUNCE, :1099 D_REPORTS KEY:r.
## Zero tombstone/unique/protection/evict/retention/speech tokens in
## genuine announcements/interface text: no classic classification,
## eviction order, protected bound, tombstone form or sole-record
## escalation evidenced. No ghost-accusation announcement type exists.
## Interim rows candidate/project-chosen/non-classic, PARTIAL naming
## VERIFY-29.8-report-eviction, VERIFY-111-01-F18-13-14-unique-protection.
## Classification interim follows whether the row/entry is the only
## record of a delivered message, never merely its priority band.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-111-01-F18-13-14-unique-protection"
const SPEC_VERIFY := "VERIFY-29.8-report-eviction"
const GENUINE := {"token_count_339": true, "ucr_header": true, "ucr_a_header": true, "diplomat_arrival_dd": true, "strange_mood_dd": true, "mood_claimed_dd": true, "new_demand_dd": true, "new_mandate_dd": true, "petition_ignored_dd": true, "crime_witness_dd": true, "announce_reports_binds": true, "classification_evidenced": false, "eviction_order_evidenced": false, "protected_bound_evidenced": false, "tombstone_evidenced": false, "escalation_evidenced": false, "ghost_accusation_type": false}
## Full tuple per class: speaker/source, channel, range/occlusion,
## perceiver/audience, delay, failure form, plus surface, class verdict,
## eviction rank and tombstone form.
const TABLE := {
	"combat_hunting_sparring_report": {"surface": "reports interim", "class": "interchangeable interim", "eviction": "evicted first oldest-first interim", "tombstone": "counted trace only interim", "source": "subject unit interim", "channel": "UCR report interim", "range_occlusion": "participant perception interim", "perceiver": "fortress interim", "delay": "on report interim", "failure_form": "evicted under flood interim"},
	"crime_interrogation_witness_report": {"surface": "reports interim", "class": "unique_communication interim", "eviction": "exempt up to bound, then only by other unique interim", "tombstone": "full tombstone interim", "source": "witness interim", "channel": "witness/interrogation report interim", "range_occlusion": "witness line of sight interim", "perceiver": "fortress interim", "delay": "on handoff interim", "failure_form": "sole record lost, tombstone remains interim"},
	"squad_raid_return_report": {"surface": "reports interim", "class": "unique_communication interim", "eviction": "exempt up to bound, then only by other unique interim", "tombstone": "full tombstone interim", "source": "returning squad interim", "channel": "squad/raid return report interim", "range_occlusion": "squad perception interim", "perceiver": "fortress interim", "delay": "on return interim", "failure_form": "sole record lost, tombstone remains interim"},
	"demand_announcement": {"surface": "announcement_log interim", "class": "unique_communication interim", "eviction": "exempt up to bound, then only by other unique interim", "tombstone": "full tombstone interim", "source": "demanding noble/diplomat interim", "channel": "announcement log D_D interim", "range_occlusion": "fortress-wide announcement interim", "perceiver": "player/fortress interim", "delay": "on delivery interim", "failure_form": "pending obligation survives eviction interim"},
	"mandate_announcement": {"surface": "announcement_log interim", "class": "unique_communication interim", "eviction": "exempt up to bound, then only by other unique interim", "tombstone": "full tombstone interim", "source": "mandating noble interim", "channel": "announcement log D_D interim", "range_occlusion": "fortress-wide announcement interim", "perceiver": "player/fortress interim", "delay": "on delivery interim", "failure_form": "pending obligation survives eviction interim"},
	"mood_announcement": {"surface": "announcement_log interim", "class": "unique_communication interim", "eviction": "exempt up to bound, then only by other unique interim", "tombstone": "full tombstone interim", "source": "moody dwarf interim", "channel": "announcement log D_D interim", "range_occlusion": "fortress-wide announcement interim", "perceiver": "player/fortress interim", "delay": "on utterance interim", "failure_form": "sole record lost, tombstone remains interim"},
	"crime_witness_notice": {"surface": "announcement_log interim", "class": "unique_communication interim", "eviction": "exempt up to bound, then only by other unique interim", "tombstone": "full tombstone interim", "source": "crime witness interim", "channel": "announcement log D_D BOX interim", "range_occlusion": "witness line of sight interim", "perceiver": "player/fortress interim", "delay": "on handoff interim", "failure_form": "sole record lost, tombstone remains interim"},
	"interchangeable_announcement": {"surface": "announcement_log interim", "class": "interchangeable interim", "eviction": "evicted first oldest-first interim", "tombstone": "counted trace only interim", "source": "system interim", "channel": "announcement log D_D interim", "range_occlusion": "fortress-wide announcement interim", "perceiver": "player/fortress interim", "delay": "on delivery interim", "failure_form": "evicted/coalesced under spam interim"},
}
static func row(cls: String) -> Dictionary:
	if not TABLE.has(cls):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var r: Dictionary = TABLE[cls].duplicate()
	r["ok"] = true
	r["report_class"] = cls
	r["label"] = LABEL
	r["verify"] = VERIFY
	return r
static func is_unique(cls: String) -> bool:
	return TABLE.has(cls) and String(TABLE[cls]["class"]).begins_with("unique")
## Flood one surface interim: interchangeable oldest-first evicted first;
## unique exempt while unique count <= protected_bound (surface may exceed
## cap, stated protection consequence); beyond bound oldest unique evictable
## only by other unique rows and leaves a full tombstone. Rows:
## {id, class, tick, seq, speaker, delivered_tick, pending_obligation}.
static func flood(rows: Array, cap: int, protected_bound: int, eviction_tick: int) -> Dictionary:
	for r in rows:
		if not TABLE.has(String(r.get("class", ""))):
			return {"ok": false, "label": LABEL, "verify": VERIFY}
	var sorted := rows.duplicate()
	sorted.sort_custom(func(a, b): return [int(a["tick"]), int(a["seq"])] < [int(b["tick"]), int(b["seq"])])
	var survivors: Array = sorted.duplicate()
	var evicted: Array = []
	var tombstones: Array = []
	# Interchangeable first, oldest first.
	while survivors.size() > cap:
		var idx := -1
		for i in survivors.size():
			if not is_unique(String(survivors[i]["class"])):
				idx = i
				break
		if idx < 0:
			break
		evicted.append(survivors[idx])
		survivors.remove_at(idx)
	# Unique only by other unique, beyond the protected bound.
	while survivors.size() > cap:
		var unique_count := 0
		for r in survivors:
			if is_unique(String(r["class"])):
				unique_count += 1
		if unique_count <= protected_bound:
			break
		var victim: Dictionary = survivors[0]
		for r in survivors:
			if is_unique(String(r["class"])):
				victim = r
				break
		survivors.erase(victim)
		evicted.append(victim)
		tombstones.append(tombstone(victim, eviction_tick))
	var survivor_ids: Array = []
	for r in survivors:
		survivor_ids.append(int(r["id"]))
	var evicted_ids: Array = []
	var pending_survivors: Array = []
	for r in evicted:
		evicted_ids.append(int(r["id"]))
		# Sole-record escalation: evicting the record never cancels a
		# pending obligation; it stays discoverable via its tombstone.
		if bool(r.get("pending_obligation", false)):
			pending_survivors.append(int(r["id"]))
	return {"ok": true, "survivor_ids": survivor_ids, "evicted_ids": evicted_ids, "tombstones": tombstones, "pending_obligations_surviving": pending_survivors, "over_cap_by_protection": maxi(0, survivors.size() - cap), "label": LABEL, "verify": VERIFY}
static func tombstone(r: Dictionary, eviction_tick: int) -> Dictionary:
	# Records loss without resurrecting destroyed content.
	return {"form": "tombstone interim", "report_id": int(r["id"]), "report_class": String(r["class"]), "surface": String(TABLE[String(r["class"])]["surface"]), "speaker_or_source": String(r.get("speaker", "")), "delivered_tick": int(r.get("delivered_tick", r["tick"])), "evicted_tick": eviction_tick, "content_resurrected": false, "pending_obligation": bool(r.get("pending_obligation", false)), "discoverable_via": "tombstone interim", "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var unique := 0
	for cls in TABLE:
		if is_unique(cls):
			unique += 1
	return {"classes": TABLE.size(), "unique": unique, "interchangeable": TABLE.size() - unique, "genuine_pins": 11, "unevidenced": 6, "label": LABEL, "verify": VERIFY}
