extends Node

const DEFAULT_SCORES_PATH: String = "res://Resources/LevelScores.tres"
const SAVE_PATH: String = "user://animals_scores.tres"

var level_selected: int = 1

var _level_scores: LevelScoresResource

func _ready() -> void:
	_level_scores = _load_default_scores()
	load_scores_from_file()

func get_level_best(level: int) -> int:
	return _level_scores.get_level_best(level)

func set_score_for_current_level(score: int) -> void:
	if not _level_scores.try_update_best_score(level_selected, score):
		return
	save_scores_from_file()

## Reads the persisted scores from disk, if a save file exists.
func load_scores_from_file() -> void:
	if not FileAccess.file_exists(SAVE_PATH):
		return

	var saved: Resource = ResourceLoader.load(SAVE_PATH)
	if saved is LevelScoresResource:
		_level_scores = saved
	else:
		push_warning("Could not load scores from %s" % SAVE_PATH)

## Writes the current scores to disk.
func save_scores_from_file() -> void:
	var err: Error = ResourceSaver.save(_level_scores, SAVE_PATH)
	if err != OK:
		push_warning("Could not save scores to %s: %s" % [SAVE_PATH, error_string(err)])

func _load_default_scores() -> LevelScoresResource:
	var defaults: LevelScoresResource = ResourceLoader.load(DEFAULT_SCORES_PATH)
	if defaults != null:
		return defaults
	return LevelScoresResource.new()
