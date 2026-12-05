extends Node2D

var speed: float = 500.0
var hold: float = 0
var is_holding: bool = false
var remaining: float = 0.0
var end_offset: float = 0.0

@onready var line: Line2D = $Line2D
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var hitbox: Area2D = $Hitbox
@onready var cursor_hitbox: Area2D = get_tree().get_first_node_in_group("cursor_hitbox")

signal hit(is_hold: bool)
signal missed

func setup(xPos: float, newHold: float, endX: float = 0.0) -> void:
	position.x = xPos
	position.y = 0
	end_offset = endX
	if newHold > 0:
		hold = newHold
		remaining = newHold
		line.clear_points()
		line.add_point(Vector2(0,0))
		line.add_point(Vector2(endX,-hold))

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if is_holding:
		remaining -= speed * delta
		if remaining < 20:
			hit.emit(true)
			queue_free()
			return
		line.set_point_position(1, Vector2(end_offset, -remaining))
		if not Input.is_action_pressed("hit") or not hitbox.overlaps_area(cursor_hitbox):
			missed.emit()
			queue_free()
	else:
		position.y += speed * delta
		if position.y > get_viewport_rect().size.y + hold + 100:
			missed.emit()
			queue_free()
	
func _input(event: InputEvent) -> void:
	if is_holding:
		return
	if event.is_action_pressed("hit") and event.pressed and hitbox.overlaps_area(cursor_hitbox):
		if hold > 0:
			is_holding = true
			position.y = cursor_hitbox.global_position.y
		else:
			hit.emit(false)
			queue_free()
