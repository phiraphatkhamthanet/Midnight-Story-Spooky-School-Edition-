extends Button



@export var needId:int
@export var eventSubTitle:Array[EventTrigger] = []
@export var dialog:Array[EventDialog] = []

@onready var hud:Control = $"../HUD"

var line = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	self.pressed.connect(_pressed)
	self.mouse_entered.connect(_mouse_entered)
	self.mouse_exited.connect(_mouse_exited)
	hud.finished.connect(_finished_subtitle)

func _pressed() -> void:
	if Global.hud.getId() == needId:
		Global.hud.remove_item(needId)
		Global.hud.showDialog()
		_run_dialog(0)
		
func _mouse_entered() -> void:
	if Global.state_type == Global.stateType.NONE:
		for i in eventSubTitle:
			if Global.hud.getId() == i.id:
				Global.hud.changeSubText(i.subtitle)
	pass
func _mouse_exited():
	if Global.state_type == Global.stateType.NONE:
		Global.hud.clearSubText()

func _finished_subtitle(id):
	if id == needId:
		if (line+1) == dialog.size():
			Global.hud._turnbackhud()
	pass

func _run_dialog(index):
	var d = dialog[index]
	var evd = EventDialog.DialogType
	match d.dialog_type:
		evd.LOG:
			Global.hud.runDisplaySubtitle(d.text,needId)
		evd.CHOICE:
			print("CHOICE")
		evd.GAIN:
			print("GAIN")
		evd.GOTO:
			print("GOTO")
		evd.END:
			print("END")
		_:
			print("Unknown state!")
	
