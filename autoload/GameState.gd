extends Node

var spawn_point_name: String = ""
var triggered_interactables: Array[String] = []
var events_done: Dictionary = {}
signal interactable_triggered(id: String)
var finish_ranad: bool = false

func is_event_done(event_id: String) -> bool:
	return events_done.get(event_id, false)


func set_event_done(event_id: String) -> void:
	events_done[event_id] = true

func finish_event() -> void:
	GameState.finish_ranad = true
	print("Finish_ranad completed")

func mark_triggered(id: String) -> void:
	if id == "" or triggered_interactables.has(id):
		return
	triggered_interactables.append(id)
	interactable_triggered.emit(id)

func is_triggered(id: String) -> bool:
	return triggered_interactables.has(id)
