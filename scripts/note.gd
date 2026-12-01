extends Node2D

var speed: float = 300.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func setupNote(xPos: float, hold: float) -> void:
	position.x = xPos
	position.y = 0
	if hold > 0:
		var line: Line2D = Line2D.new()
		line.add_point(position)
		line.add_point(Vector2(xPos,position.y - hold))
		

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var yPos: float = get_global_position().y
	position.y = yPos + speed * delta
	
