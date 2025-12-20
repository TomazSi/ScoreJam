extends Sprite2D

func _ready() -> void:
	# responsive ahh
	var screen_size := get_viewport_rect().size
	var tex_size := texture.get_size()
	scale = screen_size / tex_size
