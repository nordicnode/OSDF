extends SceneTree
const PerformanceSceneD = preload("res://scripts/performance_scene_d.gd")
const PerformanceBudgets = preload("res://scripts/performance_budgets.gd")
func _init() -> void:
 var fails := 0
 var c := PerformanceSceneD.counts()
 for k in ["citizens","tame_animals","pets","visitors","item_stacks","flowing_water_tiles","flowing_magma_tiles","temperature_active_tiles","open_designations","z_extent_levels","breached_cavern_layers"]:
  if int(c.get(k,0)) <= 0: fails += 1; print("missing ",k)
 if PerformanceSceneD.staged_hash(false) != PerformanceSceneD.staged_hash(true): fails += 1
 var samples: Array = []
 for i in 10000: samples.append(8.0 + float(i % 10) * 0.1)
 var phase := {"fluids":3.0,"temperature":2.0,"creatures":1.5,"pathing":1.0,"jobs":0.5,"visitors":0.2,"designations":0.1,"other":0.2}
 var rep := PerformanceSceneD.report(samples, phase, {"season_boundary":20.0}, false)
 if not rep.contains("dominant fluids"): fails += 1
 if not rep.contains("report-only"): fails += 1
 if not rep.contains("VRF-14.19-scene-d-counts"): fails += 1
 var exp := PerformanceSceneD.scaling_exponent([7,120,200,200],[1.0,4.0,6.0,8.0])
 if not bool(exp.ok): fails += 1
 var bad := PerformanceSceneD.scaling_exponent([1,2],[1.0,2.0])
 if bool(bad.ok): fails += 1
 # Scene C frozen check
 if int(PerformanceBudgets.SCENES.C.citizens) != 200: fails += 1
 var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
 if reg.count("ID: VRF-14.19-scene-d-counts") != 1: fails += 1
 print("verify_prompt_14_19_gate %s PARTIAL fails=%d hash=%d exponent=%.3f" % ["PASS" if fails==0 else "FAIL", fails, PerformanceSceneD.staged_hash(), float(exp.exponent)])
 quit(1 if fails else 0)
