extends Node

@onready var music_player := AudioStreamPlayer.new()

var menu_music: AudioStream = preload("res://assets/audio/TEMPORARY Soccer Game Jam/Menu Ambience (Crossfaded).wav")

func _ready():
	add_child(music_player)
	music_player.bus = "Music"
	music_player.autoplay = false

func play_menu_music():
	if music_player.stream == menu_music and music_player.playing:
		return

	music_player.stream = menu_music
	music_player.volume_db = -35
	music_player.play()

func stop_music():
	if music_player.playing:
		music_player.stop()
