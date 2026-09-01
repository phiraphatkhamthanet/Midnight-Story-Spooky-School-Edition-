extends Area2D
class_name Interactable

## ไอดี เผื่ออยากแยกว่าเป็นตัวไหนตอนฟัง signal (ไม่บังคับใส่)
@export var interactable_id: String = ""
## true = ชนได้ผลครั้งเดียว (เช่น อ่านป้ายครั้งเดียวพอ)
## false = ชนกี่ครั้งก็ยิง signal ซ้ำได้ทุกครั้ง
@export var trigger_once: bool = false
## เว้นว่างไว้ = ไม่ต้องใช้ของ ชนแล้ว interact ได้เลย
## ใส่ id ของ ItemData = ต้องมีของชิ้นนี้ก่อนถึงจะ interact ได้
@export var required_item_id: String = ""

signal interacted(interactable: Interactable)
signal locked

var _triggered: bool = false
var _player_inside: bool = false

const CURSOR_SIZE := Vector2(28, 28)
var hover_cursor: Texture2D

func _ready() -> void:
	if interactable_id != "" and GameState.is_triggered(interactable_id):
		_triggered = true
	area_entered.connect(_on_area_entered)
	area_exited.connect(_on_area_exited)
	if required_item_id != "":
		Inventory.item_added.connect(_on_item_added)
	var img := preload("res://assets/mockup/cursor/tile_0155.png").get_image()
	img.resize(int(CURSOR_SIZE.x), int(CURSOR_SIZE.y), Image.INTERPOLATE_NEAREST)
	hover_cursor = ImageTexture.create_from_image(img)

func _on_area_entered(area: Area2D) -> void:
	if not area.is_in_group("player_interaction"):
		return
	_player_inside = true
	_try_interact()

func _on_area_exited(area: Area2D) -> void:
	if area.is_in_group("player_interaction"):
		_player_inside = false

func _on_item_added(item: ItemData) -> void:
	if item.id == required_item_id and _player_inside:
		_try_interact()

func _try_interact() -> void:
	if required_item_id != "" and not Inventory.has_item(required_item_id):
		locked.emit()
		return
	if trigger_once and _triggered:
		return
	_triggered = true
	if interactable_id != "":
		GameState.mark_triggered(interactable_id)
	interacted.emit(self)

func _on_texture_rect_mouse_entered() -> void:
	Input.set_custom_mouse_cursor(hover_cursor, Input.CURSOR_ARROW, CURSOR_SIZE / 2)

func _on_texture_rect_mouse_exited() -> void:
	Input.set_custom_mouse_cursor(null, Input.CURSOR_ARROW)
