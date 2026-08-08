extends Panel

@export var item:Items

@onready var hud:Control = $"../../../.."

# Called when the node enters the scene tree for the first time.

func _ready() -> void:
	$TextureRect.pressed.connect(_on_pressed)
	hud.fire_remove.connect(_remove)
	if item == null:
		return
	_updateicon()
	pass # Replace with function body.

func _updateicon():
	$TextureRect.texture_normal = item.icon

func _on_pressed() -> void:
	if item == null:
		return
	Global.hud.changeTexture($TextureRect.texture_normal,"",item.id)

func _remove(id_x):
	if item == null:
		return
	if item.id==id_x:
		$TextureRect.texture_normal = null
		item = null
