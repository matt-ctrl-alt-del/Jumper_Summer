extends Node2D

var flag_checkpoints := 0
var door_closed_already := false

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

func _on_fall_killzone_body_entered(body: Node2D) -> void:
	if body.name == "player":
		body.respawn()

func _on_flag_1_body_entered(body: Node2D) -> void:
	if body.name == "player" and $CanvasLayer/Tracker/HBoxContainer/Flag1.modulate.a < 1.00:
		$CanvasLayer/Tracker/HBoxContainer/Flag1.modulate.a = 1.00
		$Flags/Flag1/Ding.playing = true
		$Flags/Flag1/WaypointMarker.hide()
		flag_checkpoints += 1
		open_door1()

func _on_water_1_killzone_body_entered(body: Node2D) -> void:
	if body.name == "player":
		$map/Particles/Water1OneShot.emitting = true
		body.respawn()

func _on_water_1_killzone_2_body_entered(body: Node2D) -> void:
	if body.name == "player":
		$map/Particles/Water1OneShot2.emitting = true
		body.respawn()

func _on_flag_2_body_entered(body: Node2D) -> void:
	if body.name == "player" and $CanvasLayer/Tracker/HBoxContainer/Flag2.modulate.a < 1.00:
		$CanvasLayer/Tracker/HBoxContainer/Flag2.modulate.a = 1.00
		$Flags/Flag2/Ding.playing = true
		$Flags/Flag2/WaypointMarker.hide()
		flag_checkpoints += 1
		open_door1()

func _on_flag_3_body_entered(body: Node2D) -> void:
	if body.name == "player" and $CanvasLayer/Tracker/HBoxContainer/Flag3.modulate.a < 1.00:
		$CanvasLayer/Tracker/HBoxContainer/Flag3.modulate.a = 1.00
		$Flags/Flag3/Ding.playing = true
		$Flags/Flag3/WaypointMarker.hide()
		flag_checkpoints += 1
		open_door1()

func _on_flag_4_body_entered(body: Node2D) -> void:
	if body.name == "player" and $CanvasLayer/Tracker/HBoxContainer/Flag4.modulate.a < 1.00:
		$CanvasLayer/Tracker/HBoxContainer/Flag4.modulate.a = 1.00
		$Flags/Flag4/Ding.playing = true
		$Flags/Flag4/WaypointMarker.hide()
		flag_checkpoints += 1
		open_door1()

func _on_water_1_killzone_3_body_entered(body: Node2D) -> void:
	if body.name == "player":
		$map/Particles/Water1OneShot3.emitting = true
		body.respawn()

func _on_killzone_4_body_entered(body: Node2D) -> void:
	if body.name == "player":
		$map/Particles/Water10.emitting = true
		body.respawn()

func _on_killzone_5_body_entered(body: Node2D) -> void:
	if body.name == "player":
		$map/Particles/Water12.emitting = true
		body.respawn()

func _on_water_1_killzone_4_body_entered(body: Node2D) -> void:
	if body.name == "player":
		$map/Particles/Water14.emitting = true
		body.respawn()

func _on_water_1_killzone_5_body_entered(body: Node2D) -> void:
	if body.name == "player":
		$map/Particles/Water15.emitting = true
		body.respawn()

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "player":
		$player/Camera2D.screen_shake(6,10.0)
		$player/Camera2D.zoom = Vector2.ONE * 2.5
		await get_tree().create_timer(0.60).timeout
		$player/Camera2D.zoom = Vector2.ONE * 2.0
		await get_tree().create_timer(0.60).timeout
		$player/Camera2D.zoom = Vector2.ONE * 1.5
		await get_tree().create_timer(0.60).timeout
		$player/Camera2D.zoom = Vector2.ONE * 1
		await get_tree().create_timer(0.60).timeout
		$player/Camera2D.zoom = Vector2.ONE * 0.75
		await get_tree().create_timer(0.60).timeout
		$player/Camera2D.zoom = Vector2.ONE * 0.60
  
func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.name == "player":
		$player/Camera2D.zoom = Vector2.ONE * 0.75
		await get_tree().create_timer(0.25).timeout
		$player/Camera2D.zoom = Vector2.ONE * 1
		await get_tree().create_timer(0.25).timeout
		$player/Camera2D.zoom = Vector2.ONE * 1.5
		await get_tree().create_timer(0.25).timeout
		$player/Camera2D.zoom = Vector2.ONE * 2.0
		await get_tree().create_timer(0.25).timeout
		$player/Camera2D.zoom = Vector2.ONE * 2.5
		await get_tree().create_timer(0.25).timeout
		$player/Camera2D.zoom = Vector2.ONE * 3.0

func open_door1():
	if flag_checkpoints >= 4:
		print("All checkpoints completed!")
		$Flags/Flag1/WaypointMarker.hide()
		$Flags/Flag2/WaypointMarker.hide()
		$Flags/Flag3/WaypointMarker.hide()
		$Flags/Flag4/WaypointMarker.hide()
		$CanvasLayer/Tracker.hide()
		$Doors/Door1/Camera2D.screen_shake(15,8.0)
		$Doors/Door1/Camera2D.position = Vector2(0, -100)
		await get_tree().create_timer(0.5).timeout
		$Doors/Door1/Camera2D.make_current()
		$Doors/Door1/AnimationPlayer.play("open_door")
		await get_tree().create_timer(4.0).timeout
		$CanvasLayer/Tracker.show()
		$Flags/Flag1/WaypointMarker.show()
		$Flags/Flag2/WaypointMarker.show()
		$Flags/Flag3/WaypointMarker.show()
		$Flags/Flag4/WaypointMarker.show()
		$player/Camera2D.make_current()
	else:
		print("Not enough checkpoints completed.")

func _on_close_door_detector_body_entered(body: Node2D) -> void:
	if door_closed_already == false:
		$Flags/Flag1/WaypointMarker.hide()
		$Flags/Flag2/WaypointMarker.hide()
		$Flags/Flag3/WaypointMarker.hide()
		$Flags/Flag4/WaypointMarker.hide()
		$CanvasLayer/Tracker.hide()
		$Doors/Door1/Camera2D.position = Vector2(0, -100)
		$Doors/Door1/Camera2D.screen_shake(15,8.0)
		await get_tree().create_timer(0.5).timeout
		$Doors/Door1/Camera2D.make_current()
		$Doors/Door1/AnimationPlayer.play("close_door")
		await get_tree().create_timer(4.0).timeout
		$CanvasLayer/Tracker.show()
		$Flags/Flag1/WaypointMarker.show()
		$Flags/Flag2/WaypointMarker.show()
		$Flags/Flag3/WaypointMarker.show()
		$Flags/Flag4/WaypointMarker.show()
		$player/Camera2D.make_current()
		door_closed_already = true
	else:
		pass

func _on_tent_body_entered(body: Node2D) -> void:
	print("Body entered.")
	$CanvasLayer/Water_transition.show()
	$CanvasLayer/Water_transition/AnimatedSprite2D.play("fade_in")
	await $CanvasLayer/Water_transition/AnimatedSprite2D.animation_finished
	$CanvasLayer/Water_transition.hide()
	get_tree().change_scene_to_file("res://Scenes/game_night.tscn")
