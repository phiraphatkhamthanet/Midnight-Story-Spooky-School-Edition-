extends Resource

class_name EventDialog

enum DialogType { LOG, CHOICE, GAIN, GOTO, END }

# 2. Use @export and type hint it with the enum name
@export var dialog_type: DialogType
@export var text: Array[String]
@export var choices: Array[EventDialog]
@export var gain: Items
@export var goto: PackedScene
