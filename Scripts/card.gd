extends Node2D

enum CardSuit {
	DIAMONDS,
	HEARTS,
	CLUBS,
	SPACES
}

@export var card_number := 13
@export var suit := CardSuit.CLUBS
@export var face_down := false

const MOVE_SPEED = 250

signal move_finished

var target_position: Vector2
var target_rotation: float

func flip() -> void:
	face_down = !face_down

	var to_hide = $Face if face_down else $Pattern
	var to_show = $Pattern if face_down else $Face

	var tween = get_tree().create_tween()

	to_show.show()

	tween.tween_property(to_hide, "scale:x", 0.0, 0.1)
	tween.tween_property(to_show, "scale:x", 1.0, 0.1)

	tween.play()

	await tween.finished

	to_hide.hide()

func _ready() -> void:
	$Face.frame = suit * 14 + card_number - 1
	$Pattern.frame = 13

	set_process(false)

	if face_down:
		$Face.scale.x = 0
		$Face.hide()
	else:
		$Pattern.scale.x = 0
		$Pattern.hide()

func move_to(target: Vector2, rot: float) -> void:
	target_position = target
	target_rotation = rot
	set_process(true)

func _process(delta: float) -> void:
	position = position.move_toward(target_position, MOVE_SPEED * delta)
	rotation_degrees = move_toward(rotation_degrees, target_rotation, MOVE_SPEED * delta)

	if position.is_equal_approx(target_position):
		move_finished.emit()
		set_process(false)
