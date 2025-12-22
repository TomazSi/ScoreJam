extends Area2D

signal saved
signal goal
signal kicked

@export var flight_time := 0.6
@export var windup_time := 0.9
@export var start_scale := 0.15
@export var end_scale := 1.9
@export var spawn_offset_y := -80.0

# minimalna razdalja za obrambo
@export var min_save_distance := 60.0

var start_pos: Vector2
var target_pos: Vector2
var t := 0.0
var was_saved := false
var is_windup := true
var distance_traveled := 0.0

@onready var countdown_label: Label = $CountdownLabel
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D


func _ready():
	area_entered.connect(_on_area_entered)

	var goal_area := get_parent().get_node("GoalArea")
	target_pos = _get_random_point_in_goal(goal_area)

	var cam: Camera2D = get_viewport().get_camera_2d()
	start_pos = cam.get_screen_center_position() + Vector2(0, spawn_offset_y)

	global_position = start_pos
	scale = Vector2.ONE * start_scale

	start_countdown()

func start_countdown():
	var steps := 3
	var step_time := windup_time / steps

	countdown_label.show()
	countdown_label.scale = Vector2.ONE
	countdown_label.modulate = Color.WHITE

	for i in range(steps, 0, -1):
		countdown_label.text = str(i)

		if i == 1:
			countdown_label.modulate = Color.RED
		elif i == 2:
			countdown_label.modulate = Color.YELLOW
		else:
			countdown_label.modulate = Color.WHITE

		countdown_label.scale = Vector2.ONE * 1.25
		await get_tree().process_frame
		countdown_label.scale = Vector2.ONE

		await get_tree().create_timer(step_time).timeout

	countdown_label.hide()
	emit_signal("kicked")
	
	await get_tree().create_timer(0.2).timeout

	is_windup = false
	sprite.play("spin")
	

func _process(delta):
	if was_saved or is_windup:
		return

	# normaliziran čas (0–1)
	t += delta / flight_time
	t = min(t, 1.0)

	# smer ni razkrita takoj
	var eased_t := ease(t, 0.7)
	global_position = start_pos.lerp(target_pos, eased_t)

	# razdalja za check pri obrambi
	distance_traveled = start_pos.distance_to(global_position)

	var scale_t := ease(t, 1.8)
	scale = Vector2.ONE * lerp(start_scale, end_scale, scale_t)

	if t >= 1.0:
		emit_signal("goal")
		queue_free()

func _get_random_point_in_goal(goal_area: Area2D) -> Vector2:
	# random tocka v goal area objektu
	var collision: CollisionShape2D = goal_area.get_node("CollisionShape2D")
	var rect_shape: RectangleShape2D = collision.shape as RectangleShape2D
	var extents: Vector2 = rect_shape.extents

	var local_point := Vector2(
		randf_range(-extents.x, extents.x),
		randf_range(-extents.y, extents.y)
	)

	return goal_area.to_global(local_point)

func _on_area_entered(area: Area2D):
	if area.name != "Gloves":
		return

	# case ne veljavne obrambe, da se ne spamma predn se ball kickne
	if distance_traveled < min_save_distance:
		return

	if was_saved:
		return

	was_saved = true
	sprite.stop()
	emit_signal("saved")
	queue_free()
