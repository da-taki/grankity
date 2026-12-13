extends Control


const COG = preload("res://Assets/UI/cog/cog_frames.tres")
const DIM = Color(0.6, 0.58, 0.56)


func _ready() -> void:
	# Anush: button N = level_N
	var level := 1
	for button in $levels.get_children():
		var path := "res://scenes/level_%d.tscn" % level
		if ResourceLoader.exists(path):
			button.pressed.connect(get_tree().change_scene_to_file.bind(path))
		else:
			button.disabled = true
		make_cog(button, level)
		level += 1


# swap button for a cog
func make_cog(button: Button, level: int) -> void:
	button.text = ""
	for style in ["normal", "hover", "pressed", "focus", "disabled"]:
		button.add_theme_stylebox_override(style, StyleBoxEmpty.new())

	var cog := AnimatedSprite2D.new()
	cog.sprite_frames = COG
	cog.animation = "spin"
	cog.position = button.custom_minimum_size / 2
	cog.scale = Vector2(2, 2)
	cog.modulate = DIM
	button.add_child(cog)

	var number := Sprite2D.new()
	number.texture = load("res://Assets/UI/timer/%d.png" % level)
	number.position = cog.position
	button.add_child(number)

	var wake := func():
		cog.modulate = Color.WHITE
		cog.play("spin", 2.0)
	var sleep := func():
		cog.modulate = DIM
		cog.pause()
	button.mouse_entered.connect(wake)
	button.focus_entered.connect(wake)
	button.mouse_exited.connect(sleep)
	button.focus_exited.connect(sleep)
