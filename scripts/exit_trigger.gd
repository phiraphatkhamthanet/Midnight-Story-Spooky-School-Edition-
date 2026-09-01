extends Area2D

@export_file("*.tscn") var target_scene: String
@export var target_spawn_name: String = ""
@export var required_item_id: String = ""

signal locked

const CURSOR_SIZE := Vector2(28, 28)  

var hover_cursor: Texture2D

var enter = false

func _ready() -> void:
	$"../CanvasLayer".visible = true
	var mat = $"../CanvasLayer/ColorRect".material
	mat.set_shader_parameter("fade",0)
	await get_tree().create_timer(0.5).timeout
	mat.set_shader_parameter("fade",1)
	await get_tree().create_timer(0.25).timeout
	mat.set_shader_parameter("fade",2)
	await get_tree().create_timer(0.25).timeout
	mat.set_shader_parameter("fade",3)
	await get_tree().create_timer(0.25).timeout
	mat.set_shader_parameter("fade",4)
	await get_tree().create_timer(0.25).timeout
	$"../CanvasLayer".visible = false
	area_entered.connect(_on_area_entered)
	var img := preload("res://assets/mockup/cursor/tile_0035.png").get_image()
	img.resize(int(CURSOR_SIZE.x), int(CURSOR_SIZE.y), Image.INTERPOLATE_NEAREST)
	hover_cursor = ImageTexture.create_from_image(img)

func _on_area_entered(area: Area2D) -> void:
	if not area.is_in_group("player_interaction"):
		$open.play()
		return

	if required_item_id != "" and not Inventory.has_item(required_item_id):
		locked.emit()
		$close.play()
		return

	if not enter:
		enter = true
		$"../CanvasLayer".visible = true
		var mat = $"../CanvasLayer/ColorRect".material
		mat.set_shader_parameter("fade",4)
		await get_tree().create_timer(0.25).timeout
		mat.set_shader_parameter("fade",3)
		await get_tree().create_timer(0.25).timeout
		mat.set_shader_parameter("fade",2)
		await get_tree().create_timer(0.25).timeout
		mat.set_shader_parameter("fade",1)
		await get_tree().create_timer(0.25).timeout
		mat.set_shader_parameter("fade",0)
		await get_tree().create_timer(1.0).timeout
		enter = false
		GameState.spawn_point_name = target_spawn_name
		get_tree().change_scene_to_file(target_scene)

func _on_texture_rect_mouse_entered() -> void:
	Input.set_custom_mouse_cursor(hover_cursor, Input.CURSOR_ARROW, CURSOR_SIZE / 2)

func _on_texture_rect_mouse_exited() -> void:
	Input.set_custom_mouse_cursor(null, Input.CURSOR_ARROW)
