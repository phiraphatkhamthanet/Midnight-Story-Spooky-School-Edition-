extends Area2D

@export_file("*.tscn") var target_scene: String
@export var target_spawn_name: String = ""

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
			$"../full pic".visible = true
			$"../Exit_button_area".visible = true
			$"../Exit_button_area2".visible = false
			$"../Label".visible = true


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
