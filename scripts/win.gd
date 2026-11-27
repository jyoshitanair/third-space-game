extends Node2D
@onready var label_2: Label = $Label2
@onready var label_3: Label = $Label3


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	label_2.text = "with a whole %d seconds left!"%Manager.health
	label_3.text = "and %d seconds of bonus time!"%Manager.adds
