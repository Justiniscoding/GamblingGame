extends Node2D

var speed = 550.0

var stopping = false

func _ready() -> void:
	set_process(false)

func start(spin_speed: float) -> void:
	speed = spin_speed
	set_process(true)

func stop() -> void:
	$Sprite1.position.y = snapped($Sprite1.position.y, 32) - 16
	$Sprite2.position.y = snapped($Sprite2.position.y, 32) - 16
	set_process(false)

func get_icon() -> int:
	var current_pos: int = (176 - $Sprite1.position.y) / 32

	return ((current_pos % 12) + 12) % 12

func _process(delta: float) -> void:
	$Sprite1.position.y += speed * delta
	$Sprite2.position.y += speed * delta

	if $Sprite1.position.y > 384:
		$Sprite1.position.y = $Sprite2.position.y - 384
	if $Sprite2.position.y > 384:
		$Sprite2.position.y = $Sprite1.position.y - 384
