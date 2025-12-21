extends Area2D

@export var idle_texture: Texture2D
@export var save_texture: Texture2D

@onready var sprite := $Sprite2D

func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)
	sprite.texture = idle_texture

func _exit_tree():
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)

func _process(delta):
	global_position = get_global_mouse_position()

func play_save():
	sprite.texture = save_texture
	await get_tree().create_timer(0.50).timeout
	sprite.texture = idle_texture
