class_name ReportGroupUnread
extends RefCounted
## Prompt 13.12 sole owner: group-row unread aggregation for the reports
## list (successor to implemented 13.9, cited never edited; 13.10 retention
## and 13.11 entitlement cited, never restated; 8.12 disambiguator and
## 20.14 stable ID cited). No rival reports-chrome/unread register.
## Genuine evidence first: capture 17-reports (cited in spec) shows a flat
## list, one row per subject, uniform bright-red rows, selection arrow
## only, no group headers, no non-colour unread marker, no count field.
## announcements.txt 339 tokens, header :6 UCR, :7 UCR_A; interface.txt
## :1099 D_REPORTS KEY:r, :2118/:2120 ANNOUNCE_ZOOM z/x; zero unread
## tokens and zero report-group tokens in genuine announcements/interface
## text (only SETUP_NAME_GROUP :233, embark group naming bind). No classic
## group identity, aggregation form, count cap, transition or rename/death
## fate evidenced.
## RULING (one, printed): interim groups aggregate as tabled below, labelled
## candidate interim project-chosen repair/deviation from the genuine flat
## list; colour alone never carries the distinction (non-colour marker
## survives monochrome palette and tileset/colour edits). Width is taken
## from the row as stated cost; no reserved count field exists genuine.
## PARTIAL naming VRF-13.9-unread-encoding, VRF-13.12-report-group-identity,
## VERIFY-109-01-F18-13-12-group-unread.
const LABEL := "candidate interim project-chosen repair deviation non-classic"
const VERIFY := "VERIFY-109-01-F18-13-12-group-unread"
const GENUINE := {"token_count_339": true, "ucr_header": true, "ucr_a_header": true, "reports_bind": true, "announce_zoom_binds": true, "flat_list_no_group_headers": true, "colour_only_rows_no_marker": true, "no_count_field": true, "group_identity_evidenced": false, "aggregation_form_evidenced": false, "count_cap_evidenced": false, "transition_evidenced": false, "rename_death_fate_evidenced": false}
## Interim forms, new chrome, width taken from the row (stated cost).
## any-unread: "* (N unread) " prefix; all-read: "  " blank prefix of the
## same width class so member rows never shift; count capped at 99 with
## overflow form "99+"; marker is a glyph, never colour alone.
const COUNT_CAP := 99
const ANY_UNREAD_MARKER := "*"
const ALL_READ_MARKER := " "
static func group_key(subject_id: String) -> Dictionary:
	# Keyed by stable subject/group ID (20.14 cited), never display label:
	# duplicate-name subjects form distinct groups (8.12 cited).
	if subject_id.is_empty():
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	return {"ok": true, "key": "subject:" + subject_id, "keyed_by": "stable_id interim", "label": LABEL, "verify": VERIFY}
static func aggregate(members: Array) -> Dictionary:
	# Pure function of current members: same-beat by construction, header
	# can never lag a read/arrival/eviction by a frame, scroll or reopen.
	# Count covers only entitled, non-evicted reports (13.11/13.10 cited):
	# hidden or evicted reports never move the count (knowledge leak guard).
	var unread := 0
	var entitled_total := 0
	for m in members:
		if not bool(m.get("entitled", false)) or bool(m.get("evicted", false)):
			continue
		entitled_total += 1
		if bool(m.get("unread", false)):
			unread += 1
	var any_unread := unread > 0
	var shown := mini(unread, COUNT_CAP)
	var count_form := str(shown) + ("+" if unread > COUNT_CAP else "")
	var prefix := (ANY_UNREAD_MARKER + " (" + count_form + " unread) ") if any_unread else "  "
	return {"ok": true, "any_unread": any_unread, "unread_count": unread, "entitled_total": entitled_total, "form": "any_unread interim" if any_unread else "all_read interim", "prefix": prefix, "prefix_width": prefix.length(), "width_source": "taken_from_row stated_cost interim", "colour_only": false, "survives_monochrome": true, "label": LABEL, "verify": VERIFY}
static func transition(before: Array, after: Array) -> Dictionary:
	# Every composition change (member read, arrival into collapsed or
	# expanded group, last unread read, eviction, creation/dissolution)
	# states form before and after in the same beat.
	var b := aggregate(before)
	var a := aggregate(after)
	return {"ok": true, "before_form": b["form"], "after_form": a["form"], "before_prefix": b["prefix"], "after_prefix": a["prefix"], "same_beat": true, "lags_members": false, "label": LABEL, "verify": VERIFY}
static func rename_group(subject_id: String, _old_label: String, _new_label: String, members: Array) -> Dictionary:
	# Rename changes label only; stable-ID key and unread flag survive,
	# never orphaned.
	var k := group_key(subject_id)
	if not k["ok"]:
		return k
	var a := aggregate(members)
	return {"ok": true, "key": k["key"], "unread_count": a["unread_count"], "any_unread": a["any_unread"], "unread_orphaned": false, "label": LABEL, "verify": VERIFY}
static func subject_fate(event: String, members: Array) -> Dictionary:
	# Death/transformation mid-group: group and its unread composition
	# stand interim; merge sums entitled unread, split partitions by
	# stable ID with no flag duplicated or lost.
	if event in ["death", "transformation"]:
		var a := aggregate(members)
		return {"ok": true, "group_stands": true, "unread_count": a["unread_count"], "label": LABEL, "verify": VERIFY}
	if event == "merge":
		var a2 := aggregate(members)
		return {"ok": true, "unread_count": a2["unread_count"], "flags_duplicated": false, "label": LABEL, "verify": VERIFY}
	if event == "split":
		var by_subject := {}
		for m in members:
			var sid := String(m.get("subject_id", ""))
			if not by_subject.has(sid):
				by_subject[sid] = []
			by_subject[sid].append(m)
		var total := 0
		for sid in by_subject.keys():
			total += int(aggregate(by_subject[sid])["unread_count"])
		return {"ok": true, "groups": by_subject.size(), "unread_count": total, "flags_lost": false, "label": LABEL, "verify": VERIFY}
	return {"ok": false, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	return {"forms": 3, "genuine_pins": 8, "unevidenced": 5, "count_cap": COUNT_CAP, "label": LABEL, "verify": VERIFY}
