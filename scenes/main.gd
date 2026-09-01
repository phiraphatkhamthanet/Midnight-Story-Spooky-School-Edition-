extends Node2D


const CURSOR_SIZE := Vector2(28, 28)

var hover_cursor: Texture2D




func _ready() -> void:
	$CanvasLayer.visible = true
	var mat = $CanvasLayer/ColorRect.material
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
	$CanvasLayer.visible = false
	# โหลด Cursor
	Input.set_custom_mouse_cursor(
		null,
		Input.CURSOR_ARROW
	)
	var img := preload("res://assets/mockup/cursor/tile_0035.png").get_image()

	img.resize(
		int(CURSOR_SIZE.x),
		int(CURSOR_SIZE.y),
		Image.INTERPOLATE_NEAREST
	)

	hover_cursor = ImageTexture.create_from_image(img)


	# หา Button ทุกตัวที่เป็นลูกของ Control
	for child in get_children():
		if child is Button:
			child.mouse_entered.connect(_on_button_mouse_entered)
			child.mouse_exited.connect(_on_button_mouse_exited)


func _on_button_mouse_entered() -> void:
	Input.set_custom_mouse_cursor(
		hover_cursor,
		Input.CURSOR_ARROW,
		CURSOR_SIZE / 2
	)


func _on_button_mouse_exited() -> void:
	Input.set_custom_mouse_cursor(
		null,
		Input.CURSOR_ARROW
	)

func _on_button_pressed() -> void:
	$CanvasLayer.visible = true
	var mat = $CanvasLayer/ColorRect.material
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
	get_tree().change_scene_to_file("res://scenes/intro.tscn")

func _on_button_pressed2() -> void:
	$CanvasLayer.visible = true
	var mat = $CanvasLayer/ColorRect.material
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
	get_tree().change_scene_to_file("res://scenes/map/creadit.tscn")

func _on_button_pressed3() -> void:
	get_tree().quit()
