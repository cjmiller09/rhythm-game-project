extends Node2D

const MIN_HOLD = 0.2
const SAVE_PATH = "res://charts/test.json"

@onready var music: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var cursor: Node2D = $Cursor

var notes: Array = []
var playing: bool = false
var is_holding: bool = false
var hold_time: float = 0
var start_x: float = 0
var end_x: float = 0

# play & sync song and record cursor x positions, time in songs, and hold duration
# add to array and save formatted to json with song/chart data
# import in main and load data to spawn notes

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		music.play()
		playing = true
	if playing: #check if holding more than MIN_HOLD
		if Input.is_action_just_pressed("hit"):
			start_x = cursor.position.x
			hold_time = 0
			is_holding = true
		if is_holding and Input.is_action_pressed("hit"):
			hold_time += delta
		if is_holding and Input.is_action_just_released("hit"):
			is_holding = false
			end_x = cursor.position.x
			print("start: ",start_x," end: ",end_x, " hold: ",hold_time)

func get_song_time() -> float:
	if not music.playing:
		return 0.0
	return music.get_playback_position() + AudioServer.get_time_since_last_mix() - AudioServer.get_output_latency()
