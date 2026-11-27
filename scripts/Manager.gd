extends Node
##STUFF TO PUSH TO TALO!
var level = 1
var health = 100
var coins: int = 0
var pet = false
var level_coins = 0
var pet_enabled = false
var realcoins = 0
var adds = 0
var last_level = 0 
##OTHER STUFF
var first = true
var paused = false
var volume = 10
var on = true
var namey = ""
##music
var music
##MOOSIC
var tracks = {
	"vocaloid": preload("res://assets/music/chrisdjyogi-vocaloid-electroswing-noir-creepy-alt-pop-439236.mp3"),
	"water": preload("res://assets/music/kontraa-water-afro-pop-music-445661.mp3"),
	"normal": preload("res://assets/music/normal.ogg"),
	"underwater": preload("res://assets/music/igorovsyannykov-underwater-audiopanther-311437.mp3"),
	"loop": preload("res://assets/music/loop.ogg"),
}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	call_deferred("_talo_setup")
	music = AudioStreamPlayer.new()
	add_child(music)
	music.autoplay = false
	_change_music("normal")
	music.play()
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	music.volume_db = volume
	if !music.playing and music:
		music.play()
	if !on:
		music.stop()
func _talo_setup() -> void: 
	Talo.settings.access_key= Secrets.TALO_PLAYER_API
func _change_music(track) -> void: 
	if tracks.has(track):
		music.stream = tracks[track]
	else:
		print("where my track at")
func _level_change() -> void: 
	Talo.current_player.set_prop("time", str(get_tree().get_first_node_in_group("timer").time_left))
	Talo.current_player.set_prop("coins", str(coins))
	realcoins = coins
	Talo.current_player.set_prop("level", str(level))
func _pet_got() -> void: 
	pet = true
	Talo.current_player.set_prop("pet", "true")
	Talo.current_player.set_prop("coins", str(coins))
func _pet_equiped(toggled) -> void: 
	Talo.current_player.set_prop("pet_equiped", str(toggled))
	Manager.pet_enabled = toggled
func reset_player_data() -> void: 
	##STUFF TO PUSH TO TALO!
	level = 1
	health = 100
	coins = 0
	pet = false
	level_coins = 0
	pet_enabled = false
	first = true
	paused = false
	volume = 10
	on = true
	namey = ""
	realcoins = 0
func win() -> void: 
	Manager.level = 4 
	_level_change()
func lost() -> void:
	last_level = Manager.level
	Talo.current_player.set_prop("last_level", str(last_level))
	Manager.level = 5
	_level_change()
func restart_game() -> void:
	print("hey")
	adds += 20
	Manager.level = last_level
	Manager.health = 20
	Manager.level_coins = 0
	Manager.paused = false
	Talo.current_player.set_prop("adds", str(adds))
	get_tree().change_scene_to_file("res://scenes/main.tscn")
