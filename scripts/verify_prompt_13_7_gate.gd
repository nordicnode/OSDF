extends SceneTree
const RL = preload("res://scripts/report_lifecycle.gd")
const RR = preload("res://scripts/report_retention.gd")
func _init() -> void:
 var fails := 0
 var check := func(c: bool, n: String) -> void:
  if not c: fails += 1; print("FAIL ", n)
 check.call(RL.SUBROWS.size() == 4 and RL.SUBROWS.all(func(s): return s.status == "VERIFY" and s.has("stored_form") and s.has("commit_point") and s.has("exactly_once")), "four subrows VERIFY typed")
 check.call(RL.INTERIM_DEFAULT == "reports persist with their recipient identity, degrade only in the live list, never in history, and stay mode-scoped", "interim verbatim")
 # zoom legs
 var rep := {"id":1,"event_tile":{"x":10,"y":20,"z":148}}
 var z1: Dictionary = RL.zoom(rep, {"x":99,"y":99,"z":150,"on_embark":true}, {})
 check.call(z1.action == "move" and int(z1.tile.z) == 148 and int(z1.tile.x) == 10, "moved unit incl z -> event tile")
 var z2: Dictionary = RL.zoom(rep, {"on_embark":false}, {})
 check.call(z2.action == "noop", "off-embark no-op camera unmoved")
 var z3: Dictionary = RL.zoom(rep, {"on_embark":true,"revealed":false}, {})
 check.call(z3.action == "move" and z3.reveals == false, "unrevealed targets coords reveals nothing")
 # deadline semantics
 var g: Dictionary = RL.gate_status(true, RL.VERIFY_ID, "14", true)
 check.call(g.send == "PARTIAL" and g.names == RL.VERIFY_ID and g.gate_moved_with_consumer and not g.silently_redated, "overdue PARTIAL naming row, gate moved")
 # volume flood survivor classes under carried interim (13.8 cap)
 var reps: Array = []
 for i in 300: reps.append({"id":i,"tick":i,"mode":"fortress","site_id":"A","embark_id":"E","class":"combat" if i % 10 else "death"})
 var out := RR.trim(reps)
 check.call(out.size() == 220 and int(out[0].id) == 80, "flood survivors newest 220")
 check.call(out.any(func(r): return r["class"] == "death") and out.any(func(r): return r["class"] == "combat"), "survivor classes present")
 check.call(str(RL.VOLUME.minting_bound).contains("none") and str(RL.VOLUME.trigger).contains("flood"), "volume leg printed")
 # exactly once + cross-mode + no orphan
 var applied := {}
 var base: Array = [{"id":1,"mode":"fortress","recipient_id":7,"recipient_name_snapshot":"Urist"},{"id":1,"mode":"fortress"},{"id":2,"mode":"adventure"}]
 var t1 := RL.apply_transition(base, "retire", applied)
 var t2 := RL.apply_transition(t1, "retire", applied)
 check.call(t2.size() == 2 and int(t2[0].transition_count) == 1, "exactly once, deduped")
 check.call(RL.visible_in_mode(t2[0], "fortress") and not RL.visible_in_mode(t2[0], "legends") and not RL.visible_in_mode(t2[1], "fortress"), "mode-scoped both directions")
 check.call(str(t2[0].recipient_name_snapshot) == "Urist", "no orphan: snapshot retained")
 var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
 check.call(reg.count("ID: VRF-13.4-report-lifecycle") == 1, "register row once")
 check.call(reg.contains("OWNER: 13.7") and reg.contains("before Prompt 14 sends") and reg.contains("28.9"), "owner/deadline/successor")
 print("PROMPT_13_7_GATE ", "PASS" if fails == 0 else "FAIL", " PARTIAL carried=350 discharged=0 fails=", fails, " open subrows a b c d; mode-end legs deferred 6.14 naming 21/63")
 quit(1 if fails else 0)
