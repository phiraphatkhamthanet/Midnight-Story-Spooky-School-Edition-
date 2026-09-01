extends CanvasItem


@export var required_item_id: String = ""

func _ready() -> void:
	if required_item_id == "":
		return

	if Inventory.has_item(required_item_id):
		hide()
		return
	Inventory.item_added.connect(_on_item_added)

func _on_item_added(item: ItemData) -> void:
	if item.id == required_item_id:
		hide()
