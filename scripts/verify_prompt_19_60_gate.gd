extends SceneTree
## Prompt 19.60 gate PARTIAL naming
## VERIFY-44.02-19-60-symmetry (template 70.39).
## Doctor/patient one-way care with obligations,
## hospital entry/exit asymmetry per class,
## mirrored left/right injuries healing and
## rendering identically, sign convention per view;
## reciprocal, one-way, asymmetric, mirrored and
## sign-flipped forms as negative controls.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/" +
		"patient_symmetry_forms.gd")
	var rows: Array = O.census()
	# 5 surfaces x 4 direction forms.
	if rows.size() != 20:
		fails += 1
		print("FAIL census ", rows.size())
	var impossible := 0
	var forms := {}
	for r in rows:
		for k in ["subject_host", "surface",
				"direction_form",
				"subject_surface_class",
				"diagnoser_identity",
				"treater_identity",
				"patient_identity",
				"body_part_side", "sign_convention",
				"placement_side",
				"forward_rule", "reverse_rule",
				"back_reference_forward",
				"back_reference_reverse",
				"rendering_forward_side",
				"rendering_reverse_side",
				"reciprocal_obligation",
				"entry_permission", "exit_permission",
				"persistence_save_load_retire_mode",
				"feedback_surface", "verify_id",
				"interim_label"]:
			if str(r.get(k, "")) == "":
				fails += 1
				print("FAIL tuple ", k, " ",
					r["surface"], " ",
					r["direction_form"])
		if str(r["impossible"]) != "":
			impossible += 1
		forms[str(r["direction_form"])] = true
	if impossible != 7:
		fails += 1
		print("FAIL impossible count ", impossible)
	for f in ["two_way_reciprocal", "one_way",
			"asymmetric_cost_visibility_access",
			"mirrored_equivalent"]:
		if not forms.has(f):
			fails += 1
			print("FAIL form missing ", f)
	if O.HAZARDS.size() != 4:
		fails += 1
		print("FAIL hazards")

	# Diagnosis/treatment one-way; reverse and self
	# refused; obligations are not a capability.
	var d: Dictionary = O.diagnose(5, 7)
	if not d["ok"] or d["patient_can_diagnose_in_return"]:
		fails += 1
		print("FAIL diagnose forward ", d)
	if O.diagnose(7, 5, true)["ok"]:
		fails += 1
		print("FAIL reciprocal diagnosis accepted")
	if O.diagnose(7, 7)["ok"]:
		fails += 1
		print("FAIL self diagnosis accepted")
	var t: Dictionary = O.treat(5, 7, "dressing")
	if not t["ok"] or t["patient_can_treat_in_return"] \
			or t["obligations"].size() != 4:
		fails += 1
		print("FAIL treat forward ", t)
	if O.treat(7, 5, "dressing", true)["ok"]:
		fails += 1
		print("FAIL reciprocal treatment accepted")
	if O.treat(5, 7, "")["ok"]:
		fails += 1
		print("FAIL unknown kind accepted")

	# Hospital access: carried in, walking out;
	# restricted exit refused until discharge;
	# re-entry after discharge needs readmission;
	# other classes priced separately.
	var ein: Dictionary = O.access(
		"patient", "entry", true)
	if not ein["ok"] or not ein["carried"]:
		fails += 1
		print("FAIL carried entry ", ein)
	var eout: Dictionary = O.access(
		"patient", "exit")
	if not eout["ok"] or eout["carried"] or \
			int(eout["cost"]) == int(ein["cost"]):
		fails += 1
		print("FAIL asymmetric exit ", eout)
	if O.access("patient", "exit", false,
			false, true)["ok"]:
		fails += 1
		print("FAIL restricted exit accepted")
	if not O.access("patient", "exit", false,
			true, true)["ok"]:
		fails += 1
		print("FAIL discharged exit refused")
	if O.access("patient", "entry", false,
			true)["ok"]:
		fails += 1
		print("FAIL re-entry without readmission")
	for cls in ["treater", "visitor", "hauler"]:
		if not O.access(cls, "entry")["ok"] or \
				not O.access(cls, "exit")["ok"]:
			fails += 1
			print("FAIL class access ", cls)
	if O.access("ghost", "entry")["ok"] or \
			O.access("patient", "sideways")["ok"]:
		fails += 1
		print("FAIL unknown access accepted")

	# Mirrored injuries: identical healing, side
	# word and sign flip together, splint follows
	# wound, crutch opposite; mirror twice restores.
	var left: Dictionary = O.injury("left", "arm", 3)
	var right: Dictionary = O.mirror_injury(left)
	if right["side"] != "right" or \
			int(right["sign"]) != 1 or \
			int(right["heal_ticks"]) != \
				int(left["heal_ticks"]) or \
			right["splint_side"] != "right" or \
			right["crutch_side"] != "left" or \
			right["wording"] != "right arm":
		fails += 1
		print("FAIL mirror injury ", right)
	var back: Dictionary = O.mirror_injury(right)
	if back["side"] != "left" or \
			back["wording"] != "left arm" or \
			int(back["sign"]) != -1:
		fails += 1
		print("FAIL double mirror ", back)
	if O.injury("middle", "arm", 1)["ok"]:
		fails += 1
		print("FAIL unknown side accepted")

	# Sign convention per view: patient/map keep
	# anatomical sign, treater facing flips sign,
	# side word never changes.
	if int(O.view_sign(left, "patient")["sign"]) != -1 \
			or int(O.view_sign(left, "map")["sign"]) \
				!= -1 \
			or int(O.view_sign(left, "treater")["sign"]) \
				!= 1 \
			or O.view_sign(left, "treater")["side"] \
				!= "left":
		fails += 1
		print("FAIL view sign")
	if O.view_sign(left, "ceiling")["ok"]:
		fails += 1
		print("FAIL unknown view accepted")

	# Break events sever both directions, side
	# survives; unknown event refused; save/load
	# preserves side and sign exactly.
	var rel := {"forward_ref": true,
		"reverse_ref": false, "side": "left",
		"sign": -1, "broken": ""}
	for ev in ["discharge", "death", "treater_loss",
			"zone_deletion"]:
		var br: Dictionary = O.break_relation(rel, ev)
		if not br["ok"] or \
				br["state"]["forward_ref"] or \
				br["state"]["side"] != "left":
			fails += 1
			print("FAIL break ", ev)
	if O.break_relation(rel, "escape")["ok"]:
		fails += 1
		print("FAIL unknown break accepted")
	var loaded: Dictionary = O.save_load(left)
	if loaded.get("side", "") != "left" or \
			int(loaded.get("sign", 0)) != -1 or \
			loaded.get("wording", "") != "left arm":
		fails += 1
		print("FAIL save/load side ", loaded)

	print("verify_prompt_19_60_gate ",
		"PASS PARTIAL" if fails == 0 else "FAIL",
		" fails=", fails, " census=", rows.size())
	quit(1 if fails > 0 else 0)
