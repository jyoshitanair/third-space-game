extends Node2D

signal go_to_login

@onready var username: TextEdit = %Username
@onready var password: TextEdit = %Password
@onready var validation_label: Label = %ValidationLabel
func check_user_name() -> bool: 
	var regex = RegEx.new()
	regex.compile("^[a-zA-Z0-9_]{3,16}$")
	return regex.search(username.text.strip_edges()) != null
func check_password() -> bool: 
	var regex = RegEx.new()
	regex.compile("^(?=.*[a-z])(?=.*[A-Z])(?=.*\\d)(?=.*[^A-Za-z0-9])\\S{8,32}$")
	return regex.search(password.text.strip_edges()) != null
func _on_submit_button_pressed() -> void:
	validation_label.text = ""
	var new_user_name = username.text.strip_edges().to_lower()
	if not new_user_name:
		validation_label.text = "Username is required"
		return
	if !check_user_name(): 
		validation_label.text = "Username has to be 3-16 characters with only letters, numbers,and underscores"
		return
	if not password.text:
		validation_label.text = "Password is required"
		return
	if !check_password():
		validation_label.text = "Password must be 8-32 characters. 1+ lowercase, 1+ uppercase, 1+ number, and 1+ special characters, and no spaces"
		return
	var res := await Talo.player_auth.register(new_user_name, password.text, "", false)
	if not res.success:
		match res.error.code:
			TaloPlayerAuthError.ErrorCode.IDENTIFIER_TAKEN:
				validation_label.text = "Username is already taken"
			TaloPlayerAuthError.ErrorCode.INVALID_EMAIL:
				validation_label.text = "Invalid email address"
			_:
				validation_label.text = res.error.message
	else:
		get_tree().change_scene_to_file("res://addons/talo/samples/authentication/states/login.tscn")

func _on_login_pressed() -> void:
	get_tree().change_scene_to_file("res://addons/talo/samples/authentication/states/login.tscn")
