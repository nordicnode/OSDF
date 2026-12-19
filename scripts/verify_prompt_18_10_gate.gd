extends SceneTree
## Prompt 18.10 gate PARTIAL naming
## VERIFY-30.8-job-material-names. Fixture-only staged
## dictionaries (6.14 contract cited): generic job claimed
## with ordinary and protected material, substitution
## mid-job, then cancel; cleanup asserted. No play world,
## save, gamelog, legends or records touched.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/job_material_naming.gd")
	if not O.validate().is_empty():
		fails += 1; print("validate ", O.validate())
	var job := {"id": 1810, "display_name": "make crafts",
		"material_class": "generic_reaction"}
	# Before claim: generic, no material precision claimed.
	var before: Dictionary = O.name_before(job)
	if before["name"] != "make crafts":
		fails += 1; print("before ", before)
	# Ordinary claim gains exact material at claim, no marker.
	var granite := {"name": "granite", "state": "claimed",
		"provenance": "stockpile 1"}
	var ord_claim: Dictionary = O.name_after_claim(job, granite)
	if ord_claim["name"] != "make crafts (granite)" \
			or bool(ord_claim["protected_visible"]):
		fails += 1; print("ordinary claim ", ord_claim)
	# Protected claim distinguishable before consumption.
	var flux := {"name": "flux stone", "state": "claimed",
		"protected": "economic_reserved",
		"provenance": "economic stockpile"}
	var prot: Dictionary = O.name_after_claim(job, flux)
	if not str(prot["name"]).contains("flux stone") \
			or not str(prot["name"]).contains("protected") \
			or not bool(prot["protected_visible"]):
		fails += 1; print("protected claim ", prot)
	if not bool(O.can_consume(job, flux)["allowed"]):
		fails += 1; print("visible protected refused")
	# Negative: protected under suppressed visibility refused.
	var hidden := job.duplicate()
	hidden["suppress_visibility"] = true
	if bool(O.can_consume(hidden, flux)["allowed"]):
		fails += 1; print("hidden protected allowed")
	# Substitution renames to substitute, old name gone.
	var sub: Dictionary = O.substitute(job, flux, granite, "allowed")
	if not bool(sub["applied"]) \
			or sub["name"] != "make crafts (granite)":
		fails += 1; print("substitution ", sub)
	# Refused substitution keeps original exact name.
	var ref: Dictionary = O.substitute(job, flux, granite, "refused")
	if bool(ref["applied"]) \
			or not str(ref["name"]).contains("flux stone"):
		fails += 1; print("refused substitution ", ref)
	# Category and exact classes print their before forms.
	var cat_job := {"display_name": "make crafts",
		"material_class": "category_reaction",
		"material_category": "stone"}
	if O.name_before(cat_job)["name"] != "make crafts (stone)":
		fails += 1; print("category before")
	var exact_job := {"display_name": "make crafts",
		"material_class": "exact_material_job",
		"specified_material": "marble"}
	if O.name_before(exact_job)["name"] != "make crafts (marble)":
		fails += 1; print("exact before")
	# Cancel: protected material named, ordinary generic.
	var cancel_prot: Dictionary = O.cancellation_text(job, flux)
	if not bool(cancel_prot["material_named"]) \
			or not str(cancel_prot["text"]).contains("flux stone"):
		fails += 1; print("cancel protected ", cancel_prot)
	var cancel_ord: Dictionary = O.cancellation_text(job, granite)
	if bool(cancel_ord["material_named"]):
		fails += 1; print("cancel ordinary ", cancel_ord)
	# Full tuple on every act.
	for act in [before, ord_claim, prot, sub, cancel_prot]:
		for k in ["input_material_state", "transformation_consumer",
				"exactness_verdict", "retained_facts",
				"byproduct_waste", "provenance"]:
			if str((act["tuple"] as Dictionary).get(k, "")).is_empty():
				fails += 1; print("tuple missing ", k)
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-30.8-job-material-names") != 1:
		fails += 1; print("register count")
	# Cleanup: fixture dictionaries only.
	job.clear(); granite.clear(); flux.clear()
	before.clear(); prot.clear(); sub.clear()
	if not job.is_empty() or not flux.is_empty():
		fails += 1; print("cleanup")
	print("verify_prompt_18_10_gate ",
		"PASS PARTIAL" if fails == 0 else "FAIL", " fails=", fails)
	quit(0 if fails == 0 else 1)
