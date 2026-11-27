extends Node2D
@onready var noob: Node2D = $Control/noob
@onready var pro: Node2D = $Control/pro
@onready var label: Label = $Control/pro/Label
@onready var i_tink: Label = $Label
@onready var play: Button = $Control/pro/play
@onready var logout: Button = $Control/pro/logout

func _ready() -> void:
	Talo.players.identified.connect(_on_player_identified)
	Talo.player_auth.session_found.connect(_on_verified)
	Talo.player_auth.session_not_found.connect(_on_not_verified)
	# identified signal emitted before the connection were made
	if Talo.current_alias:
		_on_player_identified(Talo.current_alias)
	Talo.player_auth.start_session()
	play.disabled = true
	logout.disabled = true
func _on_verified() -> void: 
	pro.show()
	i_tink.hide()
	print("FOUND")
func _on_not_verified() -> void: 
	noob.show()
	i_tink.hide()
	print("NOT FOUND")
func _on_player_identified(player_alias: TaloPlayerAlias) -> void:
	label.text = "hihi,\n%s?" % player_alias.identifier
	var coins := Talo.current_player.get_prop("coins", "0")
	var level := Talo.current_player.get_prop("level", "1")
	var pet := Talo.current_player.get_prop("pet", "false")
	var pet_equiped := Talo.current_player.get_prop("pet_equiped", "false")
	var health := Talo.current_player.get_prop("time","70")
	Manager.namey = player_alias.identifier
	Manager.coins = int(coins)
	Manager.level = int(level)
	Manager.pet_enabled = pet_equiped == "true"
	Manager.pet = pet == "true"
	Manager.health = int(health)
	Manager.realcoins = int(coins)
	play.disabled = false
	logout.disabled = false
func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://addons/talo/samples/authentication/states/login.tscn")
func _on_button_2_pressed() -> void:
	get_tree().change_scene_to_file("res://addons/talo/samples/authentication/states/register.tscn")


func _on_play_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main.tscn")
func _on_play_2_pressed() -> void:
	Talo.players.clear_identity()
	Manager.reset_player_data()
	get_tree().change_scene_to_file("res://scenes/title.tscn")
	pro.hide()
	noob.show()
