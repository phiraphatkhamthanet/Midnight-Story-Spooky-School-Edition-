extends Node2D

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
