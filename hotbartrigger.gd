extends Panel


@export var id:int
@export var item_name:String
@export var texture:Texture



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$TextureRect.pressed.connect(_on_pressed)
	$TextureRect.texture_normal = texture
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_pressed() -> void:
	Global.holdmouse.changeTexture($TextureRect.texture_normal,item_name,id)
	pass # Replace with function body.
