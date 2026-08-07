extends Control

signal fire_remove(id)
signal finished(id)

@onready var icon:TextureRect = $hold/icon
@onready var line:Label = $hold/line
@onready var hold:Panel = $hold
@onready var interact:Panel = $Panel/interact
@onready var dialog:Panel = $Panel/dialog
@onready var eventsubtitle:Label = $Panel/event
@onready var hotbar:GridContainer = $Panel/interact/hotbar

@onready var latterDisplayTimer:Timer = $latterDisplayTimer


var hold_id:int = 0
var list_dialog = []
var latter_index = 0

var keepTriggerId = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.hud = self
	clearId()
	pass # Replace with function body.


func showDialog() -> void:
	interact.visible = false
	#dialog.visible = true
	Global.state_type = Global.stateType.DIALOG
	clearId()
	eventsubtitle.text = ""
	pass
	
func clearId() -> void:
	icon.texture = null
	line.text = ""
	hold_id = 0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	hold.position = get_global_mouse_position()
	if Input.is_action_just_pressed("click"):
		if Global.state_type == Global.stateType.DIALOG:
			if list_dialog.size() != 0:
				if (latter_index < list_dialog[0].length()):
					latter_index = list_dialog[0].length()
					eventsubtitle.text = list_dialog[0]
					latterDisplayTimer.stop()
				else:
					list_dialog.pop_front()
					clearSubText()
					displaySubtitle()
					if list_dialog.size() == 0:
						finished.emit(keepTriggerId)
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
	latter_index = 0

func remove_item(id):
	fire_remove.emit(id)

func runDisplaySubtitle(str,id):
	keepTriggerId = id
	list_dialog.append_array(str)
	displaySubtitle()
	pass

func finished_subtitle():
	pass	

func displaySubtitle():
	if list_dialog.size() != 0:
		eventsubtitle.text += list_dialog[0][latter_index]
		latter_index += 1
		if latter_index >= list_dialog[0].length():
			finished_subtitle()
			return
		latterDisplayTimer.start()
	pass


func _on_latter_display_timer_timeout() -> void:
	displaySubtitle()

func _turnbackhud():
	interact.visible = true
	dialog.visible = false
	Global.state_type = Global.stateType.NONE
