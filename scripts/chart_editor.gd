extends Node2D

const MIN_HOLD = 0.3
const SAVE_PATH = "res://charts/test.json"

@onready var music: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var cursor: Node2D = $Cursor

var notes: Array = []
var playing: bool = false
var is_holding: bool = false
var hold_time: float = 0
var start_x: float = 0
var end_x: float = 0
var time: float = 0

# TODO: add customizable speeds and update game.gd and note.gd

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		music.play()
		playing = true
	if playing:
		if Input.is_action_just_pressed("hit"):
			start_x = cursor.position.x
			time = get_song_time()
			hold_time = 0
			is_holding = true
		if is_holding and Input.is_action_pressed("hit"):
			hold_time += delta
		if is_holding and Input.is_action_just_released("hit"):
			is_holding = false
			end_x = cursor.position.x
			var note_data = {
				"time": time,
				"start_x": start_x,
				"end_x": end_x,
				"duration": hold_time if hold_time >= MIN_HOLD else 0.0
			}
			notes.append(note_data)

func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.is_action_pressed("ui_home"):
		music.stop()
		playing = false
		var data = {
			"song_path": music.stream.resource_path,
			"notes": notes
		}
		export(data, "res://charts/test.json")
		print("Exported chart to \"res://charts/test.json\"")
		

func export(data: Dictionary, path: String) -> void:
	var json_string = JSON.stringify(data, "\t")
	var file = FileAccess.open(path, FileAccess.WRITE)
	file.store_string(json_string)

func get_song_time() -> float:
	if not music.playing:
		return 0.0
	return music.get_playback_position() + AudioServer.get_time_since_last_mix() - AudioServer.get_output_latency()
