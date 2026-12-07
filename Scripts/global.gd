extends Node2D

func quick_tween(object, property, value, speed) -> Tween:
	var tween = get_tree().create_tween()
	tween.tween_property(object, property, value, speed)
	tween.play()
	return tween
