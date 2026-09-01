extends CanvasLayer

const SLOT_SCENE := preload("res://scenes/ui/inventory_slot.tscn")

@onready var slots_container: HBoxContainer = $InventoryBar/HBoxContainer

func _ready() -> void:
	Inventory.inventory_changed.connect(_refresh)
	_refresh()

func _refresh() -> void:
	for child in slots_container.get_children():
		child.queue_free()
	for item in Inventory.items:
		var slot := SLOT_SCENE.instantiate()
		slots_container.add_child(slot)
		slot.setup(item)
