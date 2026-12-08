extends Node2D

signal interaction_ended

var can_interact = true

func set_interaction(interaction: bool) -> void:
	can_interact = interaction

	if can_interact:
		interaction_ended.emit()

func quick_tween(object, property, value, speed) -> Tween:
	var tween = get_tree().create_tween()
	tween.tween_property(object, property, value, speed)
	tween.play()
	return tween
