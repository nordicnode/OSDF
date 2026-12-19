extends SceneTree
## Prompt 19.40 gate PARTIAL naming VERIFY-37.13-identity
## (and template owner 70.29). Check scenario: patients
## under active treatment with reservations and records
## are transformed, amputated, killed, ghosted and raised
## in turn, with a namesake patient and a severed part
## crafted into a product; job, reservation, record and
## screen-row fates asserted at every stage, never a
## single undisturbed happy path alone.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/health_patient_identity.gd")
	if not O.validate().is_empty():
		fails += 1; print("validate ", O.validate())
	if O.census().size() != 24:
		fails += 1; print("census ", O.census().size())
	var t: Dictionary = O.tuple_for("death",
		"diagnosis_record")
	for k in ["entity_class", "identity_key_form",
			"transition", "heir_rule", "reference_class",
			"target_before", "fate", "id_reuse_epoch",
			"stale_presentation", "verify_row", "label",
			"template_owner", "surface"]:
		if str(t.get(k, "")) == "":
			fails += 1; print("tuple missing ", k)
	if str(t["fate"]) != "tombstone" \
			or str(t["verify_row"]) != \
				"VERIFY-37.13-identity" \
			or str(t["template_owner"]) != "70.29":
		fails += 1; print("death record row ", t)
	# Impossible combinations print as impossible.
	for pair in [["ghosthood", "treatment_job"],
			["ghosthood", "health_row_selection"],
			["undead_raising", "supply_reservation"],
			["part_consumption_crafting",
				"treatment_job"],
			["part_consumption_crafting",
				"health_row_selection"]]:
		if not bool(O.tuple_for(pair[0], pair[1])[
				"impossible"]):
			fails += 1; print("not impossible ", pair)
	if not O.tuple_for("nope", "treatment_job").is_empty() \
			or not O.tuple_for("death", "nope").is_empty():
		fails += 1; print("unknown not refused")
	# Hazards printed and ruled repaired, interim labelled.
	if O.HAZARDS.size() != 3:
		fails += 1; print("hazards ", O.HAZARDS.size())
	for h in O.HAZARDS:
		if str(h[1]) != "repaired":
			fails += 1; print("hazard ruling ", h)

	# Patient 7 "Urist" with arm 70 and leg 71 under
	# treatment; namesake patient 8 also "Urist".
	var p7: Dictionary = O.new_episode(7, "Urist", [
		{"part_id": 70, "name": "left arm"},
		{"part_id": 71, "name": "right leg"}])
	var p8: Dictionary = O.new_episode(8, "Urist", [
		{"part_id": 80, "name": "left arm"}])
	if not bool(O.add_treatment(p7, 700, 70, 7000)["ok"]) \
			or not bool(O.add_treatment(p7, 701, 71,
				7001)["ok"]) \
			or not bool(O.add_treatment(p8, 800, 80,
				8000)["ok"]):
		fails += 1; print("add treatment")
	# Namesake negative control: ID alone resolves.
	if int(O.resolve_patient([p8, p7], 7)["person_id"]) \
			!= 7 or not O.resolve_patient([p7, p8],
				99).is_empty():
		fails += 1; print("namesake resolution")

	# Transformation: jobs cancel, reservations released
	# exactly once, record and row follow marked.
	var r: Dictionary = O.apply_transition(p7,
		"transformation")
	if not bool(r["ok"]) \
			or str(r["outcomes"]["treatment_job"]) != \
				"cancel with notice" \
			or str(r["outcomes"]["diagnosis_record"]) != \
				"follow person":
		fails += 1; print("transform outcomes ", r)
	for job in p7["jobs"]:
		if str(job["status"]) != "cancelled":
			fails += 1; print("transform job ", job)
	for res in p7["reservations"]:
		if str(res["status"]) != "released" \
				or int(res["releases"]) != 1:
			fails += 1; print("transform res ", res)
	if not O.record_treatable(p7) \
			or str(p7["record"]["marker"]) != \
				"transformed" \
			or not O.row_selectable(p7) \
			or str(p7["row"]["marker"]) != "transformed":
		fails += 1; print("transform record/row")
	# Namesake untouched by the transformation.
	if str(p8["jobs"][0]["status"]) != "queued" \
			or str(p8["status"]) != "living":
		fails += 1; print("namesake disturbed")

	# Revert, re-treat both parts, then amputate the arm:
	# only the arm job cancels; leg treatment follows.
	O.apply_transition(p7, "transformation")
	O.add_treatment(p7, 702, 70, 7002)
	O.add_treatment(p7, 703, 71, 7003)
	r = O.apply_transition(p7, "amputation",
		{"part_id": 70, "item_id": 90070})
	if not bool(r["ok"]):
		fails += 1; print("amputate ", r)
	var job_by_id: Dictionary = {}
	for job in p7["jobs"]:
		job_by_id[int(job["job_id"])] = job
	if str(job_by_id[702]["status"]) != "cancelled" \
			or str(job_by_id[703]["status"]) != "queued":
		fails += 1; print("amputation jobs ", job_by_id)
	var res_by_id: Dictionary = {}
	for res in p7["reservations"]:
		res_by_id[int(res["reservation_id"])] = res
	if int(res_by_id[7002]["releases"]) != 1 \
			or str(res_by_id[7003]["status"]) != \
				"reserved":
		fails += 1; print("amputation reservations")
	if not O.record_treatable(p7) or not O.row_selectable(p7):
		fails += 1; print("amputation record/row")
	# Severed part is an item, never treatable, and its
	# references never resolve to the person.
	if bool(O.add_treatment(p7, 704, 70, 7004)["ok"]):
		fails += 1; print("severed part treatable")
	var chain: Array = O.lineage_chain(p7, 70)
	if chain.size() != 2 \
			or str(chain[1]["identity"]) != \
				"forks to successor" \
			or int(chain[1]["item_id"]) != 90070:
		fails += 1; print("lineage ", chain)
	# Craft the part into a product: provenance follows
	# the part-item; record and row unchanged.
	r = O.apply_transition(p7, "part_consumption_crafting",
		{"part_id": 70, "product_id": 99070,
			"product_name": "bone amulet"})
	chain = O.lineage_chain(p7, 70)
	if not bool(r["ok"]) or chain.size() != 3 \
			or str(chain[2]["identity"]) != \
				"continues as provenance" \
			or not O.record_treatable(p7) \
			or str(job_by_id[703]["status"]) != "queued":
		fails += 1; print("crafting ", r, " ", chain)
	if bool(O.apply_transition(p7,
			"part_consumption_crafting",
			{"part_id": 70})["ok"]):
		fails += 1; print("double crafting allowed")

	# Death: remaining job cancels, its reservation
	# releases exactly once, record tombstones, row gone,
	# selection cleared and never lands on the namesake.
	r = O.apply_transition(p7, "death")
	if not bool(r["ok"]) \
			or str(job_by_id[703]["status"]) != \
				"cancelled" \
			or int(res_by_id[7003]["releases"]) != 1 \
			or str(p7["record"]["status"]) != "tombstone" \
			or O.record_treatable(p7) \
			or O.row_selectable(p7) \
			or int(p7["selection_person_id"]) != 0:
		fails += 1; print("death ", r, " ", p7["record"])
	if bool(O.add_treatment(p7, 705, 71, 7005)["ok"]):
		fails += 1; print("corpse treatable")
	# Tombstoned record stays addressable for history.
	if int(O.resolve_patient([p8, p7], 7)["record"][
			"person_id"]) != 7:
		fails += 1; print("tombstone not addressable")

	# Ghosthood: nothing resumes, nothing releases again.
	r = O.apply_transition(p7, "ghosthood")
	if not bool(r["ok"]) or O.record_treatable(p7) \
			or O.row_selectable(p7) \
			or int(res_by_id[7003]["releases"]) != 1 \
			or bool(O.add_treatment(p7, 706, 71,
				7006)["ok"]):
		fails += 1; print("ghosthood ", r)
	# A ghost cannot be raised; the corpse path is a
	# separate patient. Patient 9 dies and is raised:
	# successor epoch, record tombstone stands, no row,
	# reservation released exactly once across the whole
	# episode.
	if bool(O.apply_transition(p7, "undead_raising")["ok"]):
		fails += 1; print("ghost raised")
	var p9: Dictionary = O.new_episode(9, "Dodok", [
		{"part_id": 90, "name": "head"}])
	O.add_treatment(p9, 900, 90, 9000)
	O.apply_transition(p9, "death")
	r = O.apply_transition(p9, "undead_raising")
	if not bool(r["ok"]) or int(p9["epoch"]) != 2 \
			or int(p9["record"]["epoch"]) != 1 \
			or str(p9["record"]["status"]) != "tombstone" \
			or O.record_treatable(p9) \
			or O.row_selectable(p9) \
			or int(p9["reservations"][0]["releases"]) != 1 \
			or bool(O.add_treatment(p9, 901, 90,
				9001)["ok"]):
		fails += 1; print("undead raising ", r, " ", p9)
	# Composed episode: no reference duplicated onto both
	# person and part, none stranded without a fate --
	# every job terminal, every reservation released once.
	for p in [p7, p9]:
		for job in p["jobs"]:
			if str(job["status"]) == "queued":
				fails += 1; print("stranded job ", job)
		for res in p["reservations"]:
			if int(res["releases"]) != 1:
				fails += 1; print("reservation fate ", res)
	# Wiring: health_screen delegates identity here.
	var H = load("res://scripts/health_screen.gd")
	var wired: Dictionary = H.patient_identity_census()
	if int(wired.get("rows", 0)) != 24 \
			or str(wired.get("verify_row", "")) != \
				"VERIFY-37.13-identity":
		fails += 1; print("health_screen wiring ", wired)
	# Register row entered exactly once.
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-37.13-identity") != 1:
		fails += 1; print("register row count ",
			reg.count("ID: VERIFY-37.13-identity"))
	if fails == 0:
		print("verify_prompt_19_40_gate PASS PARTIAL fails=0")
	else:
		print("verify_prompt_19_40_gate FAIL fails=", fails)
	quit(1 if fails > 0 else 0)
