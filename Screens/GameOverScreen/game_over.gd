extends Control

@onready var score_label := $Center/Panel/Content/ScoreLabel
@onready var name_input := $Center/Panel/Content/NameInputField

func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)

	score_label.text = "Saves: %d   Goals: %d" % [
		GameState.saves,
		GameState.goals
	]

	name_input.grab_focus()
	name_input.text_submitted.connect(_on_name_submitted)
	AudioManager.play_menu_music()

func _on_name_submitted(text: String) -> void:
	var name := text.strip_edges()

	if name == "":
		name = "Player 1"

	_submit_score(name)

func _on_submit_button_pressed() -> void:
	_on_name_submitted(name_input.text)

func _submit_score(name: String) -> void:
	LeaderboardData.save_score(
		name,
		GameState.saves,
		GameState.goals
	)

	get_tree().change_scene_to_file(
		"res://Screens/LeaderBoard/leaderboard_screen.tscn"
	)
