class_name Cup

extends StaticBody2D

const GROUP_NAME: String = "Cup"

@onready var vanish_animation: AnimationPlayer = $VanishAnimation

func _enter_tree() -> void:
	add_to_group(GROUP_NAME)


func die() -> void:
	vanish_animation.play("vanish")


func _on_vanish_animation_animation_finished(anim_name: StringName) -> void:
	if anim_name == "vanish":
		SignalHub.emit_on_cup_destroyed()
		queue_free()
		
