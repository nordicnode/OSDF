extends SceneTree
## Prompt 12.124 gate PASS PARTIAL VERIFY-103-01-F18-12-124-quorum 70.98
const Owner = preload("res://scripts/combat_quorum_forms.gd")
func _init() -> void:
 var fails: Array = []
 for k in ["quorum_subject_evidenced","quorum_counter_evidenced","quorum_beneficiary_evidenced","quorum_trigger_evidenced","quorum_scope_evidenced","quorum_threshold_evidenced","quorum_duration_evidenced","quorum_display_rule_evidenced","quorum_recording_evidenced"]:
  if Owner.GENUINE[k]: fails.append("unevidenced "+k)
 var c: Dictionary = Owner.census()
 if c["rows"]!=45 or c["reachable"]!=45 or c["impossible"]!=0 or c["hazards"]!=4: fails.append("census")
 for s in Owner.SURFACES:
  for f in Owner.FORMS:
   var r: Dictionary = Owner.row(s,f)
   if not r["ok"] or r["impossible"]: fails.append("row "+s+" "+f); continue
   for fld in Owner.FORMS+["computation_audit","persistence"]:
    if String(r[fld]).is_empty(): fails.append("tuple "+fld)
   if r["template"].find("70.98")<0: fails.append("template")
 var checks = [["unquorate","quorate",false],["proposed","counter_rowed",true],["quorate","threshold_rowed",true],["conditional","void",false],["suspended","rule_rowed",true],["lapsed","never_quorate",false],["expired","duration_rowed",true],["recessed","rule_rowed",true],["void","conditional",false],["no_quorum","unquorate",false],["unknown","assumed_quorate",false],["quorate_presented_void_hazard","quorate",false],["expired_returns_unquorate_hazard","unquorate",false],["unrowed_counter_beneficiary_scope_threshold_duration_hazard","quorate",false],["invented_quorum_outcome_hazard","outcome_invented",false],["display_accident","decided_by_display_accident",false]]
 for ch in checks:
  var e: Dictionary = Owner.evaluate({"variant":ch[0],"surface":"combat_reports"})
  if not e["ok"] or e[ch[1]]!=ch[2]: fails.append("eval "+ch[0])
 for b in ["save","load","retire","transform","transfer","mode_transfer"]:
  for st in ["unquorate","proposed","quorate","conditional","suspended","lapsed","expired","void","recessed","no_quorum","unknown"]:
   var p: Dictionary = Owner.persist_boundary(b,st)
   if not p["preserved"] or p["represented_as"]!=st or p["unknown_assumed_quorate"]: fails.append("persist "+b+" "+st)
 if Owner.persist_boundary("bogus","unquorate")["ok"]: fails.append("boundary refused")
 if Owner.persist_boundary("save","bogus")["ok"]: fails.append("state refused")
 for h in Owner.HAZARDS:
  var hz: Dictionary = Owner.hazard(h)
  if not hz["ok"] or hz["ruling"].find("repaired interim")<0 or hz["ruling"].find("VERIFY-flagged")<0: fails.append("hazard "+h)
 if Owner.row("bogus","quorum_subject")["ok"]: fails.append("surface refused")
 if Owner.row("combat_reports","bogus")["ok"]: fails.append("form refused")
 if Owner.evaluate({"variant":"bogus","surface":"combat_reports"})["ok"]: fails.append("variant refused")
 if Owner.hazard("bogus")["ok"]: fails.append("hazard refused")
 if fails.is_empty(): print("verify_prompt_12_124_gate PASS PARTIAL census 45 VERIFY-103-01-F18-12-124-quorum"); quit(0)
 else:
  for f in fails: printerr("FAIL ",f)
  quit(1)
