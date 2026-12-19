extends SceneTree
## Frame-exact intro audio schedule gate. Offsets cross-correlated from a
## real 0.47.05 capture (OpenAL wave + 50fps video), 2026-12-18.
func _init() -> void:
	var fails := 0
	var audio = load("res://scripts/retro_audio.gd").new()
	root.add_child(audio)
	await process_frame
	if not audio.has_local_originals():
		print("FAIL local originals missing"); fails += 1
	audio.set_context("intro")
	# baystart fires at t=0 exactly
	if audio._intro_fired.size() != 1 or audio._intro_fired[0][1] != "baystart.ogg":
		print("FAIL t0 ", audio._intro_fired); fails += 1
	# nothing fires early
	audio._intro_tick(1.339)
	if audio._intro_fired.size() != 1: print("FAIL early beyond"); fails += 1
	audio._intro_tick(1.34)
	audio._intro_tick(1.979)
	if audio._intro_fired.size() != 2: print("FAIL beyond/quality timing"); fails += 1
	audio._intro_tick(1.98)
	# overlap: baystart+baybeyond+bayquality all playing at once (not chained)
	var playing := 0
	for p in audio._intro_players:
		if p.playing: playing += 1
	print("overlap playing at 1.98s=", playing)
	if playing < 3: fails += 1
	audio._intro_tick(2.777)
	if audio._intro_fired.size() != 3: print("FAIL early bayend"); fails += 1
	audio._intro_tick(2.778)
	audio._intro_tick(8.359)
	if audio._intro_fired.size() != 4: print("FAIL early DFINTRO"); fails += 1
	audio._intro_tick(8.36)
	audio._intro_tick(26.959)
	if audio._intro_fired.size() != 5: print("FAIL early DFINTROEND"); fails += 1
	audio._intro_tick(26.96)
	var expect := [[0.0,"baystart.ogg"],[1.34,"baybeyond.ogg"],[1.98,"bayquality.ogg"],[2.778,"bayend.ogg"],[8.36,"DFINTRO.ogg"],[26.96,"DFINTROEND.ogg"]]
	if audio._intro_fired.size() != expect.size(): fails += 1
	for i in range(mini(expect.size(), audio._intro_fired.size())):
		if audio._intro_fired[i][0] != expect[i][0] or audio._intro_fired[i][1] != expect[i][1]:
			print("FAIL fired[", i, "]=", audio._intro_fired[i]); fails += 1
	print("fired=", audio._intro_fired)
	# leaving intro (skip/end) stops every intro cue, title song takes over
	audio.set_context("title")
	for p in audio._intro_players:
		if p.playing: print("FAIL intro player still playing on title"); fails += 1
	if audio.current_song() != "song_title.ogg": fails += 1
	print("INTRO AUDIO SYNC GATE ", "PASS" if fails == 0 else "FAIL", " fails=", fails)
	quit(1 if fails else 0)
