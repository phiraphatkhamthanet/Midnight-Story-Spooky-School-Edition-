extends Node2D

@export_category("Event")
@export var event_id: String = "Finish_ranad"
@onready var camera: Camera2D = get_tree().get_first_node_in_group("Camera")
var life = 4
var correct_sequence = [6, 8, 9, 10, 9, 8, 9, 9, 10, 9, 8, 6]
var current_index := 0
var i = 0

func _ready() -> void:
	$GhostMirror5.self_modulate.a = 0.0
	$GhostMirror5.visible = true
	# ถ้าเคยทำ Event นี้แล้ว
	if GameState.is_event_done(event_id):
		get_tree().change_scene_to_file(
				"res://scenes/map/music_room.tscn"
			)

func check_note(note: int):
	if note == correct_sequence[current_index]:
		current_index += 1

		# กดถูกครบทุกตัว
		if current_index >= correct_sequence.size():
			print("🎉 กดถูกทั้งหมด!")
			sequence_complete()
			current_index = 0
			GameState.set_event_done(event_id)
			$PlayEasy.visible = true
			$Control.visible = false
			$Control2.visible = false
			$exit.visible = false
			$yay.play()
			await get_tree().create_timer(3.4).timeout
			GameState.finish_ranad = true
			get_tree().change_scene_to_file(
				"res://scenes/map/music_room.tscn"
			)
			return  # สำคัญมาก ป้องกันไม่ให้ไปเข้าเงื่อนไขผิดด้านล่าง

	else:
		# กดผิด
		camera.trigger_shake()
		life -= 1
		current_index = 0

		var line = get_node("RedThreadLine%d" % (i + 1))
		line.visible = false
		i += 1
		
		$GhostMirror5.self_modulate.a += 0.1

		$Jump.play()

		if life == 0:
			$Jump_die.play()
			$Control.visible = false
			$Control2.visible = false
			$JumpNangrum.visible = true
			$exit.visible = false

			await get_tree().create_timer(7.6).timeout
			get_tree().change_scene_to_file(
				"res://scenes/map/music_room.tscn"
			)
		
func sequence_complete():
	print("เพลงสำเร็จ!")


func _on_button_pressed() -> void:
	$Control/Button/AudioStreamPlayer2D.play()
	check_note(1)

func _on_button_2_pressed() -> void:
	$Control/Button2/AudioStreamPlayer2D.play()
	check_note(2)

func _on_button_3_pressed() -> void:
	$Control/Button3/AudioStreamPlayer2D.play()
	check_note(3)

func _on_button_4_pressed() -> void:
	$Control/Button4/AudioStreamPlayer2D.play()
	check_note(4)

func _on_button_5_pressed() -> void:
	$Control/Button5/AudioStreamPlayer2D.play()
	check_note(5)

func _on_button_6_pressed() -> void:
	$Control/Button6/AudioStreamPlayer2D.play()
	check_note(6)

func _on_button_7_pressed() -> void:
	$Control/Button7/AudioStreamPlayer2D.play()
	check_note(7)

func _on_button_8_pressed() -> void:
	$Control/Button8/AudioStreamPlayer2D.play()
	check_note(8)

func _on_button_9_pressed() -> void:
	$Control/Button9/AudioStreamPlayer2D.play()
	check_note(9)

func _on_button_10_pressed() -> void:
	$Control/Button10/AudioStreamPlayer2D.play()
	check_note(10)

func _on_button_11_pressed() -> void:
	$Control/Button11/AudioStreamPlayer2D.play()
	check_note(11)

func _on_button_12_pressed() -> void:
	$Control/Button12/AudioStreamPlayer2D.play()
	check_note(12)

func _on_button_13_pressed() -> void:
	$Control/Button13/AudioStreamPlayer2D.play()
	check_note(13)

func _on_button_14_pressed() -> void:
	$Control/Button14/AudioStreamPlayer2D.play()
	check_note(14)

func _on_button_15_pressed() -> void:
	$Control/Button15/AudioStreamPlayer2D.play()
	check_note(15)

func _on_button_16_pressed() -> void:
	$Control/Button16/AudioStreamPlayer2D.play()
	check_note(16)

func _on_button_17_pressed() -> void:
	$Control/Button17/AudioStreamPlayer2D.play()
	check_note(17)

func _on_button_18_pressed() -> void:
	$Control/Button18/AudioStreamPlayer2D.play()
	check_note(18)

func _on_button_19_pressed() -> void:
	$Control/Button19/AudioStreamPlayer2D.play()
	check_note(19)

func _on_button_20_pressed() -> void:
	$Control/Button20/AudioStreamPlayer2D.play()
	check_note(20)

func _on_button_21_pressed() -> void:
	$Control/Button21/AudioStreamPlayer2D.play()
	check_note(21)
