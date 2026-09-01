extends Area2D

@export var fall_distance: float = 300.0
@export var fall_duration: float = 0.8

var is_falling := false
var start_position: Vector2


func _ready() -> void:
	start_position = position


func fall() -> void:
	if is_falling:
		return

	is_falling = true

	var target_position := start_position + Vector2(0, fall_distance)

	var tween := create_tween()
	tween.set_trans(Tween.TRANS_QUAD)
	tween.set_ease(Tween.EASE_IN)

	tween.tween_property(
		self,
		"position",
		target_position,
		fall_duration
	)

	await tween.finished

	is_falling = false
