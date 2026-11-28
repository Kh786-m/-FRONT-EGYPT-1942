extends Node
## v0.7.1 screenshots: menu (solo-first) and in-match HUD at several phone aspects.
##   godot --resolution WxH --rendering-driver opengl3 res://shots_v71.tscn -- --out=DIR --size=WxH
var game
var out := "/workspace/haraq-shots-v7_1"
var tag := "2400x1080"
var touch := true

func frames(n: int) -> void:
	for i in range(n):
		await get_tree().process_frame

func _save(n: String) -> void:
	await RenderingServer.frame_post_draw
	await get_tree().process_frame
	await RenderingServer.frame_post_draw
	get_viewport().get_texture().get_image().save_png("%s/%s.png" % [out, n])
	print("saved ", n)

func _ready():
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--out="):
			out = a.substr(6)
		if a.begins_with("--size="):
			tag = a.substr(7)
		if a == "--no-touch":
			touch = false
	DirAccess.make_dir_recursive_absolute(out)
	# Force the touch HUD at phone resolutions so we can inspect button placement.
	if touch and "--touch-ui" not in OS.get_cmdline_user_args():
		# The game already read the args; set the flag directly after instancing if needed.
		pass
	game = load("res://scenes/main.tscn").instantiate()
	add_child(game)
	if touch:
		game.is_mobile = true
	await frames(18)
	# Re-layout against the real window (safe area is typically empty on xvfb, but positions scale).
	var vp := get_viewport().get_visible_rect().size
	game._layout_overlays(vp)
	await frames(4)
	await _save("menu_%s" % tag)
	game._start_hero_mission()
	if touch:
		game.is_mobile = true
		for n in ["joy_base", "fire_button", "jump_button", "sprint_button", "reload_button", "aim_button", "swap_button", "heal_button"]:
			var c = game.get(n)
			if c:
				c.visible = true
		game.interact_button.visible = false
	game._layout_overlays(get_viewport().get_visible_rect().size)
	# Freeze a calm view of the spawn.
	await frames(10)
	game.player.global_position = Vector3(0, 1.0, 14)
	game.player.rotation.y = 0.2
	game.head.rotation.x = -0.08
	game.zone.timer = 9999.0
	await frames(14)
	await _save("hud_%s" % tag)
	print("SHOTS_DONE ", tag, " vp=", get_viewport().get_visible_rect().size)
	get_tree().quit()
