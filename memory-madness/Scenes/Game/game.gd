class_name Game

extends Control

const MEMORY_TILE = preload("uid://dqokldfdd0jlc")
const MATCH_SOUND = preload("res://Assets/sounds/sfx_sounds_powerup12.wav")
const MISS_SOUND = preload("res://Assets/sounds/sfx_sounds_impact7.wav")
const COMPLETION_SOUND = preload("res://Assets/sounds/sfx_sounds_fanfare3.wav")

@onready var grid_container: GridContainer = $HB/GridContainer
@onready var scorer: Scorer = $Scorer
@onready var move_label: Label = $HB/VBoxContainer/HBMoves/MoveScoreLabel
@onready var pair_label: Label = $HB/VBoxContainer/HBPair/PairScoreLabel
@onready var exit_button: TextureButton = $HB/VBoxContainer/ExitButton
@onready var results: ColorRect = $Results
@onready var final_moves: Label = %FinalMoves
@onready var final_pairs: Label = %FinalPairs
@onready var replay_button: Button = %ReplayButton
@onready var music: AudioStreamPlayer = $Music
@onready var reveal_sound: AudioStreamPlayer = $RevealSound
@onready var result_sound: AudioStreamPlayer = $ResultSound

var _level: LevelSetting
var _results_tween: Tween


func _ready() -> void:
	SignalHub.on_level_selected.connect(add_tile)
	scorer.progress_changed.connect(_update_progress)
	scorer.tile_revealed.connect(_play_reveal_sound)
	scorer.pair_resolved.connect(_on_pair_resolved)


func add_tile(level_selected: LevelSetting) -> void:
	_clear_round()
	_level = level_selected

	var selector := LevelDataSelector.new()
	var selected_images := selector.get_image_for_selected_level(_level)
	var frame_image := ImageManager.get_random_frame_image()

	grid_container.columns = _level.cols
	for image in selected_images:
		var tile: MemoryTile = MEMORY_TILE.instantiate()
		grid_container.add_child(tile)
		tile.setup(image, frame_image)

	scorer.start_round(_level.target_pairs)
	music.play()


func _update_progress(moves: int, matched_pairs: int, target_pairs: int) -> void:
	move_label.text = str(moves)
	pair_label.text = "%d/%d" % [matched_pairs, target_pairs]
	final_moves.text = "Moves  %d" % moves
	final_pairs.text = "Pairs  %s" % pair_label.text


func _play_reveal_sound() -> void:
	reveal_sound.play()


func _on_pair_resolved(matched: bool, completed: bool) -> void:
	if completed:
		music.stop()
		exit_button.disabled = true
		_results_tween = create_tween()
		_results_tween.tween_interval(MemoryTile.MATCH_ANIMATION_DURATION)
		_results_tween.tween_callback(_show_results)
		result_sound.stream = COMPLETION_SOUND
	elif matched:
		result_sound.stream = MATCH_SOUND
	else:
		result_sound.stream = MISS_SOUND
	result_sound.play()


func _show_results() -> void:
	results.show()
	replay_button.grab_focus()


func _clear_round() -> void:
	if _results_tween != null:
		_results_tween.kill()
		_results_tween = null
	scorer.end_round()
	music.stop()
	reveal_sound.stop()
	result_sound.stop()
	results.hide()
	exit_button.disabled = false
	for tile in grid_container.get_children():
		grid_container.remove_child(tile)
		tile.queue_free()


func _on_replay_button_pressed() -> void:
	add_tile(_level)
	if grid_container.get_child_count() > 0:
		grid_container.get_child(0).grab_focus()


func _on_exit_button_pressed() -> void:
	_clear_round()
	SignalHub.emit_on_game_exit_pressed()
