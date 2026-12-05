extends Node2D
const NOTE_SCENE = preload("res://scenes/note.tscn")
const CHART_PATH = "res://charts/test.json"
@onready var music: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var cursor: Node2D = %Cursor

var notes: Array = []
var next_index = 0
var travel_time = 0.0
var lead_in_elapsed = 0.0
var song_started = false

func _ready() -> void:
	var data = load_chart(CHART_PATH)
	if data.is_empty():
		return
	notes = data["notes"]
	music.stream = load(data["song_path"])
	var speed = 500.0 # change when implementing custom speed
	travel_time = cursor.global_position.y / speed

func load_chart(path: String) -> Dictionary:
	var file = FileAccess.open(path, FileAccess.READ)
	if file == null:
		push_error("Failed to open chart: %s" % path)
		return {}
	var parsed = JSON.parse_string(file.get_as_text())
	if typeof(parsed) != TYPE_DICTIONARY:
		push_error("Load Failed: Error parsing JSON.")
		return {}
	return parsed

func get_song_time() -> float:
	if not song_started:
		return lead_in_elapsed - travel_time
	return music.get_playback_position() + AudioServer.get_time_since_last_mix() - AudioServer.get_output_latency()

func spawn_note(d: Dictionary) -> void:
	var note = NOTE_SCENE.instantiate()
	var hold_px: float = d["duration"] * note.speed
	var end_offset: float = d["end_x"] - d["start_x"]
	$NoteContainer.add_child(note)
	note.setup(d["start_x"], hold_px, end_offset)
	note.hit.connect(_on_hit)
	note.missed.connect(_on_miss)


func _process(delta: float) -> void:
	if not song_started:
		lead_in_elapsed += delta
		if lead_in_elapsed >= travel_time:
			music.play()
			song_started = true
	var t = get_song_time()
	while next_index < notes.size() and t >= notes[next_index]["time"] - travel_time:
		spawn_note(notes[next_index])
		next_index += 1

func _on_hit(is_hold: bool):
	print("Note hit!")
	if is_hold:
		print("Hold!")

func _on_miss():
	print("Note missed!")
