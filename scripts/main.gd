extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Manager.level == 4:
		Manager.health = 20 
		Manager.level = Manager.last_level
	var new_path = "res://scenes/level%d.tscn"%Manager.level
	var new_level = load(new_path)
	print(new_path)
	var new_node = new_level.instantiate()
	add_child(new_node)
func _process(delta: float) -> void:
	pass
