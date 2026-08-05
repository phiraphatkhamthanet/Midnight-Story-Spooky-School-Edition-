extends Control

signal fire_remove(id)

@onready var icon:TextureRect = $hold/icon
@onready var line:Label = $hold/line
@onready var hold:Panel = $hold
@onready var interact:Panel = $Panel/interact
@onready var dialog:Panel = $Panel/dialog
@onready var eventsubtitle:Label = $Panel/event
@onready var hotbar:GridContainer = $Panel/interact/hotbar


var hold_id:int = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.hud = self
	clearId()
	pass # Replace with function body.


func showDialog() -> void:
	#interact.visible = false
	#dialog.visible = true
	clearId() 
	pass
	
func clearId() -> void:
	icon.texture = null
	line.text = ""
	hold_id = 0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	hold.position = get_global_mouse_position()
	pass

func changeTexture(texture,title,id):
	icon.texture = texture
	hold_id = id
	line.text = title
	pass

func getId():
	return hold_id
	
func changeSubText(text):
	eventsubtitle.text = text

func clearSubText():
	eventsubtitle.text = ""

func remove_item(id):
	fire_remove.emit(id)
