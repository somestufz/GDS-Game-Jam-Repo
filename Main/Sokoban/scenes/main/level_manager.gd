class_name LevelManager
extends Node2D

var current_level : Node2D
var current_level_id : int = -1

@onready var ui: Control = $"../CanvasLayer/UI"

@export var level_names : Array[String] = [
	"res://scenes/main/levels/level_horse_1.tscn",
	"res://scenes/main/levels/level_horse_2.tscn",
	"res://scenes/main/levels/level_horse_3.tscn"
]

@export var camera_zooms : Array[Vector2]
@export var camera_offsets : Array[Vector2]
@onready var camera: Camera = $"../Camera2D"


@export var musik : Array[AudioStream]
@export var audio_clips : Array[AudioStream]

@onready var sfx_stream: AudioStreamPlayer2D = $SfxStream
@onready var musik_stream: AudioStreamPlayer2D = $MusikStream

var complete := 0.0

var win_shake := true

func _ready() -> void:
	current_level = $Level
	
	play_music()
	musik_stream.finished.connect(play_music)

func _process(delta: float) -> void:
	#print(Globals.end_zone_count, "/", Globals.end_zone_total)
	if Globals.end_zone_count == Globals.end_zone_total and ui.current_menu == "Game":
		complete += delta
		if win_shake:
			camera_screen_shake(3.0,0.5)
			win_shake = false
		#print(complete)
	else:
		complete = 0
	
	if complete > 0.1 and ui.current_menu == "Game":
		if current_level_id == level_names.size() - 1:
			ui.set_current_menu("GameComplete")
		else:
			ui.set_current_menu("Win")
	
	if Input.is_action_just_pressed("restart") and ui.current_menu == "Game":
		reload_level()
		camera_screen_shake(3.0,0.4)

func load_to_level(id : int) -> void:
	print("loading to " + str(id))
	current_level.queue_free()
	Globals.end_zone_total = 0
	Globals.current_level = id
	win_shake = true
	
	current_level_id = id
	
	var level_scene = load(level_names[id]) as PackedScene
	var level_scene_instance = level_scene.instantiate()
	add_child(level_scene_instance)
	current_level = level_scene_instance
	
	play_audio(0)
	
	camera.level_offset = camera_offsets[id]
	camera.zoom = camera_zooms[id]

func load_next_level() -> void:
	current_level_id += 1
	load_to_level(current_level_id)

func reload_level() -> void:
	load_to_level(current_level_id)

func deload() -> void:
	print("deloading level")
	current_level.queue_free()
	Globals.end_zone_total = 0
	
	current_level_id = -1
	
	var level_scene = Node2D.new()
	add_child(level_scene)
	current_level = level_scene

func play_audio(id : int) -> void:
	if len(audio_clips) > 0:
		sfx_stream.stream = audio_clips[id]
		sfx_stream.play()

func play_music() -> void:
	musik_stream.stream = musik[randi() % 2]
	musik_stream.play()

func camera_screen_shake(intensity : float, time : float) -> void:
	camera.screen_shake(intensity, time)
