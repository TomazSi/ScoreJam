extends Area2D

signal saved
signal goal

@export var approach_speed := 1
@export var start_scale := 0.15
@export var end_scale := 1.2

var progress := 0.0
var x := 0.0
var y := 0.0
var was_saved := false

func _ready():
	area_entered.connect(_on_area_entered)

	# Spawn at camera center
	position = Vector2.ZERO
	x = position.x
	y = position.y

	scale = Vector2.ONE * start_scale

func _process(delta):
	progress = min(progress + delta * approach_speed, 1.0)

	position.x = x
	position.y = y

	scale = Vector2.ONE * lerp(start_scale, end_scale, progress)

	if progress >= 1.0 and not was_saved:
		print("golaso")
		emit_signal("goal")
		queue_free()

func _on_area_entered(area: Area2D):
	if area.name == "Gloves":
		was_saved = true
		print("saved")
		emit_signal("saved")
		queue_free()
