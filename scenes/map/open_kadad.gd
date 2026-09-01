extends Area2D



const CURSOR_SIZE := Vector2(28, 28)

var hover_cursor: Texture2D


func _ready() -> void:
	input_pickable = true

	var img := preload("res://assets/mockup/cursor/tile_0155.png").get_image()
	img.resize(
		int(CURSOR_SIZE.x),
		int(CURSOR_SIZE.y),
		Image.INTERPOLATE_NEAREST
	)
	hover_cursor = ImageTexture.create_from_image(img)


func _input_event(
	_viewport: Node,
	event: InputEvent,
	_shape_idx: int
) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			$"../Law".visible = true
			$"../exit".visible = true
			$"../HUD".visible = false


func _on_mouse_entered() -> void:
	Input.set_custom_mouse_cursor(
		hover_cursor,
		Input.CURSOR_ARROW,
		CURSOR_SIZE / 2
	)


func _on_mouse_exited() -> void:
	Input.set_custom_mouse_cursor(
		null,
		Input.CURSOR_ARROW
	)
