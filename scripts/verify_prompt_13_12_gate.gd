extends SceneTree
## Prompt 13.12 gate PASS PARTIAL VERIFY-109-01-F18-13-12-group-unread
const Owner = preload("res://scripts/report_group_unread.gd")
func _m(sid: String, unread: bool, entitled: bool = true, evicted: bool = false) -> Dictionary:
	return {"subject_id": sid, "unread": unread, "entitled": entitled, "evicted": evicted}
func _init() -> void:
	var fails: Array = []
	for k in ["group_identity_evidenced", "aggregation_form_evidenced", "count_cap_evidenced", "transition_evidenced", "rename_death_fate_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["token_count_339", "ucr_header", "ucr_a_header", "reports_bind", "announce_zoom_binds", "flat_list_no_group_headers", "colour_only_rows_no_marker", "no_count_field"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	# Mixed group one unread among read: any-unread form, non-colour marker.
	var mixed: Array = [_m("a", false), _m("a", true), _m("a", false)]
	var agg: Dictionary = Owner.aggregate(mixed)
	if not agg["any_unread"] or agg["unread_count"] != 1: fails.append("mixed any-unread")
	if String(agg["prefix"]).find("*") < 0 or String(agg["prefix"]).find("(1 unread)") < 0: fails.append("mixed prefix form")
	if agg["colour_only"] or not agg["survives_monochrome"]: fails.append("monochrome survives")
	# All-read distinct from mixed; reading last unread flips same beat.
	var read_all: Array = [_m("a", false), _m("a", false), _m("a", false)]
	var tr: Dictionary = Owner.transition(mixed, read_all)
	if tr["before_form"] == tr["after_form"]: fails.append("mixed vs all-read distinct")
	if not tr["same_beat"] or tr["lags_members"]: fails.append("same-beat transition")
	if Owner.aggregate(read_all)["any_unread"]: fails.append("all-read form")
	# Arrival unread into all-read group flips same beat; eviction of the
	# unread member (13.10 cited) clears it; evicted/hidden never counted.
	var arrived: Array = read_all + [_m("a", true)]
	if not Owner.aggregate(arrived)["any_unread"]: fails.append("arrival unread")
	var evicted: Array = [_m("a", false), _m("a", true, true, true)]
	if Owner.aggregate(evicted)["unread_count"] != 0: fails.append("evicted excluded")
	var hidden: Array = [_m("a", false), _m("a", true, false)]
	if Owner.aggregate(hidden)["unread_count"] != 0 or Owner.aggregate(hidden)["entitled_total"] != 1: fails.append("hidden leak guard")
	# Count cap and overflow form.
	var flood: Array = []
	for i in range(150): flood.append(_m("a", true))
	var fa: Dictionary = Owner.aggregate(flood)
	if fa["unread_count"] != 150 or String(fa["prefix"]).find("99+") < 0: fails.append("count cap overflow")
	# Group identity: stable ID never label; same-name subjects distinct.
	if Owner.group_key("id-1")["key"] == Owner.group_key("id-2")["key"]: fails.append("same-name distinct groups")
	if Owner.group_key("")["ok"]: fails.append("empty id refused")
	var two: Array = [_m("id-1", true), _m("id-2", false)]
	var split: Dictionary = Owner.subject_fate("split", two)
	if split["groups"] != 2 or split["unread_count"] != 1 or split["flags_lost"]: fails.append("split partitions")
	# Rename orphans nothing; death/transformation group stands; merge sums.
	var ren: Dictionary = Owner.rename_group("id-1", "Urist", "Urist the Bold", [_m("id-1", true)])
	if ren["unread_orphaned"] or ren["unread_count"] != 1: fails.append("rename keeps unread")
	for e in ["death", "transformation"]:
		var f: Dictionary = Owner.subject_fate(e, mixed)
		if not f["group_stands"] or f["unread_count"] != 1: fails.append("fate stands " + e)
	var mg: Dictionary = Owner.subject_fate("merge", two)
	if mg["unread_count"] != 1 or mg["flags_duplicated"]: fails.append("merge sums")
	if Owner.subject_fate("teleport", mixed)["ok"]: fails.append("unknown fate refused")
	if fails.is_empty(): print("verify_prompt_13_12_gate PASS PARTIAL census forms 3 VERIFY-109-01-F18-13-12-group-unread"); quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
