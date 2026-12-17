extends Node2D
@export var pipe: PackedScene = preload("res://Scenes/pipe.tscn")
signal hit

func _on_timer_timeout() -> void:
	
	var Pipe_Spawner = pipe.instantiate()
	Pipe_Spawner.position = Vector2(160, randf_range(-30.0, 50.0))
	Pipe_Spawner.hit.connect(hit.emit)
	add_child(Pipe_Spawner)#needs to be in func
