extends SceneTree
const ReportRetention = preload("res://scripts/report_retention.gd")
const ReportsSystem = preload("res://scripts/reports_system.gd")
func _init() -> void:
 var fails := 0
 var check := func(cond: bool, name: String) -> void:
  if not cond: fails += 1; print("FAIL ", name)
 check.call(ReportRetention.ROWS.size() == 5, "five rows")
 check.call(int(ReportRetention.ROWS[0].value) == 20 and int(ReportRetention.ROWS[1].value) == 11 and int(ReportRetention.ROWS[2].value) == 220 and int(ReportRetention.ROWS[3].value) == 403200 and int(ReportRetention.ROWS[4].value) == 100, "interims verbatim")
 check.call(ReportsSystem.SAFE_DEFAULT_VRF_13_1_LIST_CAP == 220 and ReportsSystem.SAFE_DEFAULT_VRF_13_2_INACTIVITY_WINDOW == 100, "consumers cite")
 var reps: Array = []
 for i in 221: reps.append({"id":i,"tick":i,"mode":"fortress","site_id":"A","embark_id":"E1","z":i%5})
 reps.append({"id":900,"tick":0,"mode":"fortress","site_id":"B","embark_id":"E2"})
 reps.append({"id":901,"tick":0,"mode":"adventure","site_id":"B","embark_id":""})
 reps.append({"id":902,"tick":0,"mode":"legends"})
 var out := ReportRetention.trim(reps)
 check.call(out.size() == 223, "221->220 plus other scopes survive")
 check.call(not out.any(func(r): return int(r.id) == 0), "oldest same-embark other-z evicted")
 check.call(out.any(func(r): return int(r.id) == 900) and out.any(func(r): return int(r.id) == 901), "no cross-scope eviction")
 var prot: Array = []
 for i in 5: prot.append({"id":i,"tick":i,"mode":"fortress","site_id":"A","embark_id":"E","protected":true})
 check.call(ReportRetention.trim(prot, 2).size() == 5, "protected never silently evicted")
 check.call(ReportRetention.trim(reps.slice(0,3), 0).size() == 1, "minimum cap 1")
 check.call(ReportRetention.detail_available(403200) and not ReportRetention.detail_available(403201), "horizon boundary")
 check.call(ReportRetention.report_active(100) and not ReportRetention.report_active(101), "inactivity boundary")
 var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
 for id in ["VRF-13.5-retention-entries-per-page","VRF-13.5-retention-page-count","VRF-13.5-retention-list-cap","VRF-13.5-retention-detail-horizon","VRF-13.5-retention-inactivity-window","VRF-13.8-retention-scope","VRF-13.8-retention-overflow","VRF-13.8-retention-age"]:
  check.call(reg.count("ID: " + id) == 1, "register once " + id)
 print("PROMPT_13_8_GATE ", "PASS" if fails == 0 else "FAIL", " PARTIAL carried=349 discharged=0 fails=", fails, " flood leg owned Prompt 13.10")
 quit(1 if fails else 0)
