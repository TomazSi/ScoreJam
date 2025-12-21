extends Node2D

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D2

func _ready():
	sprite.stop()
	sprite.frame = 0

func play_kick():
	sprite.stop()
	sprite.frame = 0
	sprite.play("Kicking")
