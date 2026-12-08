extends Interactable

var playing_dialog = false

func interaction() -> void:
	DialogManager.load_dialog(["i am an npc", "i do npc things"], load("res://icon.svg"))
	playing_dialog = true
	
func walk(targetX, targetY, thisDialog) -> bool:
	var deltaX = targetX - position.x
	var deltaY = targetY - position.y
	var atX
	var atY
	if DialogManager.showing_dialog && thisDialog:
		return false
	else:
		if abs(deltaX) <= 2:
			atX = true
		else:
			var directionX = sign(deltaX)
			position.x += directionX * 0.5
			atX = false
	
		if abs(deltaY) <= 2:
			atY = true
		else:
			var directionY = sign(deltaY)
			position.y += directionY * 0.5
			atY = false
	
		if atX && atY:
			return true
		else:
			return false
	


func _physics_process(_delta: float) -> void:
	if not DialogManager.showing_dialog and playing_dialog:
		playing_dialog = false
	
	walk(1000, 500, playing_dialog)
