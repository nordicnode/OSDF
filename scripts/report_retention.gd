class_name ReportRetention
extends RefCounted
## Prompt 13.8 sole owner: five retention constants, typed rows, numeric interims.
## All values candidate/project-chosen/non-classic interim, unpinned, behind VRF IDs.
## Eviction total order/tick-end trim cited Prompt 13.9, never restated rival.
## Retained log excluded from world hash cited Prompt 12.18. Flood leg owned 13.10 PARTIAL.
const ROWS: Array[Dictionary] = [
 {"key":"entries_per_page","value":20,"unit":"entries/page","boundary":"page holds at most 20 entries","verify_id":"VRF-13.5-retention-entries-per-page","owner":"13.8","origin":"13.5","deadline":"before manifest batch and before Prompt 14","scope_key":"(mode, site, embark); z not in key"},
 {"key":"page_count","value":11,"unit":"pages","boundary":"at most 11 pages","verify_id":"VRF-13.5-retention-page-count","owner":"13.8","origin":"13.5","deadline":"before manifest batch and before Prompt 14","scope_key":"(mode, site, embark); z not in key"},
 {"key":"list_cap","value":220,"unit":"entries","boundary":"entry 221 evicts oldest; protected count 0","verify_id":"VRF-13.5-retention-list-cap","owner":"13.8","origin":"13.5","deadline":"before manifest batch and before Prompt 14","scope_key":"(mode, site, embark); z not in key; adventure=visited site; legends exempt own row"},
 {"key":"detail_horizon_ticks","value":403200,"unit":"fortress ticks","boundary":"detail available age<=403200 inclusive, unavailable 403201, entry stays listed","epoch":"report last line tick","verify_id":"VRF-13.5-retention-detail-horizon","owner":"13.8","origin":"13.5","deadline":"before manifest batch and before Prompt 14","scope_key":"(mode, site, embark); z not in key"},
 {"key":"active_report_inactivity_window","value":100,"unit":"fortress ticks","boundary":"gap exactly 100 still active, closes at 101; hunting/sparring same interim","verify_id":"VRF-13.5-retention-inactivity-window","owner":"13.8","origin":"13.5","deadline":"before manifest batch and before Prompt 14","scope_key":"(mode, site, embark); z not in key"},
]
## Overflow tuple interim project-chosen: protected never silently evicted; cap may be
## exceeded only by protected excess and that excess is recorded; shrink trims at next
## tick-end evaluation oldest-first within scope; per-scope caps only, no global cap;
## minimum cap 1 (cap 0 treated as 1).
const OVERFLOW := {"protected":"never evicted; excess recorded","shrink_trim":"next tick-end, oldest-first within scope","precedence":"per-scope only, no global","minimum_cap":1,"verify_id":"VRF-13.8-retention-overflow"}
## Age tuple interim: clock fortress tick, evaluation tick-end (14.1 phase cited),
## age exactly N expires for age legs (detail horizon boundary above governs detail),
## catch-up coalesces all-at-once first evaluation after jump; order age expiry then count cap.
const AGE := {"clock":"fortress tick","phase":"tick-end","inclusive":"age==N expires (age legs)","catch_up":"coalesce all-at-once","order":"age expiry then count cap","verify_id":"VRF-13.8-retention-age"}
const SCOPE_VERIFY_ID := "VRF-13.8-retention-scope"
static func scope_key(r: Dictionary) -> String:
 var mode := str(r.get("mode","fortress"))
 if mode == "legends": return "legends:exempt"
 return "%s|%s|%s" % [mode, str(r.get("site_id", r.get("site",""))), str(r.get("embark_id", r.get("embark","")))]
static func trim(reports: Array, cap: int = 220) -> Array:
 cap = maxi(cap, 1)
 var out: Array = reports.duplicate()
 while true:
  var counts := {}
  for r in out:
   var k := scope_key(r)
   if k != "legends:exempt": counts[k] = int(counts.get(k,0))+1
  var over := ""
  for k in counts: if int(counts[k]) > cap: over = k; break
  if over == "": break
  # oldest unprotected in scope by (tick, seq id) cited 13.9
  var best := -1
  for i in out.size():
   var r: Dictionary = out[i]
   if scope_key(r) != over or bool(r.get("protected", false)): continue
   if best < 0: best = i; continue
   var b: Dictionary = out[best]
   var rt := int(r.get("last_appended_tick", r.get("tick",0))); var bt := int(b.get("last_appended_tick", b.get("tick",0)))
   if rt < bt or (rt == bt and int(r.get("id",0)) < int(b.get("id",0))): best = i
  if best < 0: break # all protected: cap exceeded by protected excess, recorded by caller
  out.remove_at(best)
 return out
static func detail_available(age: int) -> bool: return age <= 403200
static func report_active(gap: int) -> bool: return gap <= 100
