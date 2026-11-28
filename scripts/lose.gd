extends Node2D
@onready var play: Button = $play

func _ready() -> void:
	play.disabled = false
func _on_play_pressed() -> void:
	print("click")
	await Manager.restart_game()
	play.disabled = true
