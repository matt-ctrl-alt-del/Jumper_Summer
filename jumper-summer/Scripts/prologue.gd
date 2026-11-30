extends Control

func _ready() -> void:
	$CanvasLayer/Water_transition/AnimatedSprite2D.play("fade_out")
	await $CanvasLayer/Water_transition/AnimatedSprite2D.animation_finished
	$CanvasLayer/Water_transition.hide()
	await get_tree().create_timer(8.0).timeout
	$CanvasLayer/Water_transition.hide()
	$CanvasLayer/Water_transition/AnimatedSprite2D.play("fade_in")
	await $CanvasLayer/Water_transition/AnimatedSprite2D.animation_finished
	get_tree().change_scene_to_file("res://Scenes/game.tscn")
