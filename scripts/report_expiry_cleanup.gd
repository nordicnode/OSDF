class_name ReportExpiryCleanup
extends RefCounted
## Prompt 13.16 sole owner: report/announcement expiry cleanup --
## references, unread counts, selection and dangling zoom. Cites 13.10
## flood survival, 13.14 protected speech acts, 13.15 unread/badge
## (non-classic), 15.10 selection invalidation and 20.21 tombstones;
## none restated. No live consumers rewired, no screen changed.
## Genuine evidence first: announcements.txt 339 tokens, header :1-7
## flags BOX/P/R/A_D/D_D/UCR/UCR_A govern display, pause, recenter and
## combat-report association only; interface.txt :1097 D_ANNOUNCE,
## :1099 D_REPORTS, :2118/:2120 ANNOUNCE_ZOOM z/x. Capture 16: flat
## paged announcement log, 15 pages retained, x395 repeats, selection
## arrow. Capture 17: flat reports, Enter: View report, selection
## arrow. Zero expir/evict/unread/bookmark/tombstone/retention tokens
## in genuine announcements/interface/d_init text: no expiry cause,
## unread aggregation, bookmark or protected-from-expiry class is
## evidenced in 0.47.05, and no row has been seen disappearing.
## Interim rows candidate/project-chosen/non-classic, PARTIAL naming
## VERIFY-32.4-report-expiry, VERIFY-113-01-F18-13-16-expiry-cleanup.
## Every expiry cause below is an unpinned hypothesis, never a classic
## census; absence prints as absence.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-113-01-F18-13-16-expiry-cleanup"
const SPEC_VERIFY := "VERIFY-32.4-report-expiry"
const GENUINE := {"token_count_339": true, "flags_display_pause_recenter_ucr_only": true, "announce_reports_binds": true, "announce_zoom_binds": true, "capture16_pages_retained_xn": true, "capture17_flat_enter_view": true, "selection_arrow_evidenced": true, "expiry_cause_evidenced": false, "unread_aggregation_evidenced": false, "bookmark_evidenced": false, "protected_class_evidenced": false, "row_disappearance_evidenced": false, "dead_subject_form_evidenced": false, "slot_reuse_evidenced": false}
## Full tuple per expiry-cause row: source, channel, range/occlusion,
## perceiver/audience, delay, failure form, plus terminal fate, expiry
## order, selection fate, zoom fate and unread adjustment. Unread
## adjustment is a labelled non-classic addition (13.15 cited).
const TABLE := {
	"flood_eviction": {"fate": "dropped entirely, unique rows tombstone cited 13.14 interim", "order": "unread decrement, selection cleanup, reference release, row removal interim", "selection": "retarget to next surviving neighbour, else previous, else none interim", "zoom": "zoom target cleared, never lands on expired row interim", "unread": "decrement once if unread, non-classic interim", "source": "retention flood cited 13.10 interim", "channel": "report/announcement list interim", "range_occlusion": "fortress list interim", "perceiver": "player interim", "delay": "on eviction interim", "failure_form": "ghost unread or dangling zoom after eviction interim"},
	"age_expiry": {"fate": "dropped entirely, unique rows tombstone cited 13.14 interim", "order": "unread decrement, selection cleanup, reference release, row removal interim", "selection": "retarget to next surviving neighbour, else previous, else none interim", "zoom": "zoom target cleared interim", "unread": "decrement once if unread, non-classic interim", "source": "age limit hypothesis, unevidenced interim", "channel": "report/announcement list interim", "range_occlusion": "fortress list interim", "perceiver": "player interim", "delay": "on expiry interim", "failure_form": "age cause presented as classic interim"},
	"mode_boundary": {"fate": "retained as text only across mode/screen boundary interim", "order": "references degraded to text, selection cleared, counts recomputed interim", "selection": "cleared, no cross-mode selection interim", "zoom": "no zoom across boundary interim", "unread": "recomputed from survivors, non-classic interim", "source": "mode/screen transition interim", "channel": "report/announcement list interim", "range_occlusion": "fortress list interim", "perceiver": "player interim", "delay": "on transition interim", "failure_form": "live reference or zoom survives boundary interim"},
	"subject_deleted": {"fate": "report survives, reference degrades to text only interim", "order": "reference degraded, zoom refused, row retained interim", "selection": "selection stands on surviving row interim", "zoom": "zoom refused to deleted subject, never actionable interim", "unread": "unchanged, row still exists interim", "source": "referenced entity deletion interim", "channel": "surviving report row interim", "range_occlusion": "fortress list interim", "perceiver": "player interim", "delay": "on deletion interim", "failure_form": "zoom lands on deleted subject or entity kept alive by reference interim"},
}
## Reference cleanup per class interim: holding a report reference never
## keeps the target entity alive; on expiry the reference is dropped, on
## subject deletion it degrades to text only (tombstone form cited
## 20.21), and zoom to a deleted subject is always refused.
const REFERENCES := {
	"unit": {"on_expiry": "dropped, released by expiry owner interim", "on_subject_deleted": "text-only name, zoom refused interim", "keeps_alive": false},
	"item": {"on_expiry": "dropped, released by expiry owner interim", "on_subject_deleted": "text-only description, zoom refused interim", "keeps_alive": false},
	"place": {"on_expiry": "dropped, released by expiry owner interim", "on_subject_deleted": "text-only place name, zoom refused interim", "keeps_alive": false},
	"speaker": {"on_expiry": "dropped, released by expiry owner interim", "on_subject_deleted": "text-only speaker name, zoom refused interim", "keeps_alive": false},
}
## Hazard rulings interim, printed, never silently preserved or fixed:
## dead entities retained by reference = repaired (reference never
## keeps alive); zoom to deleted subject = repaired (refused); unread
## count surviving eviction = repaired (decremented once, non-classic).
const HAZARDS := {
	"dead_entity_retained_by_reference": "repaired interim",
	"zoom_lands_on_deleted_subject": "repaired interim",
	"unread_count_survives_eviction": "repaired interim, non-classic count",
	"expired_report_resurrected_by_later_event": "repaired interim",
	"reused_slot_inherits_state": "repaired interim",
}
static func row(cause: String) -> Dictionary:
	if not TABLE.has(cause):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var r: Dictionary = TABLE[cause].duplicate()
	r["ok"] = true
	r["cause"] = cause
	r["label"] = LABEL
	r["verify"] = VERIFY
	return r
## Expire rows interim in printed order: unread decrement (once, never
## negative, non-classic), selection cleanup, reference release, row
## removal. Unique rows leave a tombstone (13.14 cited); ordinary rows
## leave a counted trace only. Selection retargets to the next
## surviving neighbour, else the previous, else none; a zoom target on
## an expired row is cleared. Rows: {id, read, unique, refs:Array}.
static func expire(rows: Array, expire_ids: Array, selected_id: int, zoom_id: int) -> Dictionary:
	var survivors: Array = []
	var tombstones: Array = []
	var unread_before := 0
	var unread_after := 0
	var selected_index := -1
	for i in rows.size():
		var r: Dictionary = rows[i]
		if int(r["id"]) == selected_id:
			selected_index = i
		if not bool(r.get("read", false)):
			unread_before += 1
			if not expire_ids.has(int(r["id"])):
				unread_after += 1
		if expire_ids.has(int(r["id"])):
			if bool(r.get("unique", false)):
				tombstones.append({"id": int(r["id"]), "form": "tombstone cited 13.14/20.21 interim"})
		else:
			survivors.append(r.duplicate())
	var new_selected := selected_id
	if expire_ids.has(selected_id):
		new_selected = -1
		for j in range(selected_index + 1, rows.size()):
			if not expire_ids.has(int(rows[j]["id"])):
				new_selected = int(rows[j]["id"])
				break
		if new_selected == -1:
			for j in range(selected_index - 1, -1, -1):
				if not expire_ids.has(int(rows[j]["id"])):
					new_selected = int(rows[j]["id"])
					break
	var new_zoom := zoom_id
	if expire_ids.has(zoom_id):
		new_zoom = -1
	return {"ok": true, "survivors": survivors, "tombstones": tombstones, "unread_before": unread_before, "unread_after": maxi(unread_after, 0), "selected_id": new_selected, "zoom_id": new_zoom, "label": LABEL, "verify": VERIFY}
## Mirror case interim: referenced subject deleted first. The surviving
## report keeps its text, the reference degrades to text only, zoom is
## refused, and the reference never keeps the entity alive.
static func reference_fate(ref_class: String, subject_deleted: bool) -> Dictionary:
	if not REFERENCES.has(ref_class):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var r: Dictionary = REFERENCES[ref_class].duplicate()
	r["ok"] = true
	r["ref_class"] = ref_class
	r["zoom_allowed"] = not subject_deleted
	r["form"] = "text only interim" if subject_deleted else "live reference interim"
	r["label"] = LABEL
	r["verify"] = VERIFY
	return r
## Slot reuse interim: a reused report slot is a fresh row; it never
## inherits the previous row's references, unread state or selection,
## and an expired report is never resurrected by a later event about
## the same subject -- that event is a new row with a new ID.
static func reuse_slot(new_id: int, subject_id: String) -> Dictionary:
	if subject_id == "":
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	return {"ok": true, "id": new_id, "subject_id": subject_id, "refs": [], "read": false, "selected": false, "resurrected": false, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	return {"causes": TABLE.size(), "reference_classes": REFERENCES.size(), "hazards": HAZARDS.size(), "genuine_pins": 7, "unevidenced": 7, "label": LABEL, "verify": VERIFY}
