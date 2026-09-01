extends Area2D
class_name HoverCursor

@export var cursor_texture: Texture2D

const CURSOR_SIZE := Vector2(28, 28)

var hover_cursor: Texture2D


func _ready() -> void:
	var img: Image
	
	if cursor_texture:
		img = cursor_texture.get_image()
	else:
		img = preload("res://assets/mockup/cursor/tile_0155.png").get_image()

	img.resize(
		int(CURSOR_SIZE.x),
		int(CURSOR_SIZE.y),
		Image.INTERPOLATE_NEAREST
	)

	hover_cursor = ImageTexture.create_from_image(img)

	mouse_entered.connect(_on_mouse_entered)
	mouse_exited.connect(_on_mouse_exited)


func _on_mouse_entered() -> void:
	visible = false
	Input.set_custom_mouse_cursor(
		hover_cursor,
		Input.CURSOR_ARROW,
		CURSOR_SIZE / 2
	)


func _on_mouse_exited() -> void:
	Input.set_custom_mouse_cursor(null, Input.CURSOR_ARROW)
