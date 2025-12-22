extends Control

@onready var entries := $Center/Panel/Content/MarginContainer/ScrollContainer/Entries

func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	display_scores()

func display_scores():
	var scores = LeaderboardData.load_scores()

	scores.sort_custom(func(a, b):
		return a.get("saves", 0) > b.get("saves", 0)
	)

	for child in entries.get_children():
		child.queue_free()

	for i in range(scores.size()):
		var s = scores[i]

		var row = HBoxContainer.new()
		row.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		row.add_theme_constant_override("separation", 24)

		var rank = Label.new()
		rank.text = "%d." % (i + 1)
		rank.custom_minimum_size.x = 40
		rank.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT

		var name = Label.new()
		name.text = s.get("name", "Player")
		name.size_flags_horizontal = Control.SIZE_EXPAND_FILL

		var score = Label.new()
		score.text = str(int(s.get("saves", 0)))
		score.custom_minimum_size.x = 40
		score.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT

		row.add_child(rank)
		row.add_child(name)
		row.add_child(score)

		entries.add_child(row)



func _on_back_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Screens/MenuScreen/menu.tscn")
