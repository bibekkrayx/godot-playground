class_name LevelScoresResource

extends Resource

const DEFAULT_SCORE: int = 9999

@export var level_scores: Dictionary[int, int] = {}

func get_level_best(level: int) -> int:
	return level_scores.get(level, DEFAULT_SCORE)

## Lower scores are better, so only replace the stored score when this run beats it.
## Returns true when the best score actually changed.
func try_update_best_score(level: int, score: int) -> bool:
	if score >= get_level_best(level):
		return false
	level_scores[level] = score
	return true
