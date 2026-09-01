extends CharacterBody2D

@onready var ani_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var nav: NavigationAgent2D = $NavigationAgent2D
@onready var walk_sound: AudioStreamPlayer = $Walk

const SPEED = 200.0

func _ready() -> void:
	if GameState.spawn_point_name != "":
		var scene_root := get_tree().current_scene
		var target := scene_root.get_node_or_null("SpawnPoints/" + GameState.spawn_point_name)

		if target:
			global_position = target.global_position

		GameState.spawn_point_name = ""


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("click"):
		_set_target_position()


func _set_target_position() -> void:
	nav.target_position = get_global_mouse_position()


@warning_ignore("unused_parameter")
func _physics_process(delta: float) -> void:

	if nav.is_navigation_finished():
		velocity = Vector2.ZERO
		walk_sound.stop()
	else:
		var next_path_position: Vector2 = nav.get_next_path_position()
		velocity = global_position.direction_to(next_path_position) * SPEED
		
		if not walk_sound.playing:
			walk_sound.play()

	_set_animation()
	move_and_slide()


func _set_animation() -> void:
	if velocity.x > 0:
		ani_sprite.flip_h = true
	elif velocity.x < 0:
		ani_sprite.flip_h = false

	if velocity.length() > 0:
		ani_sprite.play("Walk")
	else:
		ani_sprite.play("Idle")
