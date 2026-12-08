class_name Scorer

extends Node

signal progress_changed(moves: int, matched_pairs: int, target_pairs: int)
signal tile_revealed
signal pair_resolved(matched: bool, completed: bool)

var _selection_enabled: bool = false

@onready var reveal_timer: Timer = $RevealTimer

var _selected_tiles: Array[MemoryTile] = []
var _moves: int = 0
var _matched_pairs: int = 0
var _target_pairs: int = 0


func _ready() -> void:
	SignalHub.on_tile_selected.connect(on_tile_selected)


func start_round(target_pairs: int) -> void:
	end_round()
	_target_pairs = target_pairs
	_moves = 0
	_matched_pairs = 0
	_selection_enabled = true
	progress_changed.emit(_moves, _matched_pairs, _target_pairs)


func end_round() -> void:
	_selection_enabled = false
	reveal_timer.stop()
	_selected_tiles.clear()


func on_tile_selected(tile: MemoryTile) -> void:
	if not _selection_enabled or tile.disabled or tile in _selected_tiles:
		return

	_selected_tiles.append(tile)
	tile.reveal(true)
	tile_revealed.emit()
	if _selected_tiles.size() != 2:
		return

	_moves += 1
	var matched := _selected_tiles[0].item_image.texture == _selected_tiles[1].item_image.texture
	if matched:
		_matched_pairs += 1
		for selected_tile in _selected_tiles:
			selected_tile.disabled = true
			selected_tile.animate_match()
		_selected_tiles.clear()
	else:
		reveal_timer.start()

	var completed := _matched_pairs == _target_pairs
	_selection_enabled = matched and not completed
	progress_changed.emit(_moves, _matched_pairs, _target_pairs)
	pair_resolved.emit(matched, completed)


func _on_reveal_timer_timeout() -> void:
	for tile in _selected_tiles:
		tile.reveal(false)
	_selected_tiles.clear()
	_selection_enabled = true
