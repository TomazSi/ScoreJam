extends Control

func _ready():
	AudioManager.play_menu_music()

func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://game.tscn")

func _on_tutorial_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Screens/TutorialScreen/tutorial_screen.tscn")


func _on_leaderboard_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Screens/LeaderBoard/leaderboard_screen.tscn")
