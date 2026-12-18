extends SceneTree

func _init() -> void:
	var fails := 0
	var audio = load("res://scripts/retro_audio.gd").new()
	root.add_child(audio)
	await process_frame
	if not audio.has_local_originals():
		print("FAIL local originals missing"); fails += 1
	audio.set_context("intro")
	print("intro song=", audio.current_song(), " playing=", audio.is_music_playing())
	if audio.current_song() != "baystart.ogg": fails += 1
	audio.set_context("title")
	print("title song=", audio.current_song(), " playing=", audio.is_music_playing(), " len=", audio._music_player.stream.get_length() if audio._music_player.stream else -1)
	if audio.current_song() != "song_title.ogg": fails += 1
	audio.set_context("fortress")
	print("game song=", audio.current_song(), " playing=", audio.is_music_playing(), " len=", audio._music_player.stream.get_length() if audio._music_player.stream else -1)
	if audio.current_song() != "song_game.ogg": fails += 1
	audio.play_sfx("pick")
	audio.play_sfx("rubble")
	audio.play_sfx("select")
	var sfx_playing := 0
	for p in audio._sfx_players:
		if p.playing: sfx_playing += 1
	print("sfx playing=", sfx_playing)
	if sfx_playing != 2: fails += 1
	audio.set_music_volume(128, false)
	print("vol128 db=", audio.get_music_volume_db())
	audio.set_music_enabled(false, false)
	if audio.is_music_playing(): fails += 1
	print("AUDIO GATE ", "PASS" if fails == 0 else "FAIL", " fails=", fails)
	quit(1 if fails else 0)
