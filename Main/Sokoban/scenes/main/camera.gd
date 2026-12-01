class_name Camera
extends Camera2D

var shake_intensity := 0.0
var active_shake_time := 0.0

var shake_delay := 5.0

var shake_time := 0.0
var shake_time_speed := 20.0

var noise = FastNoiseLite.new()

var level_offset := Vector2.ZERO
var new_offset := Vector2.ZERO

func _ready() -> void:
	randomize()


func _physics_process(delta: float) -> void:
	
	
	if active_shake_time > 0.0:
		print("supposed to be shaking")
		shake_time += delta * shake_time_speed
		active_shake_time -= delta
		
		new_offset = Vector2(
			noise.get_noise_2d(shake_time,0) * shake_intensity,
			noise.get_noise_2d(0,shake_time) * shake_intensity
		)
		
		shake_intensity = max(shake_intensity - shake_delay * delta,0)
	else:
		new_offset = lerp(new_offset,Vector2.ZERO, 10.0 * delta)
	
	offset = new_offset + level_offset

func screen_shake(intensity: int, time : float):
	print("shake")
	noise.seed = randi()
	noise.frequency = 2.0
	
	shake_intensity = intensity
	active_shake_time = time
	shake_time = 0.0
