extends Node2D
@onready var fail: Label = $Node2D/fail
@onready var passer: Label = $Node2D/pass
@onready var pet: TextureButton = $pet/pet
@onready var coins: Label = $Node2D/Label
@onready var alr: Label = $Node2D/alr
@onready var yeah1: CheckButton = $pet/yeah
@onready var coinglitch: Label = $Node2D/coinglitch



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	yeah1.set_pressed_no_signal(Manager.pet_enabled)
	yeah1.disabled = true
	yeah1.hide()
	coinglitch.hide()
	passer.hide()
	fail.hide()
	alr.hide()
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Manager.pet: 
		yeah1.show()
		yeah1.disabled = false
		yeah1.set_pressed_no_signal(Manager.pet_enabled)
	coins.text = str(Manager.coins)

func _on_button_pressed() -> void:
	get_tree().get_first_node_in_group("timer").paused = false
	self.hide()
	reset()

func _on_pet_pressed() -> void:
	#cost 5
	if Manager.pet: 
		alr.show()
		return
	if Manager.realcoins <5:
		coinglitch.show()
		return
	if Manager.coins <5:
		fail.show()
		return
	passer.show()
	Manager.coins -= 5
	Manager.realcoins -= 5 
	await Manager._pet_got()
#pet
func _on_yeah_toggled(toggled_on: bool) -> void:
	Manager._pet_equiped(toggled_on) 
func reset() -> void: 
	yeah1.disabled = true
	yeah1.hide()
	coinglitch.hide()
	passer.hide()
	fail.hide()
	alr.hide()
