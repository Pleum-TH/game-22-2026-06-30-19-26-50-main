extends Node2D

@export var mob_scene: PackedScene
var score

func _ready():
	# สัญญาณ HUD start_game ถูกเชื่อมต่อใน main.tscn แล้ว จึงไม่ต้องเขียนโค้ดต่อตรงนี้
	pass

func game_over():
	$ScoreTimer.stop()
	$MobTimer.stop()
	$HUD.show_game_over()
	$Music.stop()
	$DeathSound.play()

func new_game():
	# ลบมอนสเตอร์เก่าทั้งหมดออกไปก่อน
	get_tree().call_group("mobs", "queue_free")
	
	score = 0
	$Player.start($StartPosition.position)
	$StartTimer.start()
	
	$HUD.update_score(score)
	$HUD.show_message("Get Ready")
	$Music.play()

func _on_start_timer_timeout():
	$MobTimer.start()
	$ScoreTimer.start()

func _on_score_timer_timeout():
	score += 1
	$HUD.update_score(score)

func _on_mob_timer_timeout():
	# 1. สร้าง Instance ของ Mob (เสกมอนสเตอร์จากแม่พิมพ์)
	var mob = mob_scene.instantiate()

	# 2. สุ่มตำแหน่งบนเส้นขอบจอ MobPath
	var mob_spawn_location = $MobPath/MobSpawnLocation
	mob_spawn_location.progress_ratio = randf()

	# 3. กำหนดทิศทางให้หันหน้าเข้าหาจุดกึ่งกลางของจอ
	var direction = mob_spawn_location.rotation + PI / 2

	# 4. ตั้งค่าตำแหน่งของมอนสเตอร์ตามจุดที่สุ่มได้
	mob.position = mob_spawn_location.position

	# 5. สุ่มมุมเบี่ยงเบนเพิ่มนิดหน่อยเพื่อให้ทิศทางไม่ซ้ำซาก
	direction += randf_range(-PI / 4, PI / 4)
	mob.rotation = direction

	# 6. สุ่มความเร็วในการวิ่งให้กับมอนสเตอร์
	var velocity = Vector2(randf_range(150.0, 250.0), 0.0)
	mob.linear_velocity = velocity.rotated(direction)

	# 7. เพิ่มมอนสเตอร์เข้าไปในฉากหลัก
	add_child(mob)
