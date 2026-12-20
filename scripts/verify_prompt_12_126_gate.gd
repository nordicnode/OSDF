extends SceneTree
## Prompt 12.126 gate PASS PARTIAL VERIFY-105-01-F18-12-126-petition 70.100
const Owner = preload("res://scripts/combat_petition_forms.gd")
func _init() -> void:
 var fails: Array = []
 for k in ["petition_subject_evidenced","petitioner_evidenced","petition_beneficiary_evidenced","petition_trigger_evidenced","petition_scope_evidenced","grant_rule_evidenced","petition_duration_evidenced","petition_display_rule_evidenced","petition_recording_evidenced"]:
  if Owner.GENUINE[k]: fails.append("unevidenced "+k)
 for k in ["token_count_339","petition_ignored_token","guild_request_taken_token","petitions_bind"]:
  if not Owner.GENUINE[k]: fails.append("genuine pin "+k)
 var c: Dictionary = Owner.census()
 if c["rows"]!=45 or c["reachable"]!=45 or c["impossible"]!=0 or c["hazards"]!=4: fails.append("census")
 for s in Owner.SURFACES:
  for f in Owner.FORMS:
   var r: Dictionary = Owner.row(s,f)
   if not r["ok"] or r["impossible"]: fails.append("row "+s+" "+f); continue
   for fld in Owner.FORMS+["computation_audit","persistence"]:
    if String(r[fld]).is_empty(): fails.append("tuple "+fld)
   if r["template"].find("70.100")<0: fails.append("template")
 var checks = [["unpetitioned","petitioned",false],["proposed","petitioner_rowed",true],["petitioned","grant_rule_rowed",true],["conditional","void",false],["suspended","rule_rowed",true],["granted","never_petitioned",false],["expired","duration_rowed",true],["withdrawn","rule_rowed",true],["void","conditional",false],["no_petition","unpetitioned",false],["unknown","assumed_petitioned",false],["granted_presented_void_hazard","granted",false],["expired_returns_unpetitioned_hazard","unpetitioned",false],["unrowed_petitioner_beneficiary_scope_grant_duration_hazard","petitioned",false],["invented_petition_outcome_hazard","outcome_invented",false],["display_accident","decided_by_display_accident",false]]
 for ch in checks:
  var e: Dictionary = Owner.evaluate({"variant":ch[0],"surface":"combat_report_rows"})
  if not e["ok"] or e[ch[1]]!=ch[2]: fails.append("eval "+ch[0])
 for b in ["save","load","retire","transform","transfer","mode_transfer"]:
  for st in ["unpetitioned","proposed","petitioned","conditional","suspended","granted","expired","void","withdrawn","no_petition","unknown"]:
   var p: Dictionary = Owner.persist_boundary(b,st)
   if not p["preserved"] or p["represented_as"]!=st or p["unknown_assumed_petitioned"]: fails.append("persist "+b+" "+st)
 if Owner.persist_boundary("bogus","unpetitioned")["ok"]: fails.append("boundary refused")
 if Owner.persist_boundary("save","bogus")["ok"]: fails.append("state refused")
 for h in Owner.HAZARDS:
  var hz: Dictionary = Owner.hazard(h)
  if not hz["ok"] or hz["ruling"].find("repaired interim")<0 or hz["ruling"].find("VERIFY-flagged")<0: fails.append("hazard "+h)
 if Owner.row("bogus","petition_subject")["ok"]: fails.append("surface refused")
 if Owner.row("combat_report_rows","bogus")["ok"]: fails.append("form refused")
 if Owner.evaluate({"variant":"bogus","surface":"combat_report_rows"})["ok"]: fails.append("variant refused")
 if Owner.hazard("bogus")["ok"]: fails.append("hazard refused")
 if fails.is_empty(): print("verify_prompt_12_126_gate PASS PARTIAL census 45 VERIFY-105-01-F18-12-126-petition"); quit(0)
 else:
  for f in fails: printerr("FAIL ",f)
  quit(1)
