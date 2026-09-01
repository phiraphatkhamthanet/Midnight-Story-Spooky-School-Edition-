extends Node2D

@export_category("Event")
@export var event_id: String = "Finish_ranad"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if GameState.is_event_done(event_id):
		$Npc.visible = false
		$DialogueTrigger.monitoring = false
		$DialogueTrigger.visible = false
		$DialogueTrigger.monitorable = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
