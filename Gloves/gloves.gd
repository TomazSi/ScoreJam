extends Area2D

@export var idle_texture: Texture2D
@export var save_texture: Texture2D

@onready var sprite: Sprite2D = $Sprite2D
@onready var cam: Camera2D = get_viewport().get_camera_2d()

func _ready():
	sprite.texture = idle_texture

	Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)

func _process(_delta):
	var pos: Vector2 = get_global_mouse_position()

	var tex_size: Vector2 = sprite.texture.get_size()
	var half: Vector2 = tex_size * sprite.global_scale * 0.5

	var screen_size: Vector2 = get_viewport().get_visible_rect().size
	var center: Vector2 = cam.get_screen_center_position()
	var half_screen: Vector2 = screen_size * 0.5 * cam.zoom

	var min_x: float = center.x - half_screen.x + half.x
	var max_x: float = center.x + half_screen.x - half.x
	var min_y: float = center.y - half_screen.y + half.y
	var max_y: float = center.y + half_screen.y - half.y

	pos.x = clamp(pos.x, min_x, max_x)
	pos.y = clamp(pos.y, min_y, max_y)

	global_position = pos

func play_save():
	sprite.texture = save_texture
	
	# malo popne glovese ob sejvu
	var tween := create_tween()
	tween.tween_property(sprite, "scale", Vector2.ONE * 1.25, 0.08)
	tween.tween_property(sprite, "scale", Vector2.ONE, 0.12)
	
	await get_tree().create_timer(0.75).timeout
	sprite.texture = idle_texture
