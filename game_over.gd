extends Control

@onready var score_label := $CenterContainer/VBoxContainer/ScoreLabel

func _ready():
	score_label.text = "Saves: %d   Goals: %d" % [
		GameState.saves,
		GameState.goals
	]

func _on_restart_button_pressed() -> void:
	get_tree().change_scene_to_file("res://game.tscn")


func _on_menu_button_pressed() -> void:
	get_tree().change_scene_to_file("res://menu.tscn")
