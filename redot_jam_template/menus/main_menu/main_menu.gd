extends MarginContainer

@export var gameScene: PackedScene

@onready var playButton: Button = %PlayButton
@onready var quitButton: Button = %QuitButton

func _ready() -> void:
	_hide_quit_button()
	playButton.pressed.connect(_on_play_pressed)
	quitButton.pressed.connect(_on_quit_pressed)
	playButton.grab_focus()


func _on_play_pressed() -> void:
	if gameScene == null:
		push_error("There is no Game Scene!")
		return
	
	var gameSceneName = gameScene.resource_path
	
	get_tree().change_scene_to_file(gameSceneName)


func _on_quit_pressed() -> void:
	get_tree().quit()


func _hide_quit_button() -> void:
	if OS.has_feature("web"):
		quitButton.hide()
