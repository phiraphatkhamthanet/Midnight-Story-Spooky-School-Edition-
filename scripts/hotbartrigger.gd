extends Panel

@export var id:int
@export var item_name:String
@export var texture:Texture

@onready var hud:Control = $"../../../.."

# Called when the node enters the scene tree for the first time.

func _ready() -> void:
	$TextureRect.pressed.connect(_on_pressed)
	$TextureRect.texture_normal = texture
	hud.fire_remove.connect(_remove)
	pass # Replace with function body.


func _on_pressed() -> void:
	Global.hud.changeTexture($TextureRect.texture_normal,item_name,id)
	pass # Replace with function body.

func _remove(id_x):
	if id==id_x:
		$TextureRect.texture_normal = null
		id = 0
