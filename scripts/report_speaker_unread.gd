class_name ReportSpeakerUnread
extends RefCounted
## Prompt 13.15 sole owner: speaker/source identity in unread grouping
## and the scope of read-marking. Cites 13.12 group-row unread forms and
## stable-ID group keying, 13.14 unique-communication classes, 13.11
## entitlement and 13.10 retention; none restated. No live consumers
## rewired, no screen changed.
## Genuine evidence first: announcements.txt 339 tokens, header :1-7
## defines only BOX/P/R/A_D/D_D/UCR/UCR_A routing, :281 NEW_DEMAND
## A_D:D_D, :282 NEW_MANDATE A_D:D_D (separate announcement types, no
## ghost-accusation type); interface.txt :1097 D_ANNOUNCE, :1099
## D_REPORTS, :2118/:2120 ANNOUNCE_ZOOM z/x. Capture 16 announcements:
## flat paged log, repeated identical lines collapse to one row with
## right-aligned xN (x395, x20), and the same speaker+text appears on
## two separate rows, so collapse is not global. Capture 17 reports:
## flat uncollapsed rows, duplicate labels distinct, Enter: View
## report. Zero unread/badge/mark-read tokens in genuine announcements
## or interface text: no classic unread badge, unread group aggregation
## or read-marking state evidenced on either surface.
## Interim rows candidate/project-chosen/non-classic, PARTIAL naming
## VERIFY-29.9-unread-grouping, VERIFY-112-01-F18-13-15-speaker-unread.
## Any badge/read state below is a labelled non-classic addition, never
## classic behaviour; the announcement collapse key (text only, or
## text+date-window/run) stays under VERIFY.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-112-01-F18-13-15-speaker-unread"
const SPEC_VERIFY := "VERIFY-29.9-unread-grouping"
const GENUINE := {"token_count_339": true, "routing_header_only": true, "new_demand_dd": true, "new_mandate_dd": true, "announce_reports_binds": true, "announce_zoom_binds": true, "announcement_xn_collapse": true, "same_text_separate_rows": true, "reports_flat_uncollapsed": true, "unread_badge_evidenced": false, "unread_group_evidenced": false, "read_marking_evidenced": false, "mark_read_bind_evidenced": false, "ghost_accusation_type": false, "collapse_key_evidenced": false}
## Full tuple per surface row: speaker/source, channel, range/occlusion,
## perceiver/audience, delay, failure form, plus grouping key,
## read-marking scope and badge count rule.
const TABLE := {
	"announcement_log": {"grouping_key": "identical text + speaker stable ID, consecutive run only interim", "collapse": "xN right-aligned, non-consecutive same text separate rows interim", "read_scope": "displayed rows only interim, non-classic", "badge_counts": "underlying unread rows interim, non-classic", "source": "announcing speaker/source stable ID interim", "channel": "announcement log D_D interim", "range_occlusion": "fortress-wide announcement interim", "perceiver": "player/fortress interim", "delay": "on delivery interim", "failure_form": "badge claims heard when only category opened interim"},
	"reports": {"grouping_key": "none: flat rows, stable subject ID per row interim", "collapse": "never collapses, duplicate labels distinct interim", "read_scope": "displayed rows only interim, non-classic", "badge_counts": "underlying unread rows interim, non-classic", "source": "report subject stable ID interim", "channel": "UCR report interim", "range_occlusion": "participant perception interim", "perceiver": "fortress interim", "delay": "on report interim", "failure_form": "duplicate rows merged or unread shared by name interim"},
	"unique_communication": {"grouping_key": "speaker stable ID + unique class cited from 13.14 interim", "collapse": "never merged into a cleared group interim", "read_scope": "displayed row itself only interim, non-classic", "badge_counts": "one unread unique act interim, non-classic", "source": "unique speaker stable ID interim", "channel": "cited 13.14 surface interim", "range_occlusion": "cited 13.14 row interim", "perceiver": "player/fortress interim", "delay": "on delivery interim", "failure_form": "fresh demand hides in cleared badge interim"},
}
static func row(surface: String) -> Dictionary:
	if not TABLE.has(surface):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var r: Dictionary = TABLE[surface].duplicate()
	r["ok"] = true
	r["surface"] = surface
	r["label"] = LABEL
	r["verify"] = VERIFY
	return r
## Collapse announcement rows interim: consecutive rows with identical
## text AND identical speaker stable ID merge into one xN row; the same
## text after any different row starts a new row (capture 16 form), and
## distinct speakers never merge even under identical text, so speaker
## identity is never lost to a text-only key. Rows:
## {id, text, speaker_id, read, entitled, evicted, tombstoned, unique}.
## Unique-communication rows (13.14) never merge.
static func collapse_announcements(rows: Array) -> Dictionary:
	var groups: Array = []
	for r in rows:
		if String(r.get("speaker_id", "")) == "":
			return {"ok": false, "label": LABEL, "verify": VERIFY}
		var mergeable := not bool(r.get("unique", false))
		if mergeable and not groups.is_empty():
			var last: Dictionary = groups[groups.size() - 1]
			if not bool(last["unique"]) and String(last["text"]) == String(r["text"]) and String(last["speaker_id"]) == String(r["speaker_id"]):
				last["member_ids"].append(int(r["id"]))
				last["count"] = int(last["count"]) + 1
				continue
		groups.append({"text": String(r["text"]), "speaker_id": String(r["speaker_id"]), "unique": bool(r.get("unique", false)), "member_ids": [int(r["id"])], "count": 1, "form": "xN interim" if mergeable else "unique row interim"})
	for g in groups:
		g["display"] = String(g["text"]) + (" x%d" % int(g["count"]) if int(g["count"]) > 1 else "")
	return {"ok": true, "groups": groups, "label": LABEL, "verify": VERIFY}
## Reports never collapse interim: duplicate labels stay distinct rows
## keyed by stable subject ID, never by name string.
static func report_rows(rows: Array) -> Dictionary:
	var out: Array = []
	for r in rows:
		if String(r.get("subject_id", "")) == "":
			return {"ok": false, "label": LABEL, "verify": VERIFY}
		out.append({"id": int(r["id"]), "subject_id": String(r["subject_id"]), "label_text": String(r.get("text", "")), "collapsed": false})
	return {"ok": true, "rows": out, "label": LABEL, "verify": VERIFY}
## Read-marking scope interim, non-classic: opening a group/surface marks
## read only rows actually displayed to the player. Rows scrolled past
## without display, rows below the fold and rows arriving while the
## group is open stay unread until displayed; read-marking never claims
## the player saw a message no surface displayed.
static func mark_read(rows: Array, displayed_ids: Array) -> Dictionary:
	var out: Array = []
	for r in rows:
		var c: Dictionary = r.duplicate()
		if displayed_ids.has(int(r["id"])):
			c["read"] = true
		out.append(c)
	return {"ok": true, "rows": out, "label": LABEL, "verify": VERIFY}
## Badge interim, non-classic: counts underlying unread rows the player
## is entitled to know exist (13.11 cited), so a merged xN row counts
## its unread members, evicted/tombstoned rows (13.14 cited) neither
## inflate nor silently deflate it, and hidden rows never move it.
## A new speaker or unique row joining a read group re-lights the badge
## as its own group; it never hides inside a cleared badge, and the
## count encodes no hidden speaker identity.
static func badge(rows: Array) -> Dictionary:
	var unread := 0
	var speakers := {}
	var unique_unread := 0
	for r in rows:
		if bool(r.get("read", false)) or not bool(r.get("entitled", true)):
			continue
		if bool(r.get("evicted", false)) or bool(r.get("tombstoned", false)):
			continue
		unread += 1
		speakers[String(r.get("speaker_id", r.get("subject_id", "")))] = true
		if bool(r.get("unique", false)):
			unique_unread += 1
	return {"ok": true, "unread_rows": unread, "unread_speakers": speakers.size(), "unread_unique": unique_unread, "lit": unread > 0, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	return {"surfaces": TABLE.size(), "genuine_pins": 9, "unevidenced": 6, "label": LABEL, "verify": VERIFY}
