class_name LevelDataSelector

func get_image_for_selected_level(level_setting: LevelSetting) -> Array[Texture2D]:
	ImageManager.shuffle_images()
	var selected_image: Array[Texture2D] = []
	for i in range(level_setting.target_pairs):
		selected_image.append(ImageManager.get_image_at_index(i))
		selected_image.append(ImageManager.get_image_at_index(i))
	selected_image.shuffle()
	return selected_image
