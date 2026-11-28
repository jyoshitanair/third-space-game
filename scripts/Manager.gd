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
var music_track = "normal"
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
		music_track = track
	else:
		print("where my track at")

func save_player_data(time_left: Variant = null) -> void:
	if Talo.current_player == null:
		return
	if time_left == null:
		var timer := get_tree().get_first_node_in_group("timer")
		if timer:
			time_left = timer.time_left
	Talo.current_player.set_prop("time", str(int(max(0.0, float(time_left if time_left != null else health)))), false)
	Talo.current_player.set_prop("coins", str(realcoins), false)
	Talo.current_player.set_prop("level", str(level), false)
	Talo.current_player.set_prop("pet", str(pet).to_lower(), false)
	Talo.current_player.set_prop("pet_equiped", str(pet_enabled).to_lower(), false)
	Talo.current_player.set_prop("adds", str(adds), false)
	Talo.current_player.set_prop("last_level", str(last_level), false)
	Talo.current_player.set_prop("volume", str(volume), false)
	Talo.current_player.set_prop("music", str(on).to_lower(), false)
	Talo.current_player.set_prop("music_track", music_track, false)
	await Talo.players.update()

func _level_change() -> void:
	var timer := get_tree().get_first_node_in_group("timer")
	if timer:
		health = int(max(0.0, timer.time_left))
	await save_player_data(health)

func _pet_got() -> void:
	pet = true
	await save_player_data()

func _pet_equiped(toggled) -> void:
	pet_enabled = toggled
	await save_player_data()
func reset_player_data() -> void: 
	##STUFF TO PUSH TO TALO!
	level = 1
	health = 100
	adds = 0
	coins = 0
	pet = false
	level_coins = 0
	pet_enabled = false
	last_level = 0
	first = true
	paused = false
	volume = 10
	on = true
	namey = ""
	music_track = "normal"
	realcoins = 0
	await save_player_data(health)
func win() -> void:
	level = 4
	last_level = 4
	await save_player_data(health)
func lost() -> void:
	last_level = Manager.level
	var timer := get_tree().get_first_node_in_group("timer")
	if timer:
		health = int(max(0.0, timer.time_left))
	Manager.level = 5
	await save_player_data(health)
func restart_game() -> void:
	print("hey")
	adds += 20
	level = last_level if last_level >= 1 else 1
	health = 20
	level_coins = 0
	paused = false
	await save_player_data(20)
	get_tree().change_scene_to_file("res://scenes/main.tscn")
	var level = 1
	coins = realcoins
