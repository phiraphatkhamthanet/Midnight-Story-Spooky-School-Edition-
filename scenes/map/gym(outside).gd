extends Node2D

@onready var to_gym: Area2D = $to_gym

@export var required_item_id: String = "key_gym"


func _ready() -> void:
	# เริ่มต้นปิดการ Interact ไว้ก่อน
	to_gym.monitoring = false

	# เช็กกุญแจ
	check_key()


func check_key() -> void:
	if Inventory.has_item(required_item_id):
		# มีกุญแจ → เปิดให้ Interact
		$"closed door".visible = false
		to_gym.monitoring = true
		$open.play()
		print("เจอกุญแจ ", required_item_id, " → เปิด to_gym")
	else:
		# ไม่มีกุญแจ → ปิด Interact
		to_gym.monitoring = false
		$tryopen.play()
		print("ยังไม่มีกุญแจ ", required_item_id)
