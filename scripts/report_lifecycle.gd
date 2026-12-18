class_name ReportLifecycle
extends RefCounted
## Prompt 13.7 sole owner: VRF-13.4-report-lifecycle successor.
## Owner transferred 13.4 -> 13.7; born-overdue deadline "before Prompt 13.1
## sends" struck; carried deadline before Prompt 14 sends; if still open,
## successor leg at Prompt 28.9 gate (named here, not invented later).
## No sub-row discharged: no quoted 0.47.05 evidence; wiki leads never pin.
## Interim default verbatim (13.4 shipped wording), unpinned, greppable:
const VERIFY_ID := "VRF-13.4-report-lifecycle"
const INTERIM_DEFAULT := "reports persist with their recipient identity, degrade only in the live list, never in history, and stay mode-scoped"
const OWNER := "13.7"
const ORIGIN := "13.4"
const DEADLINE := "before Prompt 14 sends"
const SUCCESSOR := "Prompt 28.9 gate"
## Four sub-rows, each VERIFY (none pinned by quoted evidence).
const SUBROWS: Array[Dictionary] = [
 {"id":"a","scope":"recipient death/retirement/emigration","status":"VERIFY","ruling_interim":"kept in all three cases; never transferred, closed or purged; recipient identity retained as id + name snapshot so no orphaned pointer to a deleted creature","stored_form":"report record with recipient_id + recipient_name_snapshot","commit_point":"recipient-removal tick-end","exactly_once":"removal applied once per report id; re-apply is a no-op"},
 {"id":"b","scope":"fortress reports in Legends after retire/abandon","status":"VERIFY","ruling_interim":"invisible in Legends (mode-scoped); historical record separate and untouched","stored_form":"mode-scoped report list in save; history record separate","commit_point":"retire/abandon boundary tick","exactly_once":"boundary applied once; relaunch does not resurrect into Legends"},
 {"id":"c","scope":"degradation vs history permanence","status":"VERIFY","ruling_interim":"degradation touches live list only, never the historical record","stored_form":"live detail + immutable history entry","commit_point":"degradation evaluation tick-end","exactly_once":"history entry written once, never rewritten by degradation"},
 {"id":"d","scope":"cross-mode saves both directions","status":"VERIFY","ruling_interim":"stored in save, shown only in owning mode, hidden in the other mode, never discharged or duplicated; fortress->adventure and adventure->fortress alike","stored_form":"mode field on report record","commit_point":"mode-transition boundary tick","exactly_once":"transition applied once per report id; no duplication across quit/relaunch"},
]
## Zoom legs (interim, ride VRF-13.4-report-lifecycle): moved unit -> event
## tile, not current tile (no follow-current row printed); unit off-embark ->
## no-op, camera unmoved; event tile unrevealed -> still targets tile
## coordinates, camera reveals nothing. Location frame cited 12.19.
static func zoom(report: Dictionary, unit_current: Dictionary, embark: Dictionary) -> Dictionary:
 var ev: Dictionary = report.get("event_tile", {})
 if ev.is_empty(): return {"action":"noop","reason":"no event tile"}
 if not unit_current.is_empty() and not bool(unit_current.get("on_embark", true)):
  return {"action":"noop","reason":"unit off-embark, camera unmoved"}
 # moved unit (incl. z change): event tile wins over current tile
 return {"action":"move","tile":ev.duplicate(),"reveals":false,"unrevealed_ok":true}
## Volume leg: interim minting bound = none (explicit), consequence = 13.8
## retention cap 220/scope evicts oldest-first, deciding survivors; re-discharge
## trigger = first consumer send (Prompt 14) or staged flood fixture, whichever
## first. Classic generation granularity unverified, un-baked.
const VOLUME := {"minting_bound":"none interim","consequence":"13.8 cap 220 per scope evicts oldest-first","trigger":"Prompt 14 send or staged flood fixture, whichever first","verify_id":VERIFY_ID}
## Deadline semantics ruling (process ruling, no classic VERIFY row; all other
## entries cite this, none restates): deadline = send-gate of named prompt;
## overdue at gate -> consumer sends PARTIAL naming row, never silently final,
## never silently re-dated; re-dating only by successor citing row; queue-jump/
## implementation/split moves gate with it, never discharges row. Worked
## example: VRF-13.4-report-lifecycle, born overdue before 13.1, carried by
## 13.7 to before 14, then 28.9 gate.
static func gate_status(row_open: bool, row_id: String, consumer: String, consumer_moved: bool) -> Dictionary:
 if not row_open: return {"send":"final","gate":consumer}
 return {"send":"PARTIAL","names":row_id,"gate":consumer,"gate_moved_with_consumer":consumer_moved,"silently_redated":false}
## Exactly-once transition: dedupe by report id, apply once per (id,transition).
static func apply_transition(reports: Array, transition: String, applied: Dictionary) -> Array:
 var seen := {}; var out: Array = []
 for r in reports:
  var id := int(r.get("id", -1))
  if seen.has(id): continue
  seen[id] = true
  var key := "%d:%s" % [id, transition]
  var c: Dictionary = r.duplicate(true)
  if not applied.has(key):
   applied[key] = true
   c["lifecycle_transition"] = transition
   c["transition_count"] = int(c.get("transition_count", 0)) + 1
  out.append(c)
 return out
static func visible_in_mode(report: Dictionary, mode: String) -> bool:
 return str(report.get("mode","fortress")) == mode
