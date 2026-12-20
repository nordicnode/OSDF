extends SceneTree
## Prompt 12.125 gate PASS PARTIAL VERIFY-104-01-F18-12-125-veto 70.99
const Owner = preload("res://scripts/combat_veto_forms.gd")
func _init() -> void:
 var fails: Array = []
 for k in ["veto_subject_evidenced","vetoer_evidenced","veto_beneficiary_evidenced","veto_trigger_evidenced","veto_scope_evidenced","override_rule_evidenced","veto_duration_evidenced","veto_display_rule_evidenced","veto_recording_evidenced"]:
  if Owner.GENUINE[k]: fails.append("unevidenced "+k)
 var c: Dictionary = Owner.census()
 if c["rows"]!=45 or c["reachable"]!=45 or c["impossible"]!=0 or c["hazards"]!=4: fails.append("census")
 for s in Owner.SURFACES:
  for f in Owner.FORMS:
   var r: Dictionary = Owner.row(s,f)
   if not r["ok"] or r["impossible"]: fails.append("row "+s+" "+f); continue
   for fld in Owner.FORMS+["computation_audit","persistence"]:
    if String(r[fld]).is_empty(): fails.append("tuple "+fld)
   if r["template"].find("70.99")<0: fails.append("template")
 var checks = [["unvetoed","vetoed",false],["proposed","vetoer_rowed",true],["vetoed","override_rule_rowed",true],["conditional","void",false],["suspended","rule_rowed",true],["overridden","never_vetoed",false],["expired","duration_rowed",true],["withdrawn","rule_rowed",true],["void","conditional",false],["no_veto","unvetoed",false],["unknown","assumed_vetoed",false],["void_presented_unvetoed_hazard","unvetoed",false],["expired_returns_unvetoed_hazard","unvetoed",false],["unrowed_vetoer_beneficiary_scope_override_duration_hazard","vetoed",false],["invented_veto_outcome_hazard","outcome_invented",false],["display_accident","decided_by_display_accident",false]]
 for ch in checks:
  var e: Dictionary = Owner.evaluate({"variant":ch[0],"surface":"combat_reports"})
  if not e["ok"] or e[ch[1]]!=ch[2]: fails.append("eval "+ch[0])
 for b in ["save","load","retire","transform","transfer","mode_transfer"]:
  for st in ["unvetoed","proposed","vetoed","conditional","suspended","overridden","expired","void","withdrawn","no_veto","unknown"]:
   var p: Dictionary = Owner.persist_boundary(b,st)
   if not p["preserved"] or p["represented_as"]!=st or p["unknown_assumed_vetoed"]: fails.append("persist "+b+" "+st)
 if Owner.persist_boundary("bogus","unvetoed")["ok"]: fails.append("boundary refused")
 if Owner.persist_boundary("save","bogus")["ok"]: fails.append("state refused")
 for h in Owner.HAZARDS:
  var hz: Dictionary = Owner.hazard(h)
  if not hz["ok"] or hz["ruling"].find("repaired interim")<0 or hz["ruling"].find("VERIFY-flagged")<0: fails.append("hazard "+h)
 if Owner.row("bogus","veto_subject")["ok"]: fails.append("surface refused")
 if Owner.row("combat_reports","bogus")["ok"]: fails.append("form refused")
 if Owner.evaluate({"variant":"bogus","surface":"combat_reports"})["ok"]: fails.append("variant refused")
 if Owner.hazard("bogus")["ok"]: fails.append("hazard refused")
 if fails.is_empty(): print("verify_prompt_12_125_gate PASS PARTIAL census 45 VERIFY-104-01-F18-12-125-veto"); quit(0)
 else:
  for f in fails: printerr("FAIL ",f)
  quit(1)
