extends Node2D

@export var ball_scene: PackedScene

@onready var score_label := $UI/Label
@onready var gloves := $Gloves
@onready var cam := $Camera2D
@onready var kicker := $Kicker

var saves := 0
var goals := 0

const MAX_GOALS := 5

func _ready():
	AudioManager.stop_music()
	update_score()
	spawn_ball()
	

func spawn_ball():
	var ball = ball_scene.instantiate()
	add_child(ball)

	ball.kicked.connect(kicker.play_kick)
	ball.saved.connect(_on_ball_saved)
	ball.goal.connect(_on_ball_goal)

func _on_ball_saved():

	saves += 1
	update_score()
	
	if saves % 5 == 0 and saves != 0:
		AudioManager.play_save_cheer()
	else:
		AudioManager.play_save()
	camera_shake()
	gloves.play_save()
	respawn()

func _on_ball_goal():
	goals += 1
	update_score()
	
	if goals % 5 == 0:
		AudioManager.play_goal_cheer()
	else:
		AudioManager.play_goal()
	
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
	get_tree().change_scene_to_file("res://Screens/GameOverScreen/game_over.tscn")

func camera_shake():
	var original_pos: Vector2 = cam.position
	var tween := create_tween()

	tween.tween_property(cam, "position", original_pos + Vector2(6, 0), 0.04)
	tween.tween_property(cam, "position", original_pos + Vector2(-4, 2), 0.05)
	tween.tween_property(cam, "position", original_pos, 0.06)
