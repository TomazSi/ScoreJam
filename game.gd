extends Node2D

@export var ball_scene: PackedScene

@onready var score_label := $UI/Label
@onready var gloves := $Gloves

var saves := 0
var goals := 0

const MAX_GOALS := 5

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
	gloves.play_save()
	respawn()

func _on_ball_goal():
	goals += 1
	update_score()
	
	if goals >= 5:
		game_over()
	else:
		respawn()

func respawn():
	await get_tree().create_timer(2.5).timeout
	spawn_ball()

func update_score():
	# %d interpretira number
	score_label.text = "Saves: %d   Goals: %d" % [saves, goals]
	
func _unhandled_input(event):
	if event.is_action_pressed("ui_cancel"):
		toggle_pause()


func toggle_pause():
	var pause_menu := $PauseScreen

	# klice metode razreda in ne komponente v sceni
	if get_tree().paused:
		get_tree().paused = false
		pause_menu.hide_pause()
	else:
		get_tree().paused = true
		pause_menu.show_pause()

		
func game_over():
	GameState.saves = saves
	GameState.goals = goals
		
	get_tree().paused = false
	get_tree().change_scene_to_file("res://game_over.tscn")
