extends CanvasLayer
class_name EndingChoice
@export_category("Event")
@export var event_id: String = "Finish_ranad"

signal choose_find_friend
signal choose_escape

@onready var panel: Panel = $Panel
@onready var find_friend_button: Button = $Panel/FindFriendButton
@onready var escape_button: Button = $Panel/EscapeButton

func _ready() -> void:
	$ColorRect.visible = true
	var mat = $ColorRect.material
	mat.set_shader_parameter("fade",0)
	await get_tree().create_timer(0.5).timeout
	mat.set_shader_parameter("fade",1)
	await get_tree().create_timer(0.25).timeout
	mat.set_shader_parameter("fade",2)
	await get_tree().create_timer(0.25).timeout
	mat.set_shader_parameter("fade",3)
	await get_tree().create_timer(0.25).timeout
	mat.set_shader_parameter("fade",4)
	await get_tree().create_timer(0.25).timeout
	$ColorRect.visible = false
	process_mode = Node.PROCESS_MODE_ALWAYS
	find_friend_button.pressed.connect(_on_find_friend_pressed)
	escape_button.pressed.connect(_on_escape_pressed)


func _on_find_friend_pressed() -> void:
	get_tree().change_scene_to_file(
				"res://scenes/map/map.tscn"
			)

func _on_escape_pressed() -> void:
	if GameState.is_event_done(event_id):
		get_tree().change_scene_to_file(
				"res://scenes/true_ending.tscn"
			)
	else:
		get_tree().change_scene_to_file(
				"res://scenes/escape_ending.tscn"
			)
