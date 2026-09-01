extends Area2D
class_name HorrorDialogueTrigger


@export_category("Dialogue")
@export var speaker: String = "ผี"

@export_multiline var dialogue_text: String = """อย่าหันกลับมา...
ฉันเตือนเธอแล้ว...
ตอนนี้สายไปแล้ว"""


@export_category("Click Interaction")
@export var one_shot: bool = false
@export var mouse_button: MouseButton = MOUSE_BUTTON_LEFT


var used := false


func _ready() -> void:
	input_pickable = true
	input_event.connect(_on_input_event)


func _on_input_event(
	_viewport: Node,
	event: InputEvent,
	_shape_idx: int
) -> void:

	if one_shot and used:
		return

	if event is InputEventMouseButton:
		if event.button_index == mouse_button and event.pressed:
			_open_dialogue()
			get_viewport().set_input_as_handled()


func _open_dialogue() -> void:

	var dialogue = get_tree().get_first_node_in_group("dialogue_ui")

	if dialogue == null:
		push_warning("ไม่พบ HorrorDialogueUI ใน Scene")
		return

	# แยกข้อความตามบรรทัด
	var dialogues: Array[String] = []

	for line in dialogue_text.split("\n"):
		var clean_line := line.strip_edges()

		if clean_line != "":
			dialogues.append(clean_line)

	if dialogues.is_empty():
		return

	# ส่งข้อความทั้งหมดไปให้ Dialogue UI
	dialogue.show_dialogue(speaker, dialogues)

	used = true
