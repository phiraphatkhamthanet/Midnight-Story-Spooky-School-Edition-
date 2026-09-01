extends "res://scripts/exit_trigger.gd"

@export var required_item_id_2: String = ""


func _ready() -> void:
	super._ready()


func _on_area_entered(area: Area2D) -> void:
	if not area.is_in_group("player_interaction"):
		return

	# ตรวจสอบไอเทมชิ้นที่ 1
	if required_item_id != "" and not Inventory.has_item(required_item_id):
		locked.emit()
		$"../jump".play()
		return

	# ตรวจสอบไอเทมชิ้นที่ 2
	if required_item_id_2 != "" and not Inventory.has_item(required_item_id_2):
		locked.emit()
		$"../jump".play()
		return

	# มีครบทั้ง 2 ชิ้น → ไปฉากถัดไป
	GameState.spawn_point_name = target_spawn_name
	get_tree().change_scene_to_file(target_scene)
