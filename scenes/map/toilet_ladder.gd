extends CanvasItem

## ต้องตรงกับ Interactable Id ของตัวที่จะ trigger ให้ node นี้โชว์ขึ้นมา
@export var interactable_id: String = ""

func _ready() -> void:
	if interactable_id == "":
		return
	if GameState.is_triggered(interactable_id):
		show()
	else:
		hide()
	GameState.interactable_triggered.connect(_on_interactable_triggered)


func _on_interactable_triggered(id: String) -> void:
	if id == interactable_id:
		show()
