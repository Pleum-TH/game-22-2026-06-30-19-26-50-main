extends RigidBody2D

func _ready():
	# สั่งให้สุ่มเล่นแอนิเมชันจากที่เราตั้งไว้ 3 ท่าตอนที่มันเกิดมา
	var mob_types = $AnimatedSprite2D.sprite_frames.get_animation_names()
	$AnimatedSprite2D.play(mob_types[randi() % mob_types.size()])

# ฟังก์ชันนี้จะถูกเรียกเมื่อมอนสเตอร์หลุดออกนอกหน้าจอ
func _on_visible_on_screen_notifier_2d_screen_exited():
	queue_free() # สั่งลบมอนสเตอร์ตัวนี้ทิ้งทันทีเพื่อไม่ให้หนักเครื่อง
