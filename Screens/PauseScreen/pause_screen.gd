extends Control

func _ready():
	process_mode = PROCESS_MODE_ALWAYS
	hide()

func show_pause():
	show()
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)

func hide_pause():
	hide()
	Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)

func _on_resume_pressed():
	get_tree().paused = false
	hide_pause()

func _on_restart_pressed():
	get_tree().paused = false
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	get_tree().reload_current_scene()

func _on_menu_pressed():
	get_tree().paused = false
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	get_tree().change_scene_to_file("res://Screens/MenuScreen/menu.tscn")
