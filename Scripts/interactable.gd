extends Area2D
class_name Interactable


var label: Label

func _ready() -> void:
	label = Label.new()
	label.text = "Press E to interact"
	label.visible = false
	label.scale = Vector2(2, 2)
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.set_anchors_preset(Control.LayoutPreset.PRESET_CENTER)

	var marker = get_node_or_null("Marker2D")

	if marker:
		label.position = marker.position

	add_child(label)

	body_entered.connect(func (_body):
		label.show()
		set_process(true))
	body_exited.connect(func (_body):
		label.hide()
		set_process(false))

func interaction() -> void:
	pass

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("interact"):
		interaction()
		print("yay!")
