class_name Block

extends StaticBody2D

const GROUP_NAME: String = "Block"

func _enter_tree() -> void:
	add_to_group(GROUP_NAME)
