extends Node2D

@export_category("Event")
@export var event_id: String = "Skipidi"

@export var required_item_id: String = "redline"


func _ready() -> void:
	$Skibidi.visible = false

	# ถ้ามี redline อยู่แล้วตอนเข้าฉาก
	if Inventory.has_item(required_item_id):
		check_key()

	# รอฟังตอนผู้เล่นเก็บไอเท็ม
	if not Inventory.item_added.is_connected(_on_item_added):
		Inventory.item_added.connect(_on_item_added)


func _on_item_added(item: ItemData) -> void:
	print("ได้รับไอเท็ม: ", item.id)

	if item.id == required_item_id:
		check_key()


func check_key() -> void:
	if not Inventory.has_item(required_item_id):
		print("ยังไม่มี redline")
		return

	print("มี redline ใน Inventory")

	if GameState.is_event_done(event_id):
		print("Skipidi Event ทำไปแล้ว")
		return

	$Skibidi.visible = true
	$SkibidiToilet.play()

	await get_tree().create_timer(11.4).timeout

	$Skibidi.visible = false

	GameState.set_event_done(event_id)
