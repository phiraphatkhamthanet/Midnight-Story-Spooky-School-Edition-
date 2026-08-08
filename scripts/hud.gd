extends Control

signal fire_remove(id)
signal finished(id)

@onready var icon:TextureRect = $hold/icon
@onready var line:Label = $hold/line
@onready var hold:Panel = $hold
@onready var interact:Panel = $Panel/interact
@onready var dialog:Panel = $Panel/dialog
@onready var gainS:Panel = $gain
@onready var gainSIcon:TextureRect = $gain/icon
@onready var gainSTitle:Label = $gain/title
@onready var gainSSubtitle:Label = $gain/subtitle
@onready var eventsubtitle:Label = $Panel/event
@onready var hotbar:GridContainer = $Panel/interact/hotbar
@onready var choieslist:VBoxContainer = $Panel/dialog/choies
@onready var latterDisplayTimer:Timer = $latterDisplayTimer
@onready var cooldownGainItem:Timer = $cooldownGainItem

const tampButtonChoies = preload("res://scenes/button_choies.tscn")

var hold_id:int = 0
var list_dialog = []
var latter_index = 0
var dialogList: Array[EventDialog]
var dialogLine = 0
var keepTriggerId = 0

var canSkipGainItem = true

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
						_finished_subtitle()
		elif Global.state_type == Global.stateType.GAIN:
			if canSkipGainItem:
				gainS.visible = false
				Global.state_type = Global.stateType.DIALOG
				_finished_subtitle()
			pass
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

func runDisplaySubtitle(str):
	dialog.visible = false
	list_dialog.append_array(str)
	displaySubtitle()
	pass

func runChoies(dis,dia):
	if dia.size() != dis.size():
		print("invaild choies")
		return
	dialog.visible = true
	for i in dis.size():
		var buttcho = tampButtonChoies.instantiate()
		buttcho.text += dis[i]
		buttcho.keepdata(dia[i])
		choieslist.add_child(buttcho)

func displaySubtitle():
	if list_dialog.size() != 0:
		eventsubtitle.text += list_dialog[0][latter_index]
		latter_index += 1
		if latter_index >= list_dialog[0].length():
			return
		latterDisplayTimer.start()
	pass


func _on_latter_display_timer_timeout() -> void:
	displaySubtitle()

func _turnbackhud():
	interact.visible = true
	dialog.visible = false
	Global.state_type = Global.stateType.NONE

func _run_dialog_type(d):
	var evd = EventDialog.DialogType
	match d.dialog_type:
		evd.LOG:
			runDisplaySubtitle(d.text)
		evd.CHOICE:
			runChoies(d.text,d.choices)
		evd.GAIN:
			runDisplayGain(d.text[0],d.gain)
		evd.GOTO:
			print("GOTO")
		evd.END:
			print("END")
		_:
			print("Unknown state!")

func _run_dialog(dl):
	dialogList = dl
	_run_dialog_type(dialogList[0])

func _finished_subtitle():
	if (dialogLine+1) == dialogList.size():
		_turnbackhud()
		dialogLine = 0
	else:
		dialogLine += 1
		_run_dialog_type(dialogList[dialogLine])
	pass

func _clear_choies_list():
	for child in choieslist.get_children():
		child.queue_free()

func runDisplayGain(texttitle,item):
	gainSIcon.texture = item.icon
	gainSTitle.text = texttitle
	gainSSubtitle.text = item.name
	gainS.visible = true
	canSkipGainItem = false
	Global.state_type = Global.stateType.GAIN
	cooldownGainItem.start()
	for h in hotbar.get_children():
		if h.item == null:
			h.item = item
			h._updateicon()
			break
		pass

func _on_cooldown_gain_item_timeout() -> void:
	canSkipGainItem = true
