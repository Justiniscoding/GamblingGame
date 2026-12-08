extends Interactable

@export var machine_scene: PackedScene
@export var text := "Open slot machine"

var ui_node

func _ready() -> void:
	interaction_text = text
	super()

	ui_node = get_parent().get_node("Machine UI")

func interaction() -> void:
	var scene = machine_scene.instantiate()
	scene.scale = Vector2.ZERO
	ui_node.add_child(scene)

	ui_node.get_node("ColorRect").color.a = 0
	ui_node.show()

	await Global.quick_tween(ui_node.get_node("ColorRect"), "color:a", 0.3, 0.3).finished
	await Global.quick_tween(scene, "scale", Vector2.ONE, 0.3).finished


func exited() -> void:
	ui_node.hide()

	for child in ui_node.get_children():
		if child is Node2D:
			child.queue_free()
