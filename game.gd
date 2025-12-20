extends Node2D

@export var ball_scene: PackedScene

@onready var score_label := $UI/Label

var saves := 0
var goals := 0

func _ready():
	update_score()
	spawn_ball()

func spawn_ball():
	print("spawn ball")
	var ball = ball_scene.instantiate()
	add_child(ball)

	ball.saved.connect(_on_ball_saved)
	ball.goal.connect(_on_ball_goal)

func _on_ball_saved():
	saves += 1
	update_score()
	respawn()

func _on_ball_goal():
	goals += 1
	update_score()
	respawn()

func respawn():
	await get_tree().create_timer(2.5).timeout
	spawn_ball()

func update_score():
	# %d interpretira number
	score_label.text = "Saves: %d   Goals: %d" % [saves, goals]
