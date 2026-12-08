extends Node2D

var speed = 550.0

var stopping = false

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("space"):
		stopping = true
	
	if stopping:
		speed = max(lerp(speed, 0.0, 0.6 * delta), 10.0)
 
		if abs($Sprite1.position.y - (snapped($Sprite1.position.y, 32) - 16)) < 1 and speed < 15:
			$Sprite1.position.y = snapped($Sprite1.position.y, 32) - 16
			$Sprite2.position.y = snapped($Sprite2.position.y, 32) - 16

			set_process(false)
			return

	$Sprite1.position.y += speed * delta
	$Sprite2.position.y += speed * delta

	if $Sprite1.position.y > 128:
		$Sprite1.position.y = $Sprite2.position.y - 128
	if $Sprite2.position.y > 128:
		$Sprite2.position.y = $Sprite1.position.y - 128
