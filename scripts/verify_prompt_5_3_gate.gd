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
 # live distress wiring (VERIFY-35.17): miner identity 1/7/0,
 # below 10000 never ch25, at/above alternates ch25 fg12 bg0
 # (genuine cell fg4 bg0 bold true), both phases, precedence
 # on_fire > berserk > distress > legendary > notable > undead
 for stress in [286,9999,10000,10031,11936]:
  var vis = CreatureTable.resolve_creature_visual({"species":"dwarf","profession":"Miner","stress":stress})
  if vis.glyph != 1 or vis.fg != 7 or vis.bg != 0: f.append("live identity "+str(stress))
  var grid = TerminalGrid.new()
  grid.size = Vector2(80*TerminalGrid.BASE_CELL_W,25*TerminalGrid.BASE_CELL_H)
  grid._rebuild_grid_size()
  grid.set_flashing_cell(12,12,vis.glyph,vis.fg,vis.bg,vis.flash_mode,vis.alt_glyph,vis.alt_fg,vis.alt_bg)
  grid.set_flash_phase(false)
  grid.set_distress_phase(false)
  var ph0 = grid.get_resolved_cell(12,12)
  grid.set_flash_phase(true)
  grid.set_distress_phase(true)
  var ph1 = grid.get_resolved_cell(12,12)
  if ph0.glyph != 1 or ph0.fg != 7 or ph0.bg != 0: f.append("live phase0 "+str(stress))
  if stress < 10000:
   if vis.flash_mode != TerminalGrid.FLASH_NONE or vis.alt_glyph != 1: f.append("live below distress "+str(stress))
   if ph1.glyph != 1 or ph1.fg != 7: f.append("live phase1 below "+str(stress))
  else:
   if vis.flash_mode != TerminalGrid.FLASH_DISTRESS or vis.alt_glyph != 25 or vis.alt_fg != 12 or vis.alt_bg != 0: f.append("live distress "+str(stress)+" "+str(vis))
   if ph1.glyph != 25 or ph1.fg != 12 or ph1.bg != 0: f.append("live phase1 ch25 "+str(stress))
 var calm = {"species":"dwarf","profession":"Miner","stress":286}
 var hot = {"species":"dwarf","profession":"Miner","stress":11936}
 var vfire = CreatureTable.resolve_creature_visual(hot.merged({"on_fire":true,"berserk":true,"legendary":true},true))
 if vfire.alt_glyph != 25 or vfire.flash_mode != TerminalGrid.FLASH_FIRE_DISTRESS or vfire.fg != 12 or (vfire.flash_mode & TerminalGrid.FLASH_LEGENDARY_BIT) != 0: f.append("precedence on_fire distress legendary suppressed")
 var vfire_calm = CreatureTable.resolve_creature_visual(calm.merged({"on_fire":true,"legendary":true},true))
 if vfire_calm.flash_mode != TerminalGrid.FLASH_FIRE or vfire_calm.alt_glyph != 1 or vfire_calm.alt_fg != 14: f.append("fire legendary calm mode")
 if CreatureTable.resolve_creature_visual(hot.merged({"berserk":true,"legendary":true},true)).alt_glyph != CP437.G_AT: f.append("precedence berserk")
 var vd = CreatureTable.resolve_creature_visual(hot.merged({"legendary":true,"notable":true,"undead":true},true))
 if vd.alt_glyph != 25 or vd.alt_fg != 12 or vd.alt_bg != 0: f.append("precedence distress")
 var vl = CreatureTable.resolve_creature_visual(calm.merged({"legendary":true,"notable":true,"undead":true},true))
 if vl.alt_glyph != 1 or vl.flash_mode != TerminalGrid.FLASH_LEGENDARY or vl.fg != 7 or vl.alt_fg != 15: f.append("precedence legendary calm")
 if vd.flash_mode != TerminalGrid.FLASH_LEGENDARY_DISTRESS or vd.fg != 7 or vd.bg != 0: f.append("precedence combined legendary distress")
 if CreatureTable.resolve_creature_visual(calm.merged({"notable":true,"undead":true},true)).flash_mode != TerminalGrid.FLASH_COLOR: f.append("precedence notable calm")
 if CreatureTable.resolve_creature_visual(calm.merged({"undead":true},true)).flash_mode != TerminalGrid.FLASH_COLOR: f.append("precedence undead calm")
 # duty cycle 40 identity / 20 distress graphical ticks, cycle 60
 if FlashingStatePrecedence.DISTRESS_IDENTITY_TICKS != 40 or FlashingStatePrecedence.DISTRESS_TICKS != 20 or FlashingStatePrecedence.DISTRESS_CYCLE_TICKS != 60: f.append("duty constants")
 var dc := 0
 for t in range(180):
  if FlashingStatePrecedence.distress_glyph_at(11936,t) == 25: dc += 1
  if FlashingStatePrecedence.distress_glyph_at(9999,t) != 1: f.append("duty below 9999")
  if FlashingStatePrecedence.distress_glyph_at(286,t) != 1: f.append("duty below 286")
 if dc != 60: f.append("duty count 60 of 180")
 if FlashingStatePrecedence.distress_phase_at(39) or not FlashingStatePrecedence.distress_phase_at(40) or not FlashingStatePrecedence.distress_phase_at(59) or FlashingStatePrecedence.distress_phase_at(60): f.append("duty boundaries")
 # legendary phase: 66 grey slot7 / 34 white slot15 cycle 100, combined slices over 300
 if FlashingStatePrecedence.LEGENDARY_GREY_TICKS != 66 or FlashingStatePrecedence.LEGENDARY_WHITE_TICKS != 34 or FlashingStatePrecedence.LEGENDARY_CYCLE_TICKS != 100: f.append("legendary constants")
 var lg := 0; var lw := 0; var l25 := 0
 for t in range(300):
  var cell = FlashingStatePrecedence.legendary_cell_at(11936,t)
  if cell[0] == 25 and cell[1] == 12: l25 += 1
  elif cell[0] == 1 and cell[1] == 15: lw += 1
  elif cell[0] == 1 and cell[1] == 7: lg += 1
 if l25 != 100 or lg != 132 or lw != 68: f.append("combined 300 counts "+str([l25,lg,lw]))
 for stress in [286,9999]:
  var bg2 := 0; var bw2 := 0
  for t in range(100):
   var c2 = FlashingStatePrecedence.legendary_cell_at(stress,t)
   if c2[0] == 25: f.append("legendary below ch25 "+str(stress))
   elif c2[1] == 15: bw2 += 1
   elif c2[1] == 7: bg2 += 1
  if bg2 != 66 or bw2 != 34: f.append("legendary alone 66/34 "+str(stress))
 if not FlashingStatePrecedence.legendary_phase_at(19) or FlashingStatePrecedence.legendary_phase_at(20) or FlashingStatePrecedence.legendary_phase_at(85) or not FlashingStatePrecedence.legendary_phase_at(86) or not FlashingStatePrecedence.legendary_phase_at(119) or FlashingStatePrecedence.legendary_phase_at(120): f.append("legendary boundaries")
 # on-fire flicker: slot12/slot14, 64/64 per 128 alone, distress outer over 1920
 if FlashingStatePrecedence.FIRE_RED_DISPLAY_FG != 12 or FlashingStatePrecedence.FIRE_YELLOW_DISPLAY_FG != 14 or FlashingStatePrecedence.FIRE_CYCLE_TICKS != 128: f.append("fire constants")
 var fy2 := 0; var fr2 := 0; var f25b := 0
 for t in range(1920):
  var fc = FlashingStatePrecedence.fire_cell_at(11936,t)
  if fc[0] == 25 and fc[1] == 12: f25b += 1
  elif fc[0] == 1 and fc[1] == 14: fy2 += 1
  elif fc[0] == 1 and fc[1] == 12: fr2 += 1
  var fc2 = FlashingStatePrecedence.fire_cell_at(9999,t % 128)
  if fc2[0] == 25: f.append("fire below ch25")
 if f25b != 640 or fy2 != 640 or fr2 != 640: f.append("fire distress 1920 counts "+str([f25b,fy2,fr2]))
 if FlashingStatePrecedence.MEASURED_FIRE["legendary_grey_white"] != 0 or FlashingStatePrecedence.MEASURED_FIRE["all3_grey_white"] != 0: f.append("fire legendary suppression evidence")
 if FlashingStatePrecedence.DISTRESS_FG != 4 or FlashingStatePrecedence.DISTRESS_BG != 0 or not FlashingStatePrecedence.DISTRESS_BOLD or FlashingStatePrecedence.DISTRESS_DISPLAY_FG != 12: f.append("pinned ch25 colour")
 # stress accumulation constants in measured ranges
 if Simulation.STRESS_KNOWN_JUMP < 588 or Simulation.STRESS_KNOWN_JUMP > 603: f.append("known jump range")
 if Simulation.STRESS_STRANGER_JUMP < 140 or Simulation.STRESS_STRANGER_JUMP > 157: f.append("stranger jump range")
 if Simulation.STRESS_KNOWN_JUMP + Simulation.STRESS_KNOWN_ACCRUAL < 595: f.append("known window range")
 if Simulation.STRESS_STRANGER_JUMP + Simulation.STRESS_STRANGER_ACCRUAL > 206: f.append("stranger window range")
 if Simulation.clamp_stress(-1) != 0: f.append("stress clamp low")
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
