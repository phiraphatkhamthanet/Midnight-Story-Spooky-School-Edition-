extends Area2D

@export var required_item_id: String = "key_gym"
@export var cursor_texture: Texture2D


const CURSOR_SIZE := Vector2(28, 28)

var hover_cursor: Texture2D


func _ready() -> void:
	print("DOOR READY")
	$"../to_gym".monitoring = false
	var img: Image
	
	if cursor_texture:
		img = cursor_texture.get_image()
	else:
		img = preload("res://assets/mockup/cursor/tile_0035.png").get_image()

	img.resize(
		int(CURSOR_SIZE.x),
		int(CURSOR_SIZE.y),
		Image.INTERPOLATE_NEAREST
	)

	hover_cursor = ImageTexture.create_from_image(img)

	mouse_entered.connect(_on_mouse_entered)
	mouse_exited.connect(_on_mouse_exited)


func _on_mouse_entered() -> void:
	Input.set_custom_mouse_cursor(
		hover_cursor,
		Input.CURSOR_ARROW,
		CURSOR_SIZE / 2
	)


func _on_mouse_exited() -> void:
	Input.set_custom_mouse_cursor(null, Input.CURSOR_ARROW)

func _on_area_entered(area: Area2D) -> void:
	if not area.is_in_group("player_interaction"):
		return

	if Inventory.has_item(required_item_id):
		print("มีไอเทม ", required_item_id)
		$"../open".play()
		$"../to_gym".monitoring = true
		$"../closed door".visible = false
		visible = false


	else:
		print("ไม่มีไอเทม ", required_item_id)
		$"../tryopen".play()
		return
