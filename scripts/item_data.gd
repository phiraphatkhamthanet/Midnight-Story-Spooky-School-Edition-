extends Resource
class_name ItemData

## ไอดีไม่ซ้ำกันของไอเทม ใช้เทียบตอนเช็คว่ามีของชิ้นนี้อยู่หรือยัง
@export var id: String = ""
## ชื่อที่โชว์ให้ผู้เล่นเห็น
@export var item_name: String = ""
## ไอคอนที่โชว์ใน inventory bar
@export var icon: Texture2D
## คำอธิบาย เผื่อทำ tooltip หรือ dialog ตอนเก็บของ
@export_multiline var description: String = ""
