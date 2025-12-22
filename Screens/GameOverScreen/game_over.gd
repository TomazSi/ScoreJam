extends Control

@onready var score_label := $CenterContainer/VBoxContainer/ScoreLabel
@onready var name_input := $CenterContainer/VBoxContainer/NameInputField

func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	score_label.text = "Saves: %d   Goals: %d" % [
		GameState.saves,
		GameState.goals
	]
	name_input.text_submitted.connect(_on_submit_button_pressed)

func _on_submit_button_pressed() -> void:
	var name = name_input.text
	if name	== "":
		name = "Player 1"
	LeaderboardData.save_score(
		name, GameState.saves, GameState.goals
	)
	get_tree().change_scene_to_file("res://Screens/LeaderBoard/leaderboard_screen.tscn")
