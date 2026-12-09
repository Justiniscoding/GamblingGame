extends Interactable

@export var machine_scene: PackedScene
@export var text := "Open slot machine"

var ui_node: Node

func _ready() -> void:
	interaction_text = text
	super()

	ui_node = get_tree().current_scene.get_node("Machine UI")

func interaction() -> void:
	var scene
	if ui_node.has_node(str(name)):
		scene = ui_node.get_node(str(name))
		scene.show()
	else:
		scene = machine_scene.instantiate()
		scene.name = name
		ui_node.add_child(scene)

	scene.scale = Vector2.ZERO

	ui_node.get_node("ColorRect").color.a = 0
	ui_node.show()

	await Global.quick_tween(ui_node.get_node("ColorRect"), "color:a", 0.7, 0.3).finished
	await Global.quick_tween(scene, "scale", Vector2.ONE, 0.3).finished


func exited() -> void:
	for child in ui_node.get_children():
		if not child is ColorRect:
			child.hide()
	ui_node.hide()
