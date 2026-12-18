class_name ModeBoundary
extends RefCounted
## Prompt 12.19 sole owner: announcement log / combat reports / pending
## BOX-pause queue at mode boundaries. All interim project-chosen/non-classic.
## Retention cited never restated: VRF-12.18-retention-cap,
## VRF-12.18-bottom-line-count, VRF-12.18-expiry-duplicate, five
## VRF-13.5-retention rows (13.8). Queue depth cited 11.6 (cap in BoxModal).
## Hash exclusion cited 12.18: retained log content/count excluded from
## world hash; trimming cannot move any hash.
const VRF_IDS: Array[String] = ["VRF-12.19-log-boundary","VRF-12.19-report-boundary","VRF-12.19-pending-box-exactly-once","VRF-12.19-cross-mode-visibility","VRF-12.19-pending-queue-bound","VRF-12.19-cross-mode-ageing","VRF-12.19-stored-form","VRF-12.19-location-frame"]
# Nine rows, none merged: [transition, log, reports, pending, location_rule]
const TABLE: Array = [
 ["save/load","preserve exact","preserve exact","preserve exact, fire once on load","same embark: valid as-is"],
 ["retire","clear 0","clear 0","discard 0","invalidated to none"],
 ["abandon","clear 0","clear 0","discard 0","invalidated to none"],
 ["fortress death","clear 0","clear 0","discard 0","invalidated to none"],
 ["reclaim","start 0","start 0","start 0","different embark: invalidated, recentre no-op"],
 ["unretire","start 0","start 0","start 0","same embark: valid as-is"],
 ["new fortress","start 0","start 0","start 0","different site: invalidated, recentre no-op"],
 ["adventure visit","show none, own log","show none","never presented","same site: invalidate (interim choice), recentre no-op"],
 ["legends","show none, history only","show none","never presented","none"],
]
const FRAMES: Array[String] = ["fortress-embark","world-region","none"]
static func stored_form(entry: Dictionary) -> Dictionary:
	# One form per surface, same log/legends/export: rendered string +
	# sequence ID + zoom target ID + frame-tagged location. Rename cannot
	# rewrite history text. Reject bare untagged coordinates.
	var loc: Dictionary = entry.get("location", {"frame":"none","site_id":-1,"coords":[]})
	if not FRAMES.has(str(loc.get("frame",""))): return {"ok":false,"reason":"location lacking frame tag"}
	return {"ok":true,"text":str(entry.get("text","")),"seq":int(entry.get("seq",0)),"zoom_target_id":int(entry.get("zoom_target_id",-1)),"location":loc}
static func apply_transition(state: Dictionary, transition: String) -> Dictionary:
	# state: {log:[],reports:[],pending:[],flags:{},unread:int}
	var row: Array = []
	for r in TABLE: if r[0] == transition: row = r
	if row.is_empty(): return {"ok":false,"reason":"unknown transition"}
	var out := state.duplicate(true)
	if transition == "save/load":
		return {"ok":true,"state":out,"presented":0}
	# All other rows: total observable clearing at transition itself.
	out["log"] = []; out["reports"] = []; out["pending"] = []
	out["flags"] = {}; out["unread"] = 0
	return {"ok":true,"state":out,"presented":0}
static func serialise_pending(pending: Array) -> Dictionary:
	# Bound tuple citing 11.6: depth <= BoxModal.QUEUE_CAP, size stated.
	var BM = load("res://scripts/box_modal.gd")
	if pending.size() > BM.QUEUE_CAP:
		return {"ok":false,"reason":"over-cap pending queue, fail-closed per 20.14","depth":pending.size(),"cap":BM.QUEUE_CAP}
	var bytes := JSON.stringify(pending).length()
	return {"ok":true,"depth":pending.size(),"cap":BM.QUEUE_CAP,"serialised_bytes":bytes,"entries":pending.duplicate(true)}
static func load_pending(saved: Dictionary) -> Dictionary:
	var BM = load("res://scripts/box_modal.gd")
	var entries: Array = saved.get("entries", [])
	if entries.size() > BM.QUEUE_CAP or int(saved.get("depth", entries.size())) > BM.QUEUE_CAP:
		return {"ok":false,"reason":"over-cap load rejected, never silent"}
	return {"ok":true,"pending":entries.duplicate(true)}
class LoadSession:
	# Exactly once: present in order before 0 ticks advance, count -1 per
	# dismissal to 0, never refire on reload/second load (consumed IDs).
	var pending: Array = []
	var consumed: Dictionary = {}
	var ticks_advanced := 0
	func _init(p: Array, already: Dictionary = {}) -> void:
		pending = p.duplicate(true); consumed = already.duplicate()
	func present_next() -> Dictionary:
		while not pending.is_empty() and consumed.has(int(pending[0].get("seq",-1))):
			pending.pop_front()
		if pending.is_empty(): return {}
		return pending[0]
	func dismiss() -> int:
		var cur := present_next()
		if cur.is_empty(): return 0
		consumed[int(cur.get("seq",-1))] = true
		pending.pop_front()
		return pending.size()
static func age_entries(entries: Array, owning_ticks: int, cross_mode_ticks: int, horizon: int) -> Array:
	# Clock ruling: age in owning-mode ticks only; cross-mode sojourn
	# freezes ageing (counts/converts rejected). Ageing resumes first
	# owning tick after return; trim after that tick, no catch-up burst.
	var kept: Array = []
	for e in entries:
		if owning_ticks - int(e.get("tick",0)) <= horizon: kept.append(e)
	return kept
static func visible_to(entry_fortress: String, viewer_fortress: String, viewer_mode: String) -> bool:
	return viewer_mode == "fortress" and entry_fortress == viewer_fortress and entry_fortress != ""
