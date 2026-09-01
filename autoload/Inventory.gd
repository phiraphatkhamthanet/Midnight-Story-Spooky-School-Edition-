extends Node

## ยิงทุกครั้งที่ inventory เปลี่ยน (เพิ่ม/ลบ) ให้ HUD ฟังแล้ว refresh ตัวเอง
signal inventory_changed
## ยิงตอนเพิ่มไอเทมสำเร็จ เผื่ออยากเล่น popup/dialog "ได้รับ XXX"
signal item_added(item: ItemData)

var items: Array[ItemData] = []

func add_item(item: ItemData) -> bool:
	if item == null:
		return false
	if has_item(item.id):
		return false
	items.append(item)
	item_added.emit(item)
	inventory_changed.emit()
	return true

func remove_item(id: String) -> void:
	for i in items:
		if i.id == id:
			items.erase(i)
			break
	inventory_changed.emit()


func has_item(id: String) -> bool:
	for i in items:
		if i.id == id:
			return true
	return false

func get_item(id: String) -> ItemData:
	for i in items:
		if i.id == id:
			return i
	return null
