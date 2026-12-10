extends Interactable

@export var machine_scene: PackedScene
@export var text := "Open slot machine"

var ui_node: Node
var scene: Node

func _ready() -> void:
	interaction_text = text
	super()

	ui_node = get_tree().current_scene.get_node("Machine UI")

func interaction() -> void:
	if ui_node.has_node(str(name)):
		scene = ui_node.get_node(str(name))
		scene.show()
	else:
		scene = machine_scene.instantiate()
		scene.name = name
		ui_node.add_child(scene)

	scene.position.y = 320

	ui_node.get_node("ColorRect").color.a = 0
	ui_node.show()

	await Global.quick_tween(ui_node.get_node("ColorRect"), "color:a", 0.7, 0.1).finished
	Global.quick_tween(get_tree().current_scene.get_node("UI/Top Bar"), "position:y", -33, 0.2)
	await Global.quick_tween(scene, "position:y", 0, 0.2).finished


func exited() -> void:
	Global.quick_tween(get_tree().current_scene.get_node("UI/Top Bar"), "position:y", 0, 0.4)
	await Global.quick_tween(scene, "position:y", 320.0, 0.4).finished

	await Global.quick_tween(ui_node.get_node("ColorRect"), "color:a", 0.0, 0.5).finished

	for child in ui_node.get_children():
		if not child is ColorRect:
			child.hide()
	ui_node.hide()
