extends Control

@onready var main: Control = $Main
@onready var game: Game = $Game
@onready var menu_music: AudioStreamPlayer = $MenuMusic


func _ready() -> void:
	SignalHub.on_level_selected.connect(on_level_selected)
	SignalHub.on_game_exit_pressed.connect(on_game_exit_pressed)
	on_game_exit_pressed()


func show_game(show_board: bool) -> void:
	game.visible = show_board
	main.visible = not show_board


func on_game_exit_pressed() -> void:
	show_game(false)
	menu_music.play()


func on_level_selected(_level_selected: LevelSetting) -> void:
	menu_music.stop()
	show_game(true)
