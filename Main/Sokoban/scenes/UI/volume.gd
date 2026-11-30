extends HBoxContainer

@onready var label: Label = $Label
@onready var h_slider: HSlider = $HSlider

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	AudioServer.set_bus_volume_linear(0, db_to_linear(0))
	h_slider.value = db_to_linear(0)

func _on_h_slider_value_changed(value: float) -> void:
	if value > -24:
		AudioServer.set_bus_volume_linear(0, db_to_linear(value))
	else:
		AudioServer.set_bus_volume_linear(0, -10000000)
	label.text = str(int(h_slider.ratio * 100)) + "%"
