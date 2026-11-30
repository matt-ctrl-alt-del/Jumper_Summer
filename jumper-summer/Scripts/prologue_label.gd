extends Label

func _ready() -> void:
	var full_text = "Welcome player,
	As you challenge Mt. Gigantic, I must warn you, it is not easy.
	Try to make your way up by manipulating your surroundings, good luck.
	
	Controls:
	Shift - Sprint
	Spacebar - Jump
	A - Move left
	D - Move right
	S - Crouch
	This game can be played in mobile or using a controller.
	Best played with headphones."
		
	text = full_text
	visible_ratio = 0.0
		
	var tween = create_tween()
	tween.tween_property(self,"visible_ratio", 1.0, 8.0)
