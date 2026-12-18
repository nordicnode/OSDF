extends SceneTree
func _init() -> void:
 var f: Array[String] = []
 if ProfessionColours.ROWS.size() != 16: f.append("rowcount")
 var groups := ["Miners","Woodworkers","Stoneworkers","Rangers","Metalsmiths","Jewelers","Craftsdwarfs","Fishery","Farmers","Engineers","Administrators","Peasants","Children","Monarchs","Deceased","CurrentJobText"]
 for g in groups:
  if ProfessionColours.row_for(g).is_empty(): f.append("missing "+g)
 # diff vs live creature_table category colours cell-by-cell
 for g in groups.slice(0,14):
  if int(ProfessionColours.row_for(g).fg) != int(CreatureTable.PROFESSION_CATEGORY_COLORS[g]): f.append("diff "+g)
 if int(ProfessionColours.row_for("Deceased").fg) != CreatureTable.DECEASED_LIST_COLOR: f.append("diff deceased")
 if int(ProfessionColours.row_for("CurrentJobText").fg) != CreatureTable.CURRENT_JOB_COLOR: f.append("diff jobtext")
 if ProfessionColours.DISCREPANCIES.size() < 3: f.append("discrepancies")
 # staged units + precedence + recolour + unassigned
 var miner := ProfessionColours.resolve({"profession":"Miner","group":"Miners"})
 if not miner.ok or miner.fg != 7: f.append("miner "+str(miner))
 var child := ProfessionColours.resolve({"profession":"Miner","group":"Miners","child":true})
 if child.group != "Children" or child.fg != 4: f.append("child precedence")
 var mon := ProfessionColours.resolve({"profession":"Miner","group":"Miners","monarch":true,"child":true})
 if mon.group != "Monarchs": f.append("monarch precedence")
 var dead := ProfessionColours.resolve({"profession":"Miner","group":"Miners","deceased":true,"monarch":true})
 if dead.group != "Deceased": f.append("deceased precedence")
 var u := {"profession":"Miner","group":"Miners"}
 var before = ProfessionColours.resolve(u).fg
 u.group = "Farmers"; u.profession = "Farmer"
 if ProfessionColours.resolve(u).fg == before: f.append("recolour cached")
 var bad := ProfessionColours.resolve({"profession":"NoSuchProfessionXYZ"})
 if bad.ok or not str(bad.error).contains("NoSuchProfessionXYZ"): f.append("unassigned defaulted "+str(bad))
 # flashing two statuses higher precedence, period/duty boundaries
 var fl := {"profession":"Miner","group":"Miners","statuses":["hungry","berserk"]}
 for t in range(0,5):
  var r := ProfessionColours.resolve(fl,t)
  if r.flash_status != "berserk" or not r.flash_shown: f.append("flash status phase "+str(t))
 for t in range(5,10):
  var r2 := ProfessionColours.resolve(fl,t)
  if r2.flash_shown: f.append("flash creature phase "+str(t))
 if not ProfessionColours.resolve(fl,10).flash_shown: f.append("flash period wrap")
 var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
 var ids := 0; var discharged := 0
 for line in reg.split("\n"):
  if line.begins_with("ID: "): ids += 1
  if line.contains("STATUS=DISCHARGED"): discharged += 1
 for id in VerifyRegister.EXPECTED_PROMPT_5_3_ISSUED_IDS:
  if reg.count("ID: "+id+"\n") != 1: f.append("register "+id)
 var data := FileAccess.get_file_as_string("res://data/init/profession_colours.txt")
 if not data.contains("ROW_COUNT: 16") or not data.contains("142.6 owns status flashing"): f.append("data header")
 print(ProfessionColours.audit_dump())
 print("register_txt_ids=",ids," discharged=",discharged," carried_txt=",ids-discharged)
 if f.is_empty(): print("PROMPT_5_3_GATE PASS PARTIAL carried_txt=%d discharged=%d claimed_carried=459 discrepancy=70 rows=16 flash=berserk" % [ids-discharged,discharged])
 else: print("PROMPT_5_3_GATE FAIL ",f)
 quit(0 if f.is_empty() else 1)
