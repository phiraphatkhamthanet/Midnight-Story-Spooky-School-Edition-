extends Panel

@onready var icon:TextureRect = $icon
@onready var line:Label = $line

var hold_id:int = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.holdmouse = self
	icon.texture = null
	line.text = ""
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position = get_global_mouse_position()
	pass

func changeTexture(texture,title,id):
	
	icon.texture = texture
	hold_id = id
	$line.text = title
	pass
