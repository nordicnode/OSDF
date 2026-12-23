extends SceneTree
func _init() -> void:
 var fails:=0
 var chk:=func(n:String,c:bool):
  print(("PASS " if c else "FAIL ")+n); if not c: fails+=1
 chk.call("8 mode rows", PauseStepIndicators.MODE_ROWS.size()==8)
 chk.call("6 control rows", PauseStepIndicators.CONTROL_ROWS.size()==6)
 chk.call("footer exact", PauseStepIndicators.footer_for("designate_d",true)=="" and PauseStepIndicators.footer_for("squads",true)=="Space: Resume .: One-Step" and PauseStepIndicators.footer_for("fortress",false)=="Space: Pause" and PauseStepIndicators.footer_for("fortress",true)=="Space: Resume .: One-Step")
 var ui:={"paused":false,"cursor_x":7,"selection":3}
 chk.call("d auto-pause", PauseStepIndicators.enter_menu(ui,"designate") and ui["paused"])
 chk.call("toggle retain", PauseStepIndicators.toggle_pause(ui)==false and ui["cursor_x"]==7 and ui["selection"]==3)
 var ui2:={"paused":false}
 chk.call("squads no auto-pause", not PauseStepIndicators.enter_menu(ui2,"squads") and not ui2["paused"])
 chk.call("esc remains paused", PauseStepIndicators.esc_result(true,true)=="remains_paused" and PauseStepIndicators.esc_result(false,false)=="remains_paused")
 var comp:=PauseStepIndicators.announcement_composition(true,true,true)
 chk.call("announcement uncleared", comp["running"]==false and comp["announcement_paused"]==true)
 chk.call("indicators 5 arrangements", PauseStepIndicators.indicator_rows().size()==5 and str(PauseStepIndicators.indicator_rows()[0][1])=="*PAUSED* LCYAN on GREEN row0 x1-8")
 chk.call("step counts", TimeControls.step_ticks("fortress",".")==1 and TimeControls.step_ticks("adventure",",")==1 and TimeControls.step_ticks("adventure",".")==10)
 chk.call("cap step cite 14.7", TimeControls.adjust_sim_cap(100,1)==110 and TimeControls.adjust_sim_cap(110,-1)==100)
 var reg:=FileAccess.get_file_as_string("res://data/init/verify_register.txt")
 for id in ["VRF-14.14-submenu-pause-footer","VRF-14.14-verify-1","VRF-14.14-verify-2","VRF-14.14-verify-3","VRF-14.14-verify-4"]:
  chk.call("register once "+id, reg.count("ID: "+id)==1)
 var own:=FileAccess.get_file_as_string("res://scripts/pause_step_indicators.gd")
 chk.call("negative census", not own.contains("status_line") and not own.contains("toolbar"))
 print("verify_prompt_14_14_gate PASS PARTIAL fails=%d open=4 discharged=1"%fails)
 quit(1 if fails else 0)
