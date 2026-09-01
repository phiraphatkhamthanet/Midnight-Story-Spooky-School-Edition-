extends CanvasLayer
class_name HorrorDialogue

@onready var panel: Control = $DialoguePanel
@onready var speaker_label: Label = $DialoguePanel/Speaker
@onready var text_label: Label = $DialoguePanel/Text

var is_open := false
var current_dialogues: Array[String] = []
var current_index := 0


func _ready() -> void:
	add_to_group("dialogue_ui")
	panel.hide()
	process_mode = Node.PROCESS_MODE_ALWAYS


# เปิด Dialogue
# dialogues สามารถส่งมาเป็นหลายข้อความได้
func show_dialogue(speaker: String, dialogues: Array[String]) -> void:
	if dialogues.is_empty():
		return

	current_dialogues = dialogues
	current_index = 0

	speaker_label.text = speaker if speaker.strip_edges() != "" else "???"
	text_label.text = current_dialogues[current_index]

	panel.show()
	is_open = true

	# หยุดเกมตอน Dialogue เปิด
	get_tree().paused = true


# ไปข้อความถัดไป
func next_dialogue() -> void:
	if not is_open:
		return

	current_index += 1

	# ถ้าหมดข้อความแล้ว ให้ปิด Dialogue
	if current_index >= current_dialogues.size():
		hide_dialogue()
		return

	# แสดงข้อความถัดไป
	text_label.text = current_dialogues[current_index]


# ปิด Dialogue
func hide_dialogue() -> void:
	panel.hide()
	is_open = false

	current_dialogues.clear()
	current_index = 0

	get_tree().paused = false


func _unhandled_input(event: InputEvent) -> void:
	if not is_open:
		return

	# คลิกซ้าย = ข้อความถัดไป
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			next_dialogue()
			get_viewport().set_input_as_handled()
			return

	# กด Enter = ข้อความถัดไป
	if event.is_action_pressed("ui_accept"):
		next_dialogue()
		get_viewport().set_input_as_handled()
