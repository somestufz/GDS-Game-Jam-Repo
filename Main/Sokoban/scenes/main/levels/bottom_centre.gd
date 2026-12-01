extends Control

var visible_lock : bool
@onready var texture_button: TextureButton = $TextureButton

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible_lock = visible
	texture_button.pressed.connect(_set_lock_false)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	visible = (visible_lock && !Globals.is_in_deep_ui)

func _set_lock_false() -> void:
	visible_lock = false
