extends Area2D

@onready var anim = $AnimatedSprite2D
@onready var collision = $CollisionShape2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		collect()

func collect() -> void:
	Manager.coins += 1
	collision.set_deferred("disabled", true)
	Manager.level_coins = max(0, Manager.level_coins -1)
	save.call_deferred()
	queue_free()

func save() -> void:
	await Manager.save_player_data()
