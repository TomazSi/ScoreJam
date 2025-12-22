extends Node

@onready var music_player := AudioStreamPlayer.new()
@onready var sfx_player := AudioStreamPlayer.new()

var menu_music: AudioStream = preload(
	"res://assets/audio/TEMPORARY Soccer Game Jam/Menu Ambience (Crossfaded).wav"
)

var kick_sound: AudioStream = preload(
	"res://assets/audio/TEMPORARY Soccer Game Jam/Kick 3.wav"
)
var save_sound: AudioStream = preload(
	"res://assets/audio/TEMPORARY Soccer Game Jam/Save 1 (No cheers).wav"
)

var save_sound_cheer: AudioStream = preload(
	"res://assets/audio/TEMPORARY Soccer Game Jam/Save 1.wav"
)
var net_sound: AudioStream = preload(
	"res://assets/audio/TEMPORARY Soccer Game Jam/Net 1 (No cheers).wav"
)

var net_sound_cheer: AudioStream = preload(
	"res://assets/audio/TEMPORARY Soccer Game Jam/Net 1.wav"
)
func _ready():
	add_child(music_player)
	add_child(sfx_player)

	music_player.bus = "Music"
	sfx_player.bus = "SFX"

	music_player.autoplay = false
	music_player.volume_db = -35
	sfx_player.volume_db = -20

func play_menu_music():
	if music_player.stream == menu_music and music_player.playing:
		return

	music_player.stream = menu_music
	music_player.play()

func stop_music():
	if music_player.playing:
		music_player.stop()

func play_kick():
	sfx_player.stream = kick_sound
	sfx_player.play()

func play_save():
	sfx_player.stream = save_sound
	sfx_player.play()

func play_save_cheer():
	sfx_player.stream = save_sound_cheer
	sfx_player.play()

func play_goal():
	sfx_player.stream = net_sound
	sfx_player.play()

func play_goal_cheer():
	sfx_player.stream = net_sound_cheer
	sfx_player.play()
