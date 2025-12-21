extends Node

const SAVE_PATH := "user://leaderboard.json"

func load_scores() -> Array:
	if not FileAccess.file_exists(SAVE_PATH):
		return []

	var file = FileAccess.open(SAVE_PATH, FileAccess.READ)
	var data = JSON.parse_string(file.get_as_text())
	file.close()

	return data if data is Array else []

func save_score(name: String, saves: int, goals: int):
	var scores = load_scores()

	scores.append({
		"name": name,
		"saves": saves,
		"goals": goals,
	})
	print(SAVE_PATH)
	var file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	file.store_string(JSON.stringify(scores))
	file.close()
