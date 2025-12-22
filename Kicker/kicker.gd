extends Node2D

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D2

func _ready():
	sprite.stop()
	sprite.frame = 0

func play_kick():
	AudioManager.play_kick()
	get_tree().create_timer(0.1)

	sprite.stop()
	sprite.frame = 0
	sprite.play("Kicking")
	
