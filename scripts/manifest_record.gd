class_name ManifestRecord
extends RefCounted
## Prompt 13.6 sole owner: 30-prompt manifest discharge record. Project process,
## labelled as such; no classic claim except VRF-13.6-batch-timing interim.
## Reconciled late landing: 13.5 already implemented, reject-if-after-13.5
## recorded historical; order per intro queue (after 10.4, before 13.8/13.7/
## 12.18/12.19, batch, then 14). Changes no rendering/input/menu behaviour.
const BATCH := ["2.2","2.1","3.1","4.4","4.5","4.6","4.7","4.10","4.8","4.9","5.2","5.3","5.4","5.5","6.9","6.10","6.11","7.4","7.5","7.2","7.3","8.3","8.4","8.5","8.6","9.1","9.2","10.2","10.3","11.3"]
const EDGES := {"2.4":["6.10","12.21","12.23","14","15","7.7","9.4"],"6.14":["every staged Check"],"6.12":["8.7","8.8","11.5","11.6","12.20","13.9","10.4","10.5"],"6.13":["8.7","8.8","11.5","11.6","12.20","13.9","10.4","10.5"],"3.2":["42.13","60.101"]}
const ADMISSION := {"qualifying":["spatial prerequisite","glyph/colour/menu/mouse/title/Tab table consumed before 14","urgent correction"],"cap":30,"demotion":"lowest consumer-count first, then latest added","count_reconciliation":"30 in manifest; intro 32-prompt wording counted batch+13.6+14 gate, stated not smoothed"}
const CAPTURE := "every batch Check states paused/running, tick at capture, speed; frame comparisons assert elapsed ticks, zero unless motion; movie timing interim tuple [VRF-13.6-batch-timing], never wall-clock"
const REGISTER_BUDGET := {"budget_rows":31,"collision_order":"blocking (consumer before 14) first by consumer order, then PARTIAL by prompt order","blocking":"owner unimplemented with consumer sending","partial":"no consumer yet"}
const QUEUE_TRUTH := {"source":"intro queue sole order authority; check-offs sole implemented truth; manifest cites both","reconcile":"diff manifest vs intro vs check-offs both directions at each send; drift flagged, never silent","duplicate":"detected: check-off already present/commit exists -> do not resend, record duplicate, PARTIAL-carry dependents","skip":"detected: later check-off present, earlier absent -> late-insert in queue position, dependents PARTIAL until re-run","failure":"fix-it version recorded as the implemented version; failed attempt noted, one check-off"}
static func rows() -> Array:
	var out=[]
	for p in BATCH:
		out.append({"prompt":p,"id":"VRF-13.6-manifest-"+p,"owner":p,"deadline":"before Prompt 14 sends, or before first named consumer if earlier","interim":"consumer cites tables unpinned behind VRF ID, reports PARTIAL naming open ID, never pass/silent","discharge":"owner implemented + Check re-run passed + quoted 0.47.05 evidence recorded against ID","rng":("42.11 deferred leg" if p in ["3.1","6.9","6.10"] else "none/non-simulation declared"),"time":("interim tuple cited [VRF-13.6-batch-timing]" if p in ["4.6","5.3","7.3","10.2"] else "none declared")})
	return out
static func validate(order:Array, admissions:Array=[]) -> Array:
	var errs=[]
	if order != BATCH: errs.append("order/count drift vs manifest 30")
	for owner in EDGES:
		for consumer in EDGES[owner]:
			if order.has(owner) and order.has(consumer) and order.find(consumer) < order.find(owner):
				errs.append("edge %s -> %s consumer before owner" % [owner,consumer])
	for a in admissions:
		if not ADMISSION.qualifying.has(a.get("class","")): errs.append("non-qualifying admission "+str(a.get("prompt","")))
		if int(a.get("batch_size",30)) > ADMISSION.cap: errs.append("over-cap admission "+str(a.get("prompt","")))
	for r in rows():
		if r.rng=="" : errs.append("undeclared RNG "+r.prompt)
		if r.time=="" : errs.append("undeclared clock "+r.prompt)
	return errs
static func recovery(case_name:String) -> String: return QUEUE_TRUTH.get(case_name,"unknown: flag drift, PARTIAL-carry")
