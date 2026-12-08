extends CharacterBody2D
#
#var label: Label
#
#func _ready() -> void:
	#label = Label.new()
	#label.text = "Press E to interact"
	#label.visible = false
#
	#label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	#label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	#label.set_anchors_preset(Control.LayoutPreset.PRESET_CENTER)
#
	#label.add_theme_font_size_override("font_size", 32)
#
	#var marker = get_node_or_null("Control")
#
	#if marker:
		#label.position = marker.position
#
	#add_child(label)
#
	#label.position -= label.size / 2.0
#
	#body_entered.connect(func (_body):
		#label.show()
		#set_process(true))
	#body_exited.connect(func (_body):
		#label.hide()
		#set_process(false))
#
#func interaction() -> void:
	#DialogManager.load_dialog(["yo this game works", "i love dialog system"], load("res://icon.svg"))
#
#func _process(_delta: float) -> void:
	#if Input.is_action_just_pressed("interact"):
		#interaction()
		#print("yay!")
#
#
#func _on_body_entered(body: Node2D) -> void:
	#pass # Replace with function body.
#
#
#func body_exited(body: Node2D) -> void:
	#pass # Replace with function body.
