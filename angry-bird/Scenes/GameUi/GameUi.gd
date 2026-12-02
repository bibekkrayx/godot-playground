extends Control

@onready var v_box_container: VBoxContainer = $VBoxContainer
@onready var music: AudioStreamPlayer2D = $Music
@onready var level_label: Label = $MC/VB/Level
@onready var attempts_level: Label = $MC/VB/AttemptsLevel

const MAIN = preload("uid://dmois1g6vsl20")

var _total_cups: int = 0
var _current_cups: int = 0
var _attemps: int = 0
var _level_completed: bool = false

func _ready() -> void:
	get_tree().paused = false
	_total_cups = get_tree().get_nodes_in_group(Cup.GROUP_NAME).size()
	SignalHub.on_cup_destroyed.connect(on_cup_destroyed)
	SignalHub.on_attempt_made.connect(on_attempts_made)
	_update_level_label()
	_update_attempts_label()

func _update_level_label() -> void:
	level_label.text = "Level %02d" % ScoreManager.level_selected

func on_attempts_made() -> void:
	_attemps += 1
	_update_attempts_label()

func _update_attempts_label() -> void:
	attempts_level.text = "Attempts %d" % _attemps

func on_cup_destroyed() -> void:
	_current_cups += 1
	if _current_cups >= _total_cups:
		complete_level()

func complete_level() -> void:
	if _level_completed:
		return
	_level_completed = true
	v_box_container.show()
	music.play()
	# Fewer attempts is better, ScoreManager keeps the lowest score.
	ScoreManager.set_score_for_current_level(_attemps)
	get_tree().paused = true

func _unhandled_key_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		get_viewport().set_input_as_handled()
		return_to_main()

func return_to_main() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_packed(MAIN)
