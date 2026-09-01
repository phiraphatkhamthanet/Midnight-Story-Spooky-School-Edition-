extends Area2D

@export var falling_object: Area2D
const CURSOR_SIZE := Vector2(28, 28)  

var hover_cursor: Texture2D
func _ready() -> void:
	input_event.connect(_on_input_event)
	var img := preload("res://assets/mockup/cursor/tile_0155.png").get_image()
	img.resize(int(CURSOR_SIZE.x), int(CURSOR_SIZE.y), Image.INTERPOLATE_NEAREST)
	hover_cursor = ImageTexture.create_from_image(img)


func _on_input_event(
	viewport: Node,
	event: InputEvent,
	shape_idx: int
) -> void:

	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.pressed:
				if falling_object:
					falling_object.fall()

func _on_texture_rect_mouse_entered() -> void:
	Input.set_custom_mouse_cursor(hover_cursor, Input.CURSOR_ARROW, CURSOR_SIZE / 2)

func _on_texture_rect_mouse_exited() -> void:
	Input.set_custom_mouse_cursor(null, Input.CURSOR_ARROW)
