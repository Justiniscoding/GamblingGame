extends Area2D
class_name Interactable

var label: Label

var interaction_text = "Press E to interact"

func show_interaction() -> void:
	label.show()

	Global.set_interaction(false)

	Global.quick_tween(label, "modulate:a", 1.0, 0.15)
	set_process(true)
	entered()

func _ready() -> void:
	set_process(false)

	label = Label.new()
	label.text = interaction_text
	label.visible = false

	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.set_anchors_preset(Control.LayoutPreset.PRESET_CENTER)

	label.add_theme_font_size_override("font_size", 32)

	label.modulate.a = 0

	var marker = get_node_or_null("Control")

	if marker:
		label.position = marker.position

	add_child(label)

	label.position -= label.size / 2.0

	body_entered.connect(func (_body):
		if not Global.can_interact:
			return
		show_interaction())


	body_exited.connect(func (_body):
		if DialogManager.showing_dialog:
			DialogManager.close_dialog()

		Global.set_interaction(true)
		exited()
		
		await Global.quick_tween(label, 'modulate:a', 0.0, 0.35).finished
		label.hide()
		set_process(false)
		)
	
	Global.interaction_ended.connect(func ():
		if has_overlapping_bodies() and Global.can_interact:
			show_interaction())

func interaction() -> void:
	pass

func entered() -> void:
	pass

func exited() -> void:
	pass

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("interact"):
		interaction()
