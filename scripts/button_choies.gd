extends Button

var dialog: EventDialog

func keepdata(d):
	dialog = d
func _on_pressed() -> void:
	Global.hud._run_dialog_type(dialog)
	Global.hud._clear_choies_list()
	pass # Replace with function body.
