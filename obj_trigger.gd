extends Button

@export var needId:int
@export var eventSubTitle:Array[EventTrigger] = []


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	self.pressed.connect(_pressed)
	self.mouse_entered.connect(_mouse_entered)
	self.mouse_exited.connect(_mouse_exited)

func _pressed() -> void:
	if Global.hud.getId() == needId:
		Global.hud.remove_item(needId)
		Global.hud.showDialog()
		
func _mouse_entered() -> void:
	for i in eventSubTitle:
		if Global.hud.getId() == i.id:
			Global.hud.changeSubText(i.subtitle)
	pass
func _mouse_exited():
	Global.hud.clearSubText()
