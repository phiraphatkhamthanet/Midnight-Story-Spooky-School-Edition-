extends Area2D

@export var item_data: ItemData
## true = เก็บได้เลยตามปกติ (ค่าเดิม ไม่กระทบซีนอื่น)
## false = ต้องรอให้ตัวอื่นเรียก unlock() ก่อน ถึงจะเก็บได้
@export var unlocked: bool = true

@onready var sprite: Sprite2D = $Sprite2D
const CURSOR_SIZE := Vector2(28, 28)  
var hover_cursor: Texture2D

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

## เรียกจากภายนอก (เช่น Interactable.interacted) เพื่อปลดล็อกให้เก็บของได้
func unlock() -> void:
	unlocked = true

func _on_area_entered(area: Area2D) -> void:
	if not area.is_in_group("player_interaction"):
		return
	if not unlocked:
		return
	if Inventory.add_item(item_data):
		queue_free()

func _on_texture_rect_mouse_entered() -> void:
	Input.set_custom_mouse_cursor(hover_cursor, Input.CURSOR_ARROW, CURSOR_SIZE / 2)

func _on_texture_rect_mouse_exited() -> void:
	Input.set_custom_mouse_cursor(null, Input.CURSOR_ARROW)


func _on_interactable_interacted(interactable: Interactable):
	unlock()
