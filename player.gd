extends Area2D
signal hit

@export var speed = 400 # How fast the player will move (pixels/sec).
var screen_size = Vector2.ZERO # Size of the game window.

func _ready():
	screen_size = get_viewport_rect().size
	if screen_size == Vector2.ZERO:
		screen_size = Vector2(480, 720)
	
func _process(delta):
	var velocity = Vector2.ZERO # เวกเตอร์ความเร็วเริ่มต้น (0, 0)
	

	# ตรวจสอบการกดปุ่ม (ต้องไปตั้งค่า Input Map ใน Project Settings ก่อน)
	if Input.is_action_pressed("move_right"):
		velocity.x += 1
	if Input.is_action_pressed("move_left"):
		velocity.x -= 1
	if Input.is_action_pressed("move_down"):
		velocity.y += 1
	if Input.is_action_pressed("move_up"):
		velocity.y -= 1



	
	# ถ้ามีการกดปุ่มขยับตัว
	if velocity.length() > 0:
		velocity = velocity.normalized() * speed
		$AnimatedSprite2D.play() # สั่งให้แอนิเมชันเล่น
	else:
		$AnimatedSprite2D.stop() # สั่งให้แอนิเมชันหยุดเมื่อไม่ขยับ

	# อัปเดตตำแหน่งของตัวละคร
	position += velocity * delta
	# จำกัดขอบเขตไม่ให้ตัวละครเดินทะลุออกนอกหน้าจอ
	position = position.clamp(Vector2.ZERO, screen_size)
# เลือกเล่นแอนิเมชันเดินซ้าย-ขวา หรือ เดินขึ้น-ลง
	if velocity.x != 0:
		$AnimatedSprite2D.animation = "walk"
		$AnimatedSprite2D.flip_v = false
		$AnimatedSprite2D.flip_h = velocity.x < 0 # พลิกภาพแนวนอนถ้าเดินไปทางซ้าย
	elif velocity.y != 0:
		$AnimatedSprite2D.animation = "up"
		$AnimatedSprite2D.flip_v = false # พลิกภาพแนวตั้งถ้าเดินลงด้านล่าง


func _on_body_entered(body):
	hide()
	hit.emit()
	$CollisionShape2D.set_deferred("disabled", true)
	hit.emit() # ส่งสัญญาณเตือนออกไปว่าโดนชนแล้ว
	
	# ปิดการทำงานของกล่องชน (Collision) เพื่อป้องกันการคำนวณการชนซ้ำซ้อนในเฟรมเดียวกัน
	# (ต้องใช้ set_deferred เพราะไม่สามารถปรับค่าทางฟิสิกส์ระหว่างที่มีการเกิดการชนขึ้นตรงๆ ได้)
	$CollisionShape2D.set_deferred("disabled", true)

func start(pos):
	position = pos # ย้ายตัวละครผู้เล่นกลับไปจุดเริ่มต้น (pos)
	show() # แสดงตัวละครกลับมา
	$CollisionShape2D.disabled = false # เปิดใช้งานกล่องชนอีกครั้ง	
	
	
	
