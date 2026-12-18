extends SceneTree
func _init():
	var M=load("res://scripts/manifest_record.gd"); var f=0
	var ck=func(c,n):
		if not c: printerr("FAIL ",n)
		return 0 if c else 1
	f+=ck.call(M.BATCH.size()==30 and M.BATCH[0]=="2.2" and M.BATCH[29]=="11.3","batch 30 order ends")
	f+=ck.call(M.validate(M.BATCH).is_empty(),"validate clean")
	var perm=M.BATCH.duplicate(); perm.erase("6.10"); perm.insert(0,"6.10")
	# consumer-before-owner edge: 2.4 not in batch, use synthetic order with edge pair
	f+=ck.call(not M.validate(["6.10","2.4"]).is_empty(),"permuted/order gate fails")
	f+=ck.call(M.validate(M.BATCH,[{"prompt":"x","class":"nice-to-have","batch_size":31}]).size()>=2,"admission nonqual+overcap named")
	var rows=M.rows(); f+=ck.call(rows.size()==30,"rows 30")
	for r in rows: f+=ck.call(r.id=="VRF-13.6-manifest-"+r.prompt and r.owner==r.prompt and r.deadline.contains("14") and r.rng!="" and r.time!="","row "+r.prompt)
	f+=ck.call(rows[2].rng.contains("42.11") and rows[5].time.contains("batch-timing"),"rng/time worked examples")
	f+=ck.call(M.recovery("duplicate").contains("do not resend") and M.recovery("skip").contains("late-insert") and M.recovery("failure").contains("fix-it"),"queue truth recovery")
	f+=ck.call(M.CAPTURE.contains("elapsed") and M.REGISTER_BUDGET.budget_rows==31,"capture/budget")
	var reg=FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for p in M.BATCH: f+=ck.call(reg.count("ID: VRF-13.6-manifest-"+p+"\n")==1,"reg "+p)
	f+=ck.call(reg.count("ID: VRF-13.6-batch-timing\n")==1,"reg batch-timing")
	print("PROMPT_13_6_GATE ","PASS" if f==0 else "FAIL"," PARTIAL carried=346 discharged=0 fails=",f)
	quit(0 if f==0 else 1)
