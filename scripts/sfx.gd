extends Node


# sound, volume
const SOUNDS = {
	"walking": [preload("res://Assets/sfx/walking.wav"), -5.0],
	"land": [preload("res://Assets/sfx/fall.wav"), -5.0],
	"crate_fall": [preload("res://Assets/sfx/crate_fall.wav"), 5.0],
	"crate_push": [preload("res://Assets/sfx/crate_push.wav"), 7.0], # recorded super quiet
	"lever": [preload("res://Assets/sfx/lever.wav"), -4.0],
}

var players := {}


func _ready() -> void:
	for sound in SOUNDS:
		var player := AudioStreamPlayer.new()
		player.stream = SOUNDS[sound][0]
		player.volume_db = SOUNDS[sound][1]
		player.max_polyphony = 3
		add_child(player)
		players[sound] = player


func play(sound: String) -> void:
	players[sound].play()


# call every frame
func keep(sound: String) -> void:
	if not players[sound].playing:
		players[sound].play()
