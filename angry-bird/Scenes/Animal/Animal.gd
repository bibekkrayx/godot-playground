class_name Animal

extends RigidBody2D

const DRAG_LIM_MIN: Vector2 = Vector2(-60, 0)
const DRAM_LIM_MAX: Vector2  = Vector2(0, 60)
const IMPULSE_MULT = 25.0
const IMPULSE_MAX = 2000

@onready var arrow: Sprite2D = $Arrow
@onready var stretch_sound: AudioStreamPlayer2D = $StretchSound
@onready var launch_sound: AudioStreamPlayer2D = $LaunchSound
@onready var kick_sound: AudioStreamPlayer2D = $KickSound


var _start: Vector2 = Vector2.ZERO
var _drag_start: Vector2 = Vector2.ZERO
var _dragged_vector: Vector2 = Vector2.ZERO
var _is_dragging: bool = false
var _arrow_scale_x: float = 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_start = position
	_arrow_scale_x = arrow.scale.x


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
	
func _physics_process(_delta: float) -> void:
	if _is_dragging: handle_dragging()
	
func handle_dragging() -> void:
	var new_dragged_vector: Vector2 = get_global_mouse_position() - _drag_start
	new_dragged_vector = new_dragged_vector.clamp(DRAG_LIM_MIN, DRAM_LIM_MAX)
	
	var diff: Vector2 = new_dragged_vector - _dragged_vector
	
	if diff.length() > 0 and !stretch_sound.playing:
		stretch_sound.play()
	
	scale_arrow()
	_dragged_vector = new_dragged_vector
	position = _start + _dragged_vector

func start_dragging() -> void: 
	_is_dragging = true
	_drag_start = get_global_mouse_position()
	arrow.show()
	
func calculate_impluse() -> Vector2:
	return _dragged_vector * IMPULSE_MULT * -1
	
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_released("drag") and _is_dragging:
		call_deferred("start_release")
		
func start_release() -> void:
	arrow.hide()
	_is_dragging = false
	freeze = false
	launch_sound.play()
	apply_central_impulse(calculate_impluse())
	SignalHub.emit_on_attempt_made()


func scale_arrow() -> void:
	var imp_len: float = calculate_impluse().length()
	var perc: float = clamp(imp_len/IMPULSE_MAX, 0.0, 1.0)
	arrow.scale.x = lerp(_arrow_scale_x, _arrow_scale_x * 2, perc)
	arrow.rotation = (_start - position).angle()
	
func die() -> void:
	SignalHub.emit_on_animal_died()
	queue_free()  

func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event.is_action_pressed("drag"):
		input_event.disconnect(_on_input_event)
		start_dragging()


func _on_body_entered(_body: Node) -> void:
	if !kick_sound.playing:
		kick_sound.play()


func _on_sleeping_state_changed() -> void:
	if sleeping:
		for body in get_colliding_bodies():
			if body is Cup: body.die()
		die()
