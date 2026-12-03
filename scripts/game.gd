extends Node2D
var note_tscn = preload("res://scenes/note.tscn")
@onready var music: AudioStreamPlayer2D = $AudioStreamPlayer2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var note = note_tscn.instantiate()
	$NoteContainer.add_child(note)
	note.setup(randf_range(10,800),300.0)
	note.hit.connect(_on_hit)
	note.missed.connect(_on_miss)

func get_song_time() -> float:
	if not music.playing:
		return 0.0
	return music.get_playback_position() + AudioServer.get_time_since_last_mix() - AudioServer.get_output_latency()

func _process(delta: float) -> void:
	pass

func _on_hit(is_hold: bool):
	print("Note hit!")
	if is_hold:
		print("Hold!")

func _on_miss():
	print("Note missed!")
