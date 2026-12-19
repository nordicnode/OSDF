extends SceneTree
const CR = preload("res://scripts/cancellation_reasons.gd")
func _init() -> void:
 var fails: Array[String] = []
 var check := func(n: String, c: bool) -> void:
  if not c: fails.append(n)
 check.call("25 rows", CR.ROWS.size() == 25)
 var att := 0; var tiers := [0,0,0]
 for r in CR.ROWS:
  if r["attested"]: att += 1
  tiers[int(r["tier"])-1] += 1
 check.call("21 genuine-string attested", att == 21)
 check.call("tiers 9+12+4", tiers == [9,12,4])
 check.call("row1", CR.format_reason("NO_PATH") == "Could not find path")
 check.call("row4 vs 10", CR.format_reason("FORBIDDEN_AREA") == "Forbidden area" and CR.format_reason("FORBIDDEN_ITEM") == "Forbidden item")
 check.call("interrupted named", CR.format_reason("INTERRUPTED_BY_CREATURE", {"creature":"Goblin"}) == "Interrupted by Goblin")
 check.call("interrupted bare", CR.format_reason("INTERRUPTED_BY_CREATURE") == "Interrupted")
 check.call("needs bucket casing", CR.format_reason("NEEDS_SPECIFIC_ITEM", {"item":"Bucket"}) == "Needs bucket")
 check.call("needs-x table", CR.NEEDS_X.size() == 8 and CR.NEEDS_X[4] == "Needs empty food storage item")
 check.call("15/16 genuine combined, 17 distinct", CR.format_reason("ITEM_LOST") == "Job item lost or destroyed" and CR.format_reason("ITEM_DESTROYED") == "Job item lost or destroyed" and CR.format_reason("ITEM_MISPLACED") == "Job item misplaced")
 check.call("seeking capital", CR.format_reason("SEEKING_INFANT") == "Seeking Infant")
 check.call("genuine exact strings", CR.format_reason("DROPOFF_INACCESSIBLE") == "Drop-off inaccessible" and CR.format_reason("IN_CUSTODY") == "In Custody" and CR.format_reason("CANNOT_REACH_SITE") == "Cannot reach site" and CR.format_reason("ITEM_INACCESSIBLE") == "Item inaccessible" and CR.NEEDS_X[0] == "Need empty bucket" and CR.NEEDS_X[1] == "Need empty bag")
 check.call("row25 verbatim", CR.format_reason("NEEDS_NON_ECONOMIC_ITEM", {"item":"granite"}) == "Needs non-economic rock")
 check.call("unlisted rejects", CR.format_reason("INVENTED") == "")
 check.call("line format", CR.format_line("Urist","Miner","Dig","NO_PATH") == "Urist, Miner cancels Dig: Could not find path.")
 # spatial fixtures distinct
 check.call("sealed room", CR.evaluate({"path_ignoring_forbidden":false}) == "NO_PATH")
 check.call("forbidden door", CR.evaluate({"path_ignoring_forbidden":true,"path_respecting_forbidden":false}) == "FORBIDDEN_AREA")
 check.call("moved target first", CR.evaluate({"target_moved":true,"path_ignoring_forbidden":false}) == "ITEM_MISPLACED")
 # multi-cause binding-first: forbidden material + sealed + no labour -> checking order head present
 check.call("multi-cause precedence", CR.evaluate({"FORBIDDEN_ITEM":true,"path_ignoring_forbidden":false,"EQUIPMENT_MISMATCH":true}) == "FORBIDDEN_ITEM")
 # recheck cadence / same-tick toggle
 check.call("recheck phase", CR.next_recheck(3, 100) == 108)
 check.call("reissue backoff", not CR.reissue_allowed(100, 114) and CR.reissue_allowed(100, 115))
 # mass cancellation minting: distinct survive, identical aggregate
 var lines: Array = []
 for i in 50: lines.append({"tick":10,"subject":"stockpile","reason":"FORBIDDEN_AREA"})
 lines.append({"tick":10,"subject":"migrants","reason":"ARRIVAL"})
 lines.append({"tick":10,"subject":"season","reason":"SEASON"})
 var minted := CR.mint(lines)
 check.call("mint aggregate+distinct survive", minted.size() == 3 and int(minted[0]["count"]) == 50)
 # identity across load
 var stored := CR.store_job({"target_id":7,"coord":[1,2,3],"reason":"FORBIDDEN_AREA"})
 check.call("load reason unchanged", CR.load_job(stored, [7])["reason"] == "FORBIDDEN_AREA")
 var vanished := CR.load_job(stored, [])
 check.call("vanished pinned no retarget", vanished["reason"] == "ITEM_LOST" and not vanished["retargeted"])
 # suspension once
 check.call("suspension once", CR.suspension_notice("wall", true, false) == "Construction suspended: wall." and CR.suspension_notice("wall", true, true) == "" and CR.suspension_notice("wall", false, false) == "")
 var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
 for id in ["VRF-12.23-forbidden-item","VRF-12.23-needs-item","VRF-12.23-building-site-submerged","VRF-12.23-handling-dangerous-creature","VRF-12.23-hunting-vermin-for-food","VRF-12.23-job-item-lost","VRF-12.23-job-item-destroyed","VRF-12.23-job-item-misplaced","VRF-12.23-cannot-reach-site","VRF-12.23-item-inaccessible","VRF-12.23-equipment-mismatch","VRF-12.23-inappropriate-building","VRF-12.23-in-custody","VRF-12.23-seeking-infant","VRF-12.23-needs-improvable-item","VRF-12.23-needs-non-economic-rock","VRF-12.23-needs-casing","VRF-12.23-suspension-notice","VRF-12.23-seeking-infant-casing","VRF-12.23-interrupted-placement","VRF-12.23-cancellation-minting","VRF-12.23-cancellation-recheck-cadence","VRF-12.23-cancellation-identity","VRF-12.23-spatial-predicates","VRF-12.23-reason-precedence"]:
  check.call("register once " + id, reg.count("ID: " + id + "\n") == 1)
 if fails.is_empty(): print("PROMPT_12_23_GATE PASS PARTIAL carried=292 discharged=0")
 else: print("PROMPT_12_23_GATE FAIL ", fails)
 quit(0 if fails.is_empty() else 1)
