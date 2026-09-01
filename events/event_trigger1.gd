extends Area2D

@export var required_item_id: String = "key_gym"
@export var event_name: String = "DoorEvent"
@export var one_shot: bool = true

var triggered := false

signal event_started(event_name: String)


func _ready() -> void:
	$"../to_gym".monitoring = false
	body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node2D) -> void:
	if one_shot and triggered:
		return

	if not body.is_in_group("player"):
		return

	# ตรวจสอบไอเทมจาก Inventory
	if Inventory.has_item(required_item_id):
		triggered = true
		start_event()
	else:
		print("ยังไม่สามารถเริ่ม Event ได้")
		print("ต้องเก็บ: ", required_item_id)


func start_event() -> void:
	print("เริ่ม Event: ", event_name)
	$"../to_gym".monitoring = true
	$"../closed door".visible = false
	event_started.emit(event_name)
