class_name CancellationReasons
extends RefCounted
## Prompt 12.23 sole owner: 25 cancellation reason strings. Rows with attested=true are exact genuine 0.47.05 binary strings
## (checked 2026-12-19); remaining rows candidate interim, project-chosen, non-classic,
## each behind VRF-12.23-<slug>. Tune-to-feel licence dead: unlisted wording rejects.
## Job names cited from 18.4 (deferred leg, PARTIAL); name/profession from 8.9.
const ROWS: Array[Dictionary] = [
 {"n":1,"id":"NO_PATH","text":"Could not find path","attested":true,"tier":1,"trigger":"no-route","predicate":"no ADMT-move path even ignoring forbidden flags; adjacency=ADMT-work goal set; recheck=tick job re-evaluated"},
 {"n":2,"id":"DROPOFF_INACCESSIBLE","text":"Drop-off inaccessible","attested":true,"tier":1,"trigger":"no-route","predicate":"item reachable, no ADMT-move path to dropoff respecting forbidden; adjacency=ADMT-work"},
 {"n":3,"id":"DANGEROUS_TERRAIN","text":"Dangerous terrain","attested":true,"tier":1,"trigger":"hazard","predicate":"path/site tile hazard class; ADMT metric distance threshold 0 (on path)"},
 {"n":4,"id":"FORBIDDEN_AREA","text":"Forbidden area","attested":true,"tier":1,"trigger":"forbidden","predicate":"ADMT-move path ignoring forbidden flags, none respecting them; adjacency=ADMT-work"},
 {"n":5,"id":"INTERRUPTED_BY_CREATURE","text":"Interrupted","attested":true,"tier":1,"trigger":"interruption","predicate":"named: Interrupted by <creature> (8.9 announcement form); unnamed bare"},
 {"n":6,"id":"TOO_INJURED","text":"Too injured","attested":true,"tier":1,"trigger":"injury","predicate":"worker injury predicate"},
 {"n":7,"id":"ITEM_BLOCKING_SITE","text":"Item blocking site","attested":true,"tier":1,"trigger":"blocking","predicate":"exact goal tile occupied by item; adjacency=ADMT-work"},
 {"n":8,"id":"CREATURE_OCCUPYING_SITE","text":"Creature occupying site","attested":true,"tier":1,"trigger":"blocking","predicate":"exact goal tile occupied by creature; adjacency=ADMT-work"},
 {"n":9,"id":"INAPPROPRIATE_DIG_SQUARE","text":"Inappropriate dig square","attested":true,"tier":1,"trigger":"designation","predicate":"dig goal tile invalid for dig type"},
 {"n":10,"id":"FORBIDDEN_ITEM","text":"Forbidden item","attested":false,"tier":2,"trigger":"forbidden","predicate":"required item exists, forbidden flag set (area vs item distinct from row 4)"},
 {"n":11,"id":"NEEDS_SPECIFIC_ITEM","text":"Needs <item>","attested":false,"tier":2,"trigger":"missing-item","predicate":"first missing input in job checking order; reachable unforbidden instance suppresses"},
 {"n":12,"id":"SITE_SUBMERGED","text":"Building site submerged","attested":true,"tier":2,"trigger":"hazard","predicate":"goal tile submerged; adjacency=ADMT-work"},
 {"n":13,"id":"DANGEROUS_CREATURE","text":"Handling dangerous creature","attested":true,"tier":2,"trigger":"hazard","predicate":"job target creature dangerous class"},
 {"n":14,"id":"HUNTING_VERMIN","text":"Hunting vermin for food","attested":true,"tier":2,"trigger":"interruption","predicate":"starvation vermin-hunt predicate"},
 {"n":15,"id":"ITEM_LOST","text":"Job item lost or destroyed","attested":true,"tier":2,"trigger":"item-gone","predicate":"target entity ID vanished; pinned reason, never retarget by coordinate"},
 {"n":16,"id":"ITEM_DESTROYED","text":"Job item lost or destroyed","attested":true,"tier":2,"trigger":"item-gone","predicate":"target destroyed event recorded"},
 {"n":17,"id":"ITEM_MISPLACED","text":"Job item misplaced","attested":true,"tier":2,"trigger":"item-gone","predicate":"goal tile changed since job creation; rechecked before either path test"},
 {"n":18,"id":"CANNOT_REACH_SITE","text":"Cannot reach site","attested":true,"tier":2,"trigger":"no-route","predicate":"site adjacency goal set unreachable though route to area exists; ADMT-work"},
 {"n":19,"id":"ITEM_INACCESSIBLE","text":"Item inaccessible","attested":true,"tier":2,"trigger":"no-route","predicate":"unforbidden item exists, no ADMT-move path respecting forbidden to it"},
 {"n":20,"id":"EQUIPMENT_MISMATCH","text":"Equipment mismatch","attested":true,"tier":2,"trigger":"equipment","predicate":"required tool/equipment absent or wrong"},
 {"n":21,"id":"INAPPROPRIATE_BUILDING","text":"Inappropriate building","attested":true,"tier":2,"trigger":"designation","predicate":"target building missing/wrong/deconstructed"},
 {"n":22,"id":"IN_CUSTODY","text":"In Custody","attested":true,"tier":3,"trigger":"interruption","predicate":"worker custody predicate"},
 {"n":23,"id":"SEEKING_INFANT","text":"Seeking Infant","attested":true,"tier":3,"trigger":"interruption","predicate":"parent retrieving uncarried infant; infant never named, capital S and I, genuine binary string"},
 {"n":24,"id":"NEEDS_IMPROVABLE_ITEM","text":"Needs improvable item","attested":false,"tier":3,"trigger":"missing-item","predicate":"verbatim, never substituted"},
 {"n":25,"id":"NEEDS_NON_ECONOMIC_ITEM","text":"Needs non-economic rock","attested":false,"tier":3,"trigger":"missing-item","predicate":"verbatim, never substituted"},
]
const NEEDS_X: Array[String] = ["Need empty bucket","Need empty bag","Needs barrel","Needs fuel","Needs empty food storage item","Needs unrotten cookable solid item","Needs rough gems","Needs sharpenable item"]
## Precedence ruling (VRF-12.23-reason-precedence): binding-constraint-first
## candidate interim; checking order below IS the precedence, printed.
const CHECKING_ORDER: Array[String] = ["IN_CUSTODY","SEEKING_INFANT","TOO_INJURED","INTERRUPTED_BY_CREATURE","HUNTING_VERMIN","DANGEROUS_CREATURE","ITEM_DESTROYED","ITEM_LOST","ITEM_MISPLACED","FORBIDDEN_ITEM","NEEDS_SPECIFIC_ITEM","NEEDS_IMPROVABLE_ITEM","NEEDS_NON_ECONOMIC_ITEM","EQUIPMENT_MISMATCH","INAPPROPRIATE_DIG_SQUARE","INAPPROPRIATE_BUILDING","ITEM_BLOCKING_SITE","CREATURE_OCCUPYING_SITE","SITE_SUBMERGED","DANGEROUS_TERRAIN","FORBIDDEN_AREA","NO_PATH","CANNOT_REACH_SITE","ITEM_INACCESSIBLE","DROPOFF_INACCESSIBLE"]
## Recheck cadence (VRF-12.23-cancellation-recheck-cadence, citing 12.30 backoff,
## 14.8 input quantisation, 14.3 same-tick visibility): period 15 ticks all
## classes, phase = job_id mod 15; quantised player input lands BEFORE that
## tick recheck; reason timestamp = recheck tick.
const RECHECK_PERIOD := 15
const BACKOFF_TICKS := 15 # cited 12.30, no private spam cap (12.18 retention cited)
static func row_by_id(id: String) -> Dictionary:
 for r in ROWS:
  if r["id"] == id: return r
 return {}
static func format_reason(id: String, ctx: Dictionary = {}) -> String:
 var r := row_by_id(id)
 if r.is_empty(): return "" # unlisted wording is a Reject, never invented
 match id:
  "INTERRUPTED_BY_CREATURE":
   var c := str(ctx.get("creature","")).strip_edges()
   return "Interrupted by " + c if not c.is_empty() else "Interrupted"
  "NEEDS_SPECIFIC_ITEM":
   var i := str(ctx.get("item","")).strip_edges().to_lower()
   return "Needs " + i if not i.is_empty() else "Needs <item>"
  _: return str(r["text"])
static func format_line(name_: String, profession: String, job: String, id: String, ctx: Dictionary = {}) -> String:
 return "%s, %s cancels %s: %s." % [name_, profession, job, format_reason(id, ctx)]
static func evaluate(state: Dictionary) -> String:
 # state: set of true predicate keys = reason ids, plus spatial keys
 var s := state.duplicate()
 if bool(s.get("target_vanished", false)): s["ITEM_LOST"] = true
 if bool(s.get("target_moved", false)): s["ITEM_MISPLACED"] = true # before path tests
 if bool(s.get("path_ignoring_forbidden", true)) and not bool(s.get("path_respecting_forbidden", true)):
  s["FORBIDDEN_AREA"] = true
 if not bool(s.get("path_ignoring_forbidden", true)): s["NO_PATH"] = true
 for id in CHECKING_ORDER:
  if bool(s.get(id, false)): return id
 return ""
static func next_recheck(job_id: int, tick: int) -> int:
 var phase := job_id % RECHECK_PERIOD
 var t := tick
 while t % RECHECK_PERIOD != phase: t += 1
 return t
static func reissue_allowed(last_tick: int, tick: int) -> bool:
 return tick - last_tick >= BACKOFF_TICKS
## Minting rule (VRF-12.23-cancellation-minting): identical tick+subject+reason
## lines aggregate with count at source; distinct lines never aggregate, so
## distinct announcements survive into 12.18 retention.
static func mint(lines: Array) -> Array:
 var out: Array = []; var seen := {}
 for l in lines:
  var k := "%d|%s|%s" % [int(l["tick"]), str(l["subject"]), str(l["reason"])]
  if seen.has(k): out[seen[k]]["count"] += 1
  else:
   var e: Dictionary = l.duplicate(); e["count"] = 1
   seen[k] = out.size(); out.append(e)
 return out
## Identity (VRF-12.23-cancellation-identity, citing 20.14): reason stored once
## at cancellation, never recomputed on load; load recheck = CHECKING_ORDER.
static func store_job(job: Dictionary) -> Dictionary:
 return {"target_id": int(job.get("target_id",0)), "frame": job.get("frame",[]),
  "coord": job.get("coord",[]), "reason": str(job.get("reason",""))}
static func load_job(stored: Dictionary, live_target_ids: Array) -> Dictionary:
 var j := stored.duplicate()
 if not live_target_ids.has(int(j["target_id"])):
  j["reason"] = "ITEM_LOST"; j["retargeted"] = false
 return j
## Suspension (VRF-12.23-suspension-notice): exactly once per suspension,
## resume silent, never-started silent.
static func suspension_notice(building: String, started: bool, already_announced: bool) -> String:
 if not started or already_announced: return ""
 return "Construction suspended: %s." % building
