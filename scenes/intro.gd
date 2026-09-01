extends Node2D

@onready var first_in: Control = $First_in
@onready var second_in: Control = $Second_in

var i := 1
var current_dialog := 1


func _ready() -> void:
	$CanvasLayer.visible = true
	var mat = $CanvasLayer/ColorRect.material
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
	$CanvasLayer.visible = false
	# ซ่อน First_in ทุก Label
	for n in range(1, 7):
		first_in.get_node("Label%d" % n).hide()

	# ซ่อน Second_in ทุก Label
	for n in range(1, 7):
		second_in.get_node("Label%d" % n).hide()

	# เริ่มที่ First_in Label1
	first_in.show()
	first_in.get_node("Label1").show()


func _on_next_pressed() -> void:

	# =========================
	# First Intro
	# =========================
	if current_dialog == 1:

		# ซ่อน Label ปัจจุบัน
		var current_label = first_in.get_node("Label%d" % i)
		

		i += 1

		# ยังมี Label ต่อไป
		if i <= 6:
			var next_label = first_in.get_node("Label%d" % i)
			next_label.show()

		# First_in จบ
		else:
			first_in.hide()

			# เริ่ม Second_in
			current_dialog = 2
			i = 1

			second_in.show()
			second_in.get_node("Label1").show()


	# =========================
	# Second Intro
	# =========================
	elif current_dialog == 2:

		var current_label = second_in.get_node("Label%d" % i)
		

		i += 1

		if i <= 6:
			var next_label = second_in.get_node("Label%d" % i)
			next_label.show()

		else:
			$Second_in.hide()
			$warn.show()
			$Next.hide()
			$Start.show()

			# Intro จบ
			print("Intro จบแล้ว")



func _on_start_pressed() -> void:
	$CanvasLayer.visible = true
	var mat = $CanvasLayer/ColorRect.material
	mat.set_shader_parameter("fade",4)
	await get_tree().create_timer(0.25).timeout
	mat.set_shader_parameter("fade",3)
	await get_tree().create_timer(0.25).timeout
	mat.set_shader_parameter("fade",2)
	await get_tree().create_timer(0.25).timeout
	mat.set_shader_parameter("fade",1)
	await get_tree().create_timer(0.25).timeout
	mat.set_shader_parameter("fade",0)
	await get_tree().create_timer(1.0).timeout
	get_tree().change_scene_to_file("res://scenes/map/map.tscn")
