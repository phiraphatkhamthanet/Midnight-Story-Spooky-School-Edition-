extends Panel

@onready var texture_rect: TextureRect = $TextureRect

func setup(item: ItemData) -> void:
	texture_rect.texture = item.icon
	tooltip_text = item.item_name
