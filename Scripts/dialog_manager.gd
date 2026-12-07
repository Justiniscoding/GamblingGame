extends Node2D

signal dialog_finished

var showing_dialog = false

func load_dialog(dialog: Array[String], image: CompressedTexture2D) -> void:
	showing_dialog = true
	get_tree().current_scene.get_node("Dialog").load_dialog(dialog, image)

func hid_dialog() -> void:
	showing_dialog = false
	dialog_finished.emit()
