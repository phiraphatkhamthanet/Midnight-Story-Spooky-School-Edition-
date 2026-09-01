extends Sprite2D

var pos = Vector2.ZERO
var time = 0
var randomfps = randf_range(1.0, 2.0)
var rr = rotation_degrees

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pos = global_position
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	time += 0.01
	if pos and time>randomfps:
		self.position = pos + Vector2(randf_range(-5.0, 5.0),randf_range(-5.0, 5.0))
		self.rotation_degrees = rr + randf_range(-1.0, 1.0)
		time = 0
	pass
