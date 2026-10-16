extends Node2D

var s : String = "0;rise;1.0"

func _ready() -> void:
	print(s)
	print(s.left(s.find(";")))
	print(s.right((s.find(";")+1) * -1))
