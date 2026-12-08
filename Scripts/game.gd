extends Node2D

func _ready() -> void:
	Global.money_changed.connect(func ():
		$UI/Label.text = "$" + str(Global.money))
