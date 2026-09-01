extends Node2D

@export_category("Event")
@export var event_id: String = "ghost_fall_event"

@export_category("Click Point")
@export var click_position := Vector2(-0.636, 0.673)
@export var click_radius: float = 50.0

@export_category("Falling")
@export var fall_distance: float = 350.0
@export var fall_duration: float = 0.8

var is_falling := false


func _ready() -> void:
	# ถ้าเคยทำ Event นี้แล้ว
	if GameState.is_event_done(event_id):
		visible = false
		$"../GhostFall2".visible = true
		$"../ItemPickup".visible = true
		$"../ItemPickup".monitoring = true


func _unhandled_input(event: InputEvent) -> void:

	# ป้องกันเล่นซ้ำ
	if GameState.is_event_done(event_id) or is_falling:
		return

	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:

			var mouse_position := get_global_mouse_position()

			if mouse_position.distance_to(click_position) <= click_radius:

				# บันทึกทันทีว่า Event นี้ทำแล้ว
				GameState.set_event_done(event_id)
				
				$"../SoumagesJumpscareV3335600".play()

				await fall()

				# รอ 1 วินาที
				await get_tree().create_timer(1.0).timeout

				# ซ่อน Object
				visible = false

				# แสดง GhostFall2
				$"../GhostFall2".visible = true

				# แสดง ItemPickup
				$"../ItemPickup".visible = true
				$"../ItemPickup".monitoring = true


func fall() -> void:
	is_falling = true

	var target_position := position + Vector2(0, fall_distance)

	var tween := create_tween()
	tween.set_trans(Tween.TRANS_QUAD)
	tween.set_ease(Tween.EASE_IN)

	tween.tween_property(
		self,
		"position",
		target_position,
		fall_duration
	)

	await tween.finished

	is_falling = false
