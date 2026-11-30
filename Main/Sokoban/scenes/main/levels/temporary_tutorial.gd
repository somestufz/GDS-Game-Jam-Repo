extends CanvasLayer



func _process(_delta: float) -> void:
	pass
	#$BottomLeft/VBoxContainer/Label2.text = str(Engine.get_frames_per_second())

func _hide_tutorial() -> void:
	print("pressed")
	$BottomCentre.hide()
