extends Node2D
var note_tscn = preload("res://scenes/note.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var note = note_tscn.instantiate()
	$NoteContainer.add_child(note)
	note.setupNote(594.0, 0)
	var note2 = note_tscn.instantiate()
	$NoteContainer.add_child(note2)
	note.setupNote(650.0, 0)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
