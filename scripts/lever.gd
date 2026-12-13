extends Area2D


const HINT_HEIGHT = -36.0

var pulled := false

@onready var sprite: AnimatedSprite2D = $sprite
@onready var hint: Sprite2D = $hint


func _physics_process(_delta: float) -> void:
	var player := player_here()
	hint.visible = player != null
	if hint.visible:
		hint.position.y = HINT_HEIGHT + sin(Time.get_ticks_msec() / 200.0) * 2.0

	if player and Input.is_action_just_pressed("ui_down"):
		pulled = true # works once
		sprite.play("pull")
		Sfx.play("lever")
		player.gravity_off()


func player_here() -> Node2D:
	if pulled:
		return null
	for body in get_overlapping_bodies():
		if body.name == "player" and body.is_side:
			return body
	return null
