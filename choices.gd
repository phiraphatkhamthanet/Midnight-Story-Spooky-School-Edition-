extends Button
@export var id:int
@export var item_name: String

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	self.pressed.connect(_on_pressed)
	pass # Replace with function body.


func _on_pressed() -> void:
	Global.hud.changeTexture(null,item_name,id)
	pass # Replace with function body.
