class_name MemoryTile

extends TextureButton

const MATCH_ANIMATION_DURATION: float = 0.28

@onready var frame_image: TextureRect = $FrameImage
@onready var item_image: TextureRect = $ItemImage


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	reveal(false)

func reveal(r: bool) -> void:
	frame_image.visible = r
	item_image.visible = r

func setup(image: Texture2D, frame: Texture2D) -> void:
	frame_image.texture = frame
	item_image.texture =  image

func animate_match() -> void:
	pivot_offset = size * 0.5
	var tween := create_tween()
	tween.tween_property(self, "scale", Vector2.ONE * 1.08, 0.08).set_ease(Tween.EASE_OUT)
	tween.parallel().tween_property(self, "rotation_degrees", -4.0, 0.08)
	tween.tween_property(self, "rotation_degrees", 3.0, 0.06)
	tween.tween_property(self, "rotation_degrees", -2.0, 0.06)
	tween.tween_property(self, "rotation_degrees", 0.0, 0.08)
	tween.parallel().tween_property(self, "scale", Vector2.ONE, 0.08)


func _on_pressed() -> void:
	SignalHub.emit_on_tile_selected(self)
