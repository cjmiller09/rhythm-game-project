extends Node2D

const MIN_HOLD = 0.15
const SAVE_PATH = "res://charts/test.json"

@onready var music: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var cursor: Node2D = $Cursor

var notes: Array = []

# play & sync song and record cursor x positions, time in songs, and hold duration
# add to array and save formatted to json with song/chart data
# import in main and load data to spawn notes
