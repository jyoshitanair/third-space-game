extends CanvasLayer
@onready var texture_button: TextureButton = $Control/Button
@onready var texture_progress_bar: ProgressBar = $Control/TextureProgressBar
@onready var settings: Panel = $Control/settings
@onready var button: Button = $Control/settings/Button
@onready var label: Label = $Control/Label
@onready var lev_1: Sprite2D = $Control/settings/lev_1
@onready var lev_2: Sprite2D = $Control/settings/lev_2
@onready var lev_3: Sprite2D = $Control/settings/lev_3
@onready var option: OptionButton = $Control/settings/OptionButton
@onready var timer: Timer = $Control/Timer
@onready var label_2: Label = $Control/Label2
@onready var shop: Node2D = $Control/shop
var no_img  = preload("res://assets/images/closed-chest.PNG")
var yes_img = preload("res://assets/images/open-chest.PNG")
var levels = [false, false, false, false, false]
var music_array = ["normal","water","underwater","loop","vocaloid"]
var level_sprites
var player
@onready var coins: Label = $Control/coins
# Called when the node enters the scene tree for the first time.
func _ready() -> void: 
	timer.wait_time = Manager.health
	timer.start()
	level_sprites = [lev_1,lev_2,lev_3]
	texture_progress_bar.min_value = 0
	texture_progress_bar.max_value = timer.wait_time
	texture_progress_bar.value = timer.wait_time
	label.text = Manager.namey
	update_ui()
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	label_2.text = "%d sec left"%int(timer.time_left)
	coins.text = "%d coins total \n %d coins left in level %d"%[Manager.coins, Manager.level_coins, Manager.level]
	texture_progress_bar.value = timer.time_left
	if Manager.health <= 0:
		print("player died")
	update_ui()
func update_ui() -> void: 
	if Manager.level >3:
		self.hide()
		return
	var count = Manager.level - 1 #up to level-1
	for i in range(0,count):
		levels[i] = true
		var level = levels[i]
		print(count)
		if level == true: 
			level_sprites[i].texture = yes_img
		else:
			level_sprites[i].texture = no_img
func _on_texture_button_toggled(toggled_on: bool) -> void:
	settings.visible = toggled_on
	get_tree().get_first_node_in_group("player").can_move = !toggled_on
	get_tree().get_first_node_in_group("timer").paused = toggled_on
	option.visible = toggled_on
	Manager.paused = toggled_on 
	print("clicky")
	button.disabled = !toggled_on

func _on_button_pressed() -> void:
	Talo.players.clear_identity()
	await Manager.reset_player_data()
	get_tree().change_scene_to_file("res://scenes/title.tscn")

func _on_check_button_toggled(toggled_on: bool) -> void:
	Manager.on = toggled_on
	save_settings.call_deferred()

func save_settings() -> void:
	await Manager.save_player_data()
func _on_shiop_pressed() -> void:
	shop.show()
	shop.reset()
	timer.paused = true

func _on_option_button_item_selected(index: int) -> void:
	var song = music_array[index]
	Manager._change_music(song)
	save_settings.call_deferred()


func _on_timer_timeout() -> void:
	print("end")
	await Manager.lost()
	player = get_tree().get_first_node_in_group("player")
	if player: 
		player.can_move = false
		player.queue_free()
	get_tree().change_scene_to_file("res://scenes/level5.tscn")
