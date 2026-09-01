extends Area2D
class_name CollectibleItemDialogue

@export_category("Item")
@export var item_data: ItemData

@export_category("Required Item")
@export var required_item_id: String = ""

@export_category("Dialogue - มีของที่ต้องการ")
@export var required_speaker: String = ""
@export_multiline var required_dialogue_text: String = """"""

@export_category("Dialogue - ไม่มีของที่ต้องการ")
@export var normal_speaker: String = ""
@export_multiline var normal_dialogue_text: String = """"""

@export_category("Click Interaction")
@export var one_shot: bool = false
@export var mouse_button: MouseButton = MOUSE_BUTTON_LEFT
@export var unlocked: bool = true

@onready var sprite: Sprite2D = $Sprite2D

const CURSOR_SIZE := Vector2(28, 28)
var hover_cursor: Texture2D
var used := false


func _ready() -> void:
	area_entered.connect(_on_area_entered)

	var img := preload("res://assets/mockup/cursor/tile_0155.png").get_image()
	img.resize(int(CURSOR_SIZE.x), int(CURSOR_SIZE.y), Image.INTERPOLATE_NEAREST)
	hover_cursor = ImageTexture.create_from_image(img)

	if item_data and Inventory.has_item(item_data.id):
		queue_free()
		return

	if item_data and item_data.icon:
		sprite.texture = item_data.icon


func _on_area_entered(area: Area2D) -> void:
	if not area.is_in_group("player_interaction"):
		return
	if not unlocked:
		return
	if one_shot and used:
		return

	# มีเงื่อนไขต้องใช้ของก่อนถึงจะเก็บได้
	if required_item_id != "":
		if Inventory.has_item(required_item_id):
			# มีของที่ต้องการ -> โชว์ dialogue แล้วเก็บของได้
			_open_dialogue(required_speaker, required_dialogue_text)
			_collect_item()
		else:
			# ไม่มีของที่ต้องการ -> โชว์ dialogue เตือน แล้วเก็บไม่ได้
			_open_dialogue(normal_speaker, normal_dialogue_text)
	else:
		# ไม่มีเงื่อนไข -> โชว์ dialogue ปกติ แล้วเก็บได้เลย
		_open_dialogue(normal_speaker, normal_dialogue_text)
		_collect_item()


func _collect_item() -> void:
	if Inventory.add_item(item_data):
		queue_free()


func unlock() -> void:
	unlocked = true


func _on_texture_rect_mouse_entered() -> void:
	Input.set_custom_mouse_cursor(hover_cursor, Input.CURSOR_ARROW, CURSOR_SIZE / 2)


func _on_texture_rect_mouse_exited() -> void:
	Input.set_custom_mouse_cursor(null, Input.CURSOR_ARROW)


func _on_interactable_interacted(interactable: Interactable) -> void:
	unlock()


func _open_dialogue(speaker: String, text: String) -> void:
	var dialogue = get_tree().get_first_node_in_group("dialogue_ui")
	if dialogue == null:
		push_warning("ไม่พบ HorrorDialogueUI ใน Scene")
		return

	var dialogues: Array[String] = []
	for line in text.split("\n"):
		var clean_line := line.strip_edges()
		if clean_line != "":
			dialogues.append(clean_line)

	if dialogues.is_empty():
		return

	dialogue.show_dialogue(speaker, dialogues)
	used = true
