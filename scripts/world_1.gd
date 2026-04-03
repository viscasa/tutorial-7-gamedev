extends Node3D

@onready var platform1: CSGBox3D = $Platform1
@onready var platform2: CSGBox3D = $Platform2
@onready var platform3: CSGBox3D = $Platform3
@onready var lever = $Lever

func _ready() -> void:
	lever.toggled.connect(_on_lever_toggled)

func _on_lever_toggled(is_on: bool) -> void:
	if is_on:
		run_platform_sequence()

func run_platform_sequence() -> void:
	var platforms = [platform1, platform2, platform3]
	var delay = 0.0
	
	for i in range(platforms.size()):
		var platform = platforms[i]
		var initial_y = platform.position.y
		var tween = create_tween()
		
		if delay > 0:
			tween.tween_interval(delay)
			
		tween.tween_property(platform, "position:y", -3.15, 1.0).set_trans(Tween.TRANS_SINE)
		tween.tween_interval(2.0)
		tween.tween_property(platform, "position:y", initial_y, 1.0).set_trans(Tween.TRANS_SINE)
		
		if i == platforms.size() - 1:
			tween.tween_callback(lever.reset_lever)
			
		delay += 0.5
