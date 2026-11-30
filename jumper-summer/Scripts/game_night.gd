extends Node2D

var flag_checkpoints := 4
var night_door1_entered := false
var night_door2_entered := false
var night_door3_entered := false

func _ready() -> void:
	get_tree().paused = false
	$CanvasLayer/Fade_transition.hide()
	$CanvasLayer/Tracker/HBoxContainer/Flag1.modulate.a = 0.25
	$CanvasLayer/Tracker/HBoxContainer/Flag2.modulate.a = 0.25
	$CanvasLayer/Tracker/HBoxContainer/Flag3.modulate.a = 0.25
	$CanvasLayer/Tracker/HBoxContainer/Flag4.modulate.a = 0.25
	$CanvasLayer/Water_transition/AnimatedSprite2D.play("fade_out")
	await $CanvasLayer/Water_transition/AnimatedSprite2D.animation_finished
	$CanvasLayer/Water_transition.hide()

func _process(delta: float) -> void:
	pass

func _on_create_detector_body_entered(body: Node2D) -> void:
	if body.is_in_group("Crate"):
		body.collision_layer = 1
		body.collision_mask = 1  

func _on_create_detector_body_exited(body: Node2D) -> void:
	if body.is_in_group("Crate"):
		body.collision_layer = 2
		body.collision_mask = 2 

func _on_flag_5_body_entered(body: Node2D) -> void:
	$CanvasLayer/Tracker/HBoxContainer/Flag1.modulate.a = 1.0
	$Flags/NightFlags/Flag5/Ding.playing = true
	flag_checkpoints += 1
	$Flags/NightFlags/Flag5/WaypointMarker.hide()

func _on_area_2d_2_body_entered(body: Node2D) -> void:
	$Pressure_Plates/pressure_plate1/AnimatedSprite2D.play("stepped")
	if night_door1_entered == false:
		night_door1_entered = true
		$Doors/NightDoors/Door2/AnimationPlayer.play("open_door")
		$Doors/NightDoors/Door2/Camera2D.screen_shake(15,8.0)
		await get_tree().create_timer(0.5).timeout
		$Doors/NightDoors/Door2/Camera2D.make_current()
		await get_tree().create_timer(4.0).timeout
		$player/Camera2D.make_current()

func _on_area_2d_3_body_entered(body: Node2D) -> void:
	$Pressure_Plates/pressure_plate2/AnimatedSprite2D.play("stepped")
	if night_door2_entered == false:
		night_door2_entered = true
		$Doors/NightDoors/Door3/AnimationPlayer.play("open_door")
		$Doors/NightDoors/Door3/Camera2D.screen_shake(15,8.0)
		await get_tree().create_timer(0.5).timeout
		$Doors/NightDoors/Door3/Camera2D.make_current()
		await get_tree().create_timer(4.0).timeout
		$player/Camera2D.make_current() 

func _on_flag_6_body_entered(body: Node2D) -> void:
	$CanvasLayer/Tracker/HBoxContainer/Flag2.modulate.a = 1.0
	$Flags/NightFlags/Flag6/Ding.playing = true
	flag_checkpoints += 1
	$Flags/NightFlags/Flag6/WaypointMarker.hide()

func _on_flag_7_body_entered(body: Node2D) -> void:
	$CanvasLayer/Tracker/HBoxContainer/Flag3.modulate.a = 1.0
	$Flags/NightFlags/Flag7/Ding.playing = true
	flag_checkpoints += 1
	$Flags/NightFlags/Flag7/WaypointMarker.hide()

func _on_area_2d_4_body_entered(body: Node2D) -> void:
	$Pressure_Plates/pressure_plate6/AnimatedSprite2D.play("stepped")
	if night_door3_entered == false:
		night_door3_entered = true
		$Doors/NightDoors/Door4/AnimationPlayer.play("open_door")
		$Doors/NightDoors/Door4/Camera2D.screen_shake(15,8.0)
		await get_tree().create_timer(0.5).timeout
		$Doors/NightDoors/Door4/Camera2D.make_current()
		await get_tree().create_timer(4.0).timeout
		$player/Camera2D.make_current() 

func _on_flag_8_body_entered(body: Node2D) -> void:
	$CanvasLayer/Tracker/HBoxContainer/Flag4.modulate.a = 1.0
	$Flags/NightFlags/Flag8/Ding.playing = true
	flag_checkpoints += 1
	$Flags/NightFlags/Flag8/WaypointMarker.hide()
	if flag_checkpoints >= 4:
		$Flags/Flag1/WaypointMarker.hide()
		$Flags/Flag2/WaypointMarker.hide()
		$Flags/Flag3/WaypointMarker.hide()
		$Flags/Flag4/WaypointMarker.hide()
		$Flags/NightFlags/Flag5/WaypointMarker.hide()
		$Flags/NightFlags/Flag6/WaypointMarker.hide()
		$Flags/NightFlags/Flag7/WaypointMarker.hide()
		$Flags/NightFlags/Flag8/WaypointMarker.hide()
		$CanvasLayer/Tracker.hide()
		$CanvasLayer/Water_transition.show()
		$CanvasLayer/Water_transition/AnimatedSprite2D.play("fade_in")
		await $CanvasLayer/Water_transition/AnimatedSprite2D.animation_finished
		$CanvasLayer/Water_transition.hide()
		$Control_Touch_Controls/TouchControls.hide()
		$Doors/NightDoors/Door4/Camera2D.position = Vector2(0, -100)
		$Doors/NightDoors/Door4/Camera2D.zoom = Vector2.ONE
		$Doors/NightDoors/Door4/Camera2D.make_current()
		await get_tree().create_timer(1.5).timeout
		$Doors/NightDoors/Door3/Camera2D.position = Vector2(0, -100)
		$Doors/NightDoors/Door3/Camera2D.zoom = Vector2.ONE
		$Doors/NightDoors/Door3/Camera2D.make_current()
		await get_tree().create_timer(1.5).timeout
		$Tent/tent/Camera2D.zoom = Vector2.ONE
		$Tent/tent/Camera2D.make_current()
		await get_tree().create_timer(1.5).timeout
		$Doors/NightDoors/Door2/Camera2D.position = Vector2(0, -100)
		$Doors/NightDoors/Door2/Camera2D.zoom = Vector2.ONE
		$Doors/NightDoors/Door2/Camera2D.make_current()
		await get_tree().create_timer(1.5).timeout
		$Flags/Flag4/Camera2D.zoom = Vector2.ONE
		$Flags/Flag4/Camera2D.make_current()
		await get_tree().create_timer(1.5).timeout
		$Flags/Flag3/Camera2D.zoom = Vector2.ONE
		$Flags/Flag3/Camera2D.make_current()
		await get_tree().create_timer(1.5).timeout
		$Flags/Flag2/Camera2D.zoom = Vector2.ONE
		$Flags/Flag2/Camera2D.make_current()
		await get_tree().create_timer(1.5).timeout
		$Flags/Flag1/Camera2D.zoom = Vector2.ONE
		$Flags/Flag1/Camera2D.make_current()
		await get_tree().create_timer(1.5).timeout
		$player/Camera2D.make_current()
		await get_tree().create_timer(1.5).timeout
		$player/Camera2D.zoom = Vector2.ONE * 2
		await get_tree().create_timer(1.5).timeout
		$player/Camera2D.zoom = Vector2.ONE
		await get_tree().create_timer(1.5).timeout
		$CanvasLayer/Water_transition.show()
		$CanvasLayer/Water_transition/AnimatedSprite2D.play("fade_in")
		await $CanvasLayer/Water_transition/AnimatedSprite2D.animation_finished
		get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
