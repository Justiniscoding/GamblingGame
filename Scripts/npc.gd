extends Area2D

var label: Label
var thisDialogPlaying = false
var canInteract = false

func _ready() -> void:
	label = Label.new()
	label.text = "Press E to interact"
	label.visible = false

	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.set_anchors_preset(Control.LayoutPreset.PRESET_CENTER)

	label.add_theme_font_size_override("font_size", 32)

	var marker = get_node_or_null("Control")

	if marker:
		label.position = marker.position

	add_child(label)

	label.position -= label.size / 2.0

	body_entered.connect(func (_body):
		label.show()
		canInteract = true)
	body_exited.connect(func (_body):
		label.hide()
		canInteract = false)

func interaction() -> void:
	DialogManager.load_dialog(["yo this game works", "i love dialog system"], load("res://icon.svg"))
	
func walk(targetX, targetY, thisDialog) -> bool:
	var deltaX = targetX - position.x
	var deltaY = targetY - position.y
	var atX
	var atY
	if DialogManager.showing_dialog && thisDialog:
		print("hello")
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
	

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("interact") and canInteract:
		interaction()
		thisDialogPlaying = true
		print("yay!")
	
	if thisDialogPlaying && not DialogManager.showing_dialog:
		thisDialogPlaying = false
	
	walk(1000, 500, thisDialogPlaying)

	
