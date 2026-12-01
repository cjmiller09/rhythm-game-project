extends Node2D

var speed: float = 300.0
var hold: float = 0
@onready var line: Line2D = $Line2D
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var hitbox: Area2D = $Hitbox
@onready var cursor_hitbox: Area2D = %CursorHitbox


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func setupNote(xPos: float, newHold: float) -> void:
	position.x = xPos
	position.y = 0
	if newHold > 0:
		hold = newHold
		line.add_point(Vector2(sprite_2d.position.x,position.y - hold),1)
		

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var yPos: float = get_global_position().y
	position.y = yPos + speed * delta
	
func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and hitbox.has_overlapping_areas():
		if hitbox.overlaps_area(cursor_hitbox):
			queue_free()
