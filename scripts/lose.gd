extends Node2D

func _on_play_pressed() -> void:
	print("click")
	await Manager.restart_game()
